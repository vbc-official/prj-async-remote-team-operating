#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="430"
SKILL_SLUG="prj-async-remote-team-operating"
REPO_URL="https://github.com/vbc-official/prj-async-remote-team-operating.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Team Timezone Distribution" "Locations and working-hour overlap windows for all team members."
  printf '  - %s: %s\n' "Tool Stack" "Chat, docs/wiki, project tracker, and video/async-video tools in use."
  printf '  - %s: %s\n' "Current Pain Points" "Meeting overload, missed handoffs, notification burnout, or decision delays."
  printf '  - %s: %s\n' "Operational SLA Needs" "Urgency expectations for customer incidents vs. routine collaboration."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Team Working Agreement covering timezone overlap, deep-work hours, and channel SLAs."
  printf '%s\n' "2. [ ] Async standup and weekly update templates."
  printf '%s\n' "3. [ ] Written RFC / decision-log template with 48-hour feedback protocol."
  printf '%s\n' "4. [ ] Monthly meeting-load and async health review checklist."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
