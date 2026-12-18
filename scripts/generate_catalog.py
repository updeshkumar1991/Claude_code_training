#!/usr/bin/env python3
"""
generate_catalog.py - Generate curriculum catalog from index.yaml
Outputs: Markdown catalog, JSON summary, HTML overview
Usage: python scripts/generate_catalog.py [--format markdown|json|html] [--output DIR]
"""

import yaml
import json
import argparse
from pathlib import Path
from datetime import datetime

REPO_ROOT = Path(__file__).parent.parent
INDEX_FILE = REPO_ROOT / "curriculum" / "index.yaml"

def load_index():
    with open(INDEX_FILE) as f:
        return yaml.safe_load(f)

def generate_markdown(data):
    lines = []
    lines.append(f"# {data['metadata']['title']}")
    lines.append("")
    lines.append(f"*Generated: {datetime.now().strftime('%Y-%m-%d %H:%M')}*")
    lines.append("")
    lines.append(f"**Total Estimated Time:** {data['metadata']['estimated_hours']} hours")
    lines.append(f"**Level:** {data['metadata']['level']}")
    lines.append(f"**Audience:** {data['metadata']['audience']}")
    lines.append("")

    # Prerequisites
    lines.append("## Prerequisites")
    for p in data['prerequisites']:
        lines.append(f"- {p}")
    lines.append("")

    # Learning Path
    lines.append("## Learning Path")
    lines.append("")
    total_minutes = 0
    for module in data['learning_path']:
        mins = module['estimated_minutes']
        total_minutes += mins
        hours = mins // 60
        rem = mins % 60
        time_str = f"{hours}h {rem}m" if hours else f"{rem}m"

        lines.append(f"### {module['order']}. {module['title']}")
        lines.append(f"**Time:** {time_str}  |  **Type:** {module['type']}  |  **File:** `{module['file']}`")
        lines.append("")
        lines.append(module.get('description', ''))
        lines.append("")
        if module.get('objectives'):
            lines.append("**Objectives:**")
            for obj in module['objectives']:
                lines.append(f"- {obj}")
            lines.append("")
        if module.get('tags'):
            lines.append(f"**Tags:** {', '.join(f'`{t}`' for t in module['tags'])}")
            lines.append("")

    lines.append(f"**Total Learning Path Time:** {total_minutes // 60}h {total_minutes % 60}m")
    lines.append("")

    # References
    lines.append("## Reference Guides")
    lines.append("")
    for ref in data['references']:
        mins = ref['estimated_minutes']
        hours = mins // 60
        rem = mins % 60
        time_str = f"{hours}h {rem}m" if hours else f"{rem}m"

        lines.append(f"### {ref['title']}")
        lines.append(f"**Time:** {time_str}  |  **File:** `{ref['file']}`")
        lines.append("")
        if ref.get('prerequisites'):
            lines.append(f"**Prerequisites:** {', '.join(ref['prerequisites'])}")
            lines.append("")
        if ref.get('tags'):
            lines.append(f"**Tags:** {', '.join(f'`{t}`' for t in ref['tags'])}")
            lines.append("")

    # Examples
    lines.append("## Examples")
    lines.append("")
    for ex in data['examples']:
        lines.append(f"- **{ex['title']}** — {ex['description']} (`{ex['path']}`)")
    lines.append("")

    # Workshop Schedules
    lines.append("## Workshop Schedules")
    lines.append("")
    for sched in data['workshop_schedules']:
        lines.append(f"### {sched['title']} ({sched['duration_hours']}h)")
        if 'modules' in sched:
            lines.append("Modules: " + ", ".join(sched['modules']))
        if 'day1' in sched:
            lines.append("**Day 1:** " + ", ".join(sched['day1']))
            lines.append("**Day 2:** " + ", ".join(sched['day2']))
        lines.append("")

    return "\n".join(lines)

def generate_json(data):
    # Add computed fields
    output = data.copy()
    output['generated_at'] = datetime.now().isoformat()
    output['total_modules'] = len(data['learning_path'])
    output['total_references'] = len(data['references'])
    output['total_examples'] = len(data['examples'])
    output['total_estimated_minutes'] = sum(m['estimated_minutes'] for m in data['learning_path'])
    output['total_estimated_minutes'] += sum(r['estimated_minutes'] for r in data['references'])
    return json.dumps(output, indent=2)

