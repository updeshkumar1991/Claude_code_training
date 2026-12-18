#!/usr/bin/env bash
# verify_setup.sh - Verify environment prerequisites for Claude Code Training
# Usage: ./scripts/verify_setup.sh [--fix] [--verbose]

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(dirname "$SCRIPT_DIR")"

FIX_MODE=false
VERBOSE=false

for arg in "$@"; do
    case $arg in
        --fix) FIX_MODE=true ;;
        --verbose) VERBOSE=true ;;
    esac
done

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

log_info() { echo -e "${BLUE}[INFO]${NC} $*"; }
log_success() { echo -e "${GREEN}[✓]${NC} $*"; }
log_warn() { echo -e "${YELLOW}[!]${NC} $*"; }
log_error() { echo -e "${RED}[✗]${NC} $*"; }

checks_passed=0
checks_failed=0
checks_warnings=0

check_command() {
    local cmd="$1"
    local name="$2"
    local min_version="${3:-}"
    local install_hint="${4:-}"

    if command -v "$cmd" &> /dev/null; then
        local version=""
        if [[ -n "$min_version" ]]; then
            version=$($cmd --version 2>/dev/null | head -1 || echo "unknown")
        fi
        log_success "$name found: $version"
        checks_passed=$((checks_passed + 1))
        return 0
    else
        log_error "$name NOT found"
        if [[ -n "$install_hint" ]]; then
            log_info "  Install: $install_hint"
        fi
        checks_failed=$((checks_failed + 1))
        return 1
    fi
}

check_version() {
    local current="$1"
    local required="$2"
    # Simple semver comparison (major.minor)
    local curr_major=$(echo "$current" | cut -d. -f1)
    local curr_minor=$(echo "$current" | cut -d. -f2)
    local req_major=$(echo "$required" | cut -d. -f1)
    local req_minor=$(echo "$required" | cut -d. -f2)

    if [[ $curr_major -gt $req_major ]] || [[ $curr_major -eq $req_major && $curr_minor -ge $req_minor ]]; then
        return 0
    fi
    return 1
}

echo "========================================"
echo "Claude Code Training - Environment Check"
echo "========================================"
echo ""

# --- System ---
log_info "Checking system..."
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    log_success "Linux detected"
    checks_passed=$((checks_passed + 1))
elif [[ "$OSTYPE" == "darwin"* ]]; then
    log_warn "macOS detected (Module 0 targets Ubuntu/Linux)"
    checks_warnings=$((checks_warnings + 1))
else
    log_warn "OS: $OSTYPE (untested)"
    checks_warnings=$((checks_warnings + 1))
fi

# --- Core Tools ---
log_info "Checking core tools..."

check_command "git" "Git" "2.30" "https://git-scm.com/downloads"
check_command "curl" "cURL" "" "sudo apt-get install curl"
check_command "node" "Node.js" "18.0.0" "https://nodejs.org/ (v18+)"
check_command "npm" "npm" "" "Installed with Node.js"

# Node version check
if command -v node &> /dev/null; then
    NODE_VERSION=$(node --version | sed 's/^v//')
    if check_version "$NODE_VERSION" "18.0.0"; then
        log_success "Node.js version $NODE_VERSION >= 18.0.0"
        checks_passed=$((checks_passed + 1))
    else
        log_error "Node.js version $NODE_VERSION < 18.0.0 required"
        checks_failed=$((checks_failed + 1))
    fi
fi

# --- Claude Code ---
log_info "Checking Claude Code..."
if check_command "claude" "Claude Code CLI" "" "npm install -g @anthropic-ai/claude-code"; then
    CLAUDE_VERSION=$(claude --version 2>/dev/null || echo "unknown")
    log_info "  Version: $CLAUDE_VERSION"
fi

# --- FCC (Module 0) ---
log_info "Checking Free Claude Code (FCC)..."
if check_command "fcc" "FCC CLI" "" "See Module 0: 00_Setup_FCC_NVIDIA_NIM_Ubuntu.pdf"; then
    FCC_VERSION=$(fcc --version 2>/dev/null || echo "unknown")
    log_info "  Version: $FCC_VERSION"
