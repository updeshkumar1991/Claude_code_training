#!/usr/bin/env python3
"""
check_links.py - Validate all URLs in documentation files
Usage: python scripts/check_links.py [--fix] [--verbose]
"""

import re
import sys
import argparse
from pathlib import Path
from urllib.parse import urlparse
from concurrent.futures import ThreadPoolExecutor, as_completed
import requests
from requests.adapters import HTTPAdapter
from urllib3.util.retry import Retry

REPO_ROOT = Path(__file__).parent.parent

# Files to check
DOC_PATTERNS = [
    "*.md",
    "*.yaml",
    "*.yml",
]

# URL regex
URL_PATTERN = re.compile(
    r'(?<!`)(?:https?://|www\.)[^\s\)\]\}]+'
)

# Skip these domains/patterns (known to be flaky or auth-required)
SKIP_PATTERNS = [
    r'github\.com/.*/blob/',  # GitHub blob URLs redirect
    r'localhost',
    r'127\.0\.0\.1',
    r'\[.*\]\(.*\)',  # Markdown links handled separately
]

session = requests.Session()
retries = Retry(total=3, backoff_factor=0.5, status_forcelist=[500, 502, 503, 504])
session.mount('http://', HTTPAdapter(max_retries=retries))
session.mount('https://', HTTPAdapter(max_retries=retries))

def should_skip(url: str) -> bool:
    for pattern in SKIP_PATTERNS:
        if re.search(pattern, url):
            return True
    return False

def extract_urls(filepath: Path) -> list[tuple[str, int]]:
    """Extract URLs from file with line numbers."""
    urls = []
    try:
        content = filepath.read_text(encoding='utf-8')
        for i, line in enumerate(content.splitlines(), 1):
            # Markdown links [text](url)
            for match in re.finditer(r'\[([^\]]+)\]\(([^)]+)\)', line):
                urls.append((match.group(2), i))
            # Bare URLs
            for match in URL_PATTERN.finditer(line):
                url = match.group(0).rstrip('.,;)')
                if not any(url.startswith(p) for p in ['http://', 'https://', 'www.']):
                    continue
                urls.append((url, i))
    except Exception as e:
        print(f"Error reading {filepath}: {e}", file=sys.stderr)
    return urls

def check_url(url: str, timeout: int = 10) -> tuple[bool, str]:
    """Check if URL is accessible."""
    if should_skip(url):
        return True, "skipped"

    # Normalize
    if url.startswith('www.'):
        url = 'https://' + url

    try:
        # HEAD first, fallback to GET
        resp = session.head(url, timeout=timeout, allow_redirects=True)
        if resp.status_code == 405:  # HEAD not allowed
            resp = session.get(url, timeout=timeout, allow_redirects=True, stream=True)
            resp.close()

        if 200 <= resp.status_code < 400:
            return True, f"HTTP {resp.status_code}"
        else:
            return False, f"HTTP {resp.status_code}"
    except requests.exceptions.SSLError:
        return False, "SSL Error"
    except requests.exceptions.ConnectionError:
        return False, "Connection Error"
    except requests.exceptions.Timeout:
        return False, "Timeout"
    except Exception as e:
        return False, f"Error: {type(e).__name__}"

def main():
    parser = argparse.ArgumentParser(description="Check links in documentation")
    parser.add_argument('--fix', action='store_true', help='Attempt to fix broken links (not implemented)')
    parser.add_argument('--verbose', '-v', action='store_true', help='Verbose output')
    parser.add_argument('--timeout', type=int, default=10, help='Request timeout in seconds')
    parser.add_argument('--workers', type=int, default=10, help='Parallel workers')
    args = parser.parse_args()

    # Find all doc files
    files = []
    for pattern in DOC_PATTERNS:
        files.extend(REPO_ROOT.rglob(pattern))

    # Filter out node_modules, .git, etc.
    files = [f for f in files if not any(p in f.parts for p in ['.git', 'node_modules', '__pycache__', 'dist', 'build'])]

    print(f"Scanning {len(files)} files for URLs...")

    all_urls = []
    for filepath in files:
        urls = extract_urls(filepath)
        for url, line in urls:
            all_urls.append((str(filepath.relative_to(REPO_ROOT)), url, line))

    print(f"Found {len(all_urls)} URLs to check")

    # Check URLs in parallel
    results = []
    with ThreadPoolExecutor(max_workers=args.workers) as executor:
        future_to_url = {
            executor.submit(check_url, url, args.timeout): (filepath, url, line)
            for filepath, url, line in all_urls
        }

        for future in as_completed(future_to_url):
            filepath, url, line = future_to_url[future]
            try:
                ok, msg = future.result()
                results.append((filepath, url, line, ok, msg))
                if args.verbose or not ok:
                    status = "✓" if ok else "✗"
                    print(f"  {status} {filepath}:{line} {url} - {msg}")
            except Exception as e:
                results.append((filepath, url, line, False, f"Exception: {e}"))
                if args.verbose:
                    print(f"  ✗ {filepath}:{line} {url} - Exception: {e}")

    # Summary
    passed = sum(1 for r in results if r[3])
    failed = sum(1 for r in results if not r[3])

    print(f"\nResults: {passed} passed, {failed} failed")

    if failed > 0:
        print("\nBroken links:")
        for filepath, url, line, ok, msg in results:
            if not ok:
                print(f"  {filepath}:{line} - {url} ({msg})")
        return 1

    return 0

if __name__ == '__main__':
    sys.exit(main())