def generate_html(data):
    html = f"""<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{data['metadata']['title']}</title>
    <style>
        body {{ font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif; max-width: 900px; margin: 0 auto; padding: 2rem; line-height: 1.6; }}
        h1 {{ color: #1a1a2e; border-bottom: 2px solid #16213e; padding-bottom: 0.5rem; }}
        h2 {{ color: #16213e; margin-top: 2rem; }}
        h3 {{ color: #0f3460; }}
        .meta {{ background: #f5f5f5; padding: 1rem; border-radius: 8px; margin: 1rem 0; }}
        .module {{ border: 1px solid #e0e0e0; border-radius: 8px; padding: 1rem; margin: 1rem 0; }}
        .module-header {{ display: flex; gap: 1rem; flex-wrap: wrap; margin-bottom: 0.5rem; }}
        .badge {{ background: #e94560; color: white; padding: 0.2rem 0.5rem; border-radius: 4px; font-size: 0.8rem; }}
        .time {{ color: #666; }}
        code {{ background: #f0f0f0; padding: 0.1rem 0.3rem; border-radius: 3px; }}
        ul {{ padding-left: 1.5rem; }}
        .schedule {{ background: #f8f9fa; border-left: 4px solid #16213e; padding: 1rem; margin: 1rem 0; }}
    </style>
</head>
<body>
    <h1>{data['metadata']['title']}</h1>
    <div class="meta">
        <strong>Generated:</strong> {datetime.now().strftime('%Y-%m-%d %H:%M')}<br>
        <strong>Total Time:</strong> {data['metadata']['estimated_hours']} hours<br>
        <strong>Level:</strong> {data['metadata']['level']}<br>
        <strong>Audience:</strong> {data['metadata']['audience']}
    </div>

    <h2>Prerequisites</h2>
    <ul>
        {''.join(f'<li>{p}</li>' for p in data['prerequisites'])}
    </ul>

    <h2>Learning Path</h2>
"""
    for module in data['learning_path']:
        mins = module['estimated_minutes']
        hours = mins // 60
        rem = mins % 60
        time_str = f"{hours}h {rem}m" if hours else f"{rem}m"

        html += f"""
    <div class="module">
        <div class="module-header">
            <h3>{module['order']}. {module['title']}</h3>
            <span class="badge">{module['type']}</span>
            <span class="time">{time_str}</span>
        </div>
        <p><code>{module['file']}</code></p>
"""
        if module.get('objectives'):
            html += "<ul>" + "".join(f"<li>{obj}</li>" for obj in module['objectives']) + "</ul>"
        if module.get('tags'):
            html += "<p>Tags: " + ", ".join(f'<span class="badge" style="background:#0f3460;">{t}</span>' for t in module['tags']) + "</p>"
        html += "</div>"

    html += "<h2>Reference Guides</h2>"
    for ref in data['references']:
        mins = ref['estimated_minutes']
        hours = mins // 60
        rem = mins % 60
        time_str = f"{hours}h {rem}m" if hours else f"{rem}m"

        html += f"""
    <div class="module">
        <div class="module-header">
            <h3>{ref['title']}</h3>
            <span class="badge">reference</span>
            <span class="time">{time_str}</span>
        </div>
        <p><code>{ref['file']}</code></p>
"""
        if ref.get('prerequisites'):
            html += f"<p><strong>Prerequisites:</strong> {', '.join(ref['prerequisites'])}</p>"
        if ref.get('tags'):
            html += "<p>Tags: " + ", ".join(f'<span class="badge" style="background:#0f3460;">{t}</span>' for t in ref['tags']) + "</p>"
        html += "</div>"

    html += "<h2>Workshop Schedules</h2>"
    for sched in data['workshop_schedules']:
        html += f'<div class="schedule"><h3>{sched["title"]} ({sched["duration_hours"]}h)</h3>'
        if 'modules' in sched:
            html += "<p>Modules: " + ", ".join(sched['modules']) + "</p>"
        if 'day1' in sched:
            html += f"<p><strong>Day 1:</strong> {', '.join(sched['day1'])}</p>"
            html += f"<p><strong>Day 2:</strong> {', '.join(sched['day2'])}</p>"
        html += "</div>"

    html += """
</body>
</html>"""
    return html

def main():
    parser = argparse.ArgumentParser(description="Generate curriculum catalog")
    parser.add_argument('--format', choices=['markdown', 'json', 'html'], default='markdown')
    parser.add_argument('--output', '-o', type=Path, help='Output directory (default: stdout)')
    args = parser.parse_args()

    data = load_index()

    if args.format == 'markdown':
        output = generate_markdown(data)
    elif args.format == 'json':
        output = generate_json(data)
    elif args.format == 'html':
        output = generate_html(data)

    if args.output:
        args.output.mkdir(parents=True, exist_ok=True)
        ext = {'markdown': 'md', 'json': 'json', 'html': 'html'}[args.format]
        outfile = args.output / f"curriculum-catalog.{ext}"
        outfile.write_text(output)
        print(f"Catalog written to {outfile}")
    else:
        print(output)

if __name__ == '__main__':
    main()