fi

# --- NVIDIA NIM ---
log_info "Checking NVIDIA NIM..."
if command -v nvidia-smi &> /dev/null; then
    log_success "NVIDIA GPU detected"
    nvidia-smi --query-gpu=name,memory.total --format=csv,noheader | while read line; do
        log_info "  GPU: $line"
    done
    checks_passed=$((checks_passed + 1))
else
    log_warn "NVIDIA GPU not detected (NIM may run on CPU or remote)"
    checks_warnings=$((checks_warnings + 1))
fi

# --- Python (for MCP servers) ---
log_info "Checking Python..."
check_command "python3" "Python 3" "3.8" "sudo apt-get install python3"

# --- Docker (optional, for MCP deployment) ---
log_info "Checking Docker (optional)..."
if check_command "docker" "Docker" "" "https://docs.docker.com/engine/install/"; then
    log_info "  Docker available for MCP server deployment"
else
    log_warn "Docker not found (optional, for MCP production deployment)"
    checks_warnings=$((checks_warnings + 1))
fi

# --- File Structure ---
log_info "Checking curriculum structure..."
REQUIRED_DIRS=(
    "modules/00_setup_fcc_nvidia_nim"
    "modules/01_environment_setup"
    "modules/02_prompt_engineering_labs"
    "modules/03_project_user_skills"
    "modules/04_mcp_fundamentals"
    "modules/05_mcp_advanced"
    "modules/06_subagents_basics"
    "modules/07_agent_teams"
    "references/custom_subagents"
    "references/hooks_preprocessing"
    "references/plugins_development"
    "references/workshop_presentation"
)

for dir in "${REQUIRED_DIRS[@]}"; do
    if [[ -d "$REPO_ROOT/$dir" ]]; then
        log_success "Directory exists: $dir"
        checks_passed=$((checks_passed + 1))
    else
        log_error "Missing directory: $dir"
        checks_failed=$((checks_failed + 1))
    fi
done

# Check PDFs exist
REQUIRED_PDFS=(
    "modules/00_setup_fcc_nvidia_nim/00_Setup_FCC_NVIDIA_NIM_Ubuntu.pdf"
    "modules/01_environment_setup/01_Module_Setup_Environment.pdf"
    "modules/02_prompt_engineering_labs/02_Module_Prompt_Engineering_Labs.pdf"
    "modules/03_project_user_skills/03_Module_Project_User_Skills.pdf"
    "modules/04_mcp_fundamentals/04_Module_MCP_Fundamentals.pdf"
    "modules/05_mcp_advanced/05_Module_MCP_Advanced.pdf"
    "modules/06_subagents_basics/06_Module_Subagents_Basics.pdf"
    "modules/07_agent_teams/07_Module_Agent_Teams.pdf"
    "references/custom_subagents/Reference_Custom_SubAgents.pdf"
    "references/hooks_preprocessing/Reference_Hooks_Preprocessing.pdf"
    "references/plugins_development/Reference_Plugins_Development.pdf"
    "references/workshop_presentation/Reference_Workshop_Presentation.pdf"
)

for pdf in "${REQUIRED_PDFS[@]}"; do
    if [[ -f "$REPO_ROOT/$pdf" ]]; then
        log_success "PDF exists: $pdf"
        checks_passed=$((checks_passed + 1))
    else
        log_error "Missing PDF: $pdf"
        checks_failed=$((checks_failed + 1))
    fi
done

# --- Summary ---
echo ""
echo "========================================"
echo "Summary"
echo "========================================"
echo -e "Passed:  ${GREEN}$checks_passed${NC}"
echo -e "Warnings: ${YELLOW}$checks_warnings${NC}"
echo -e "Failed:  ${RED}$checks_failed${NC}"
echo ""

if [[ $checks_failed -eq 0 ]]; then
    log_success "All critical checks passed! Ready for training."
    exit 0
else
    log_error "Some checks failed. Please resolve before starting."
    if [[ "$FIX_MODE" == true ]]; then
        log_info "Attempting fixes..."
        # Could add auto-fix logic here
    fi
    exit 1
fi