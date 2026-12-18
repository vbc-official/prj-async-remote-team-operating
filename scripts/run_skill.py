#!/usr/bin/env python3
"""Python runner and input validator for prj-async-remote-team-operating."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "430",
  "slug": "prj-async-remote-team-operating",
  "title": "Designing Async-First Operating Cadences for Distributed Teams",
  "description": "Establishes async-first communication norms, written decision protocols, timezone-inclusive handoffs, and lightweight sync rituals for distributed and hybrid teams.",
  "category": "Operations, Projects & Leadership",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Team Timezone Distribution",
      "detail": "Locations and working-hour overlap windows for all team members."
    },
    {
      "field": "Tool Stack",
      "detail": "Chat, docs/wiki, project tracker, and video/async-video tools in use."
    },
    {
      "field": "Current Pain Points",
      "detail": "Meeting overload, missed handoffs, notification burnout, or decision delays."
    },
    {
      "field": "Operational SLA Needs",
      "detail": "Urgency expectations for customer incidents vs. routine collaboration."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Map Timezone Overlap and Deep-Work Windows",
      "actions": [
        "Chart working hours across all team time zones to identify the true golden overlap window (often 1-2 hours).",
        "Designate non-overlap hours as protected async deep-work blocks."
      ]
    },
    {
      "stepTitle": "Define Channel Taxonomy and Response SLAs",
      "actions": [
        "Assign each communication medium a clear purpose (e.g., Docs = decisions/specs, Tracker = task status, Chat = quick coordination, Pager = urgent incidents).",
        "Publish explicit response SLAs (e.g., 24h for async docs, 4h for chat, 15m for P1 incident channel)."
      ]
    },
    {
      "stepTitle": "Implement Async Standups and Written Decision Protocols",
      "actions": [
        "Replace daily live status standups with a structured async check-in (Yesterday, Today, Blockers/Help Needed).",
        "Adopt a 6-page/1-page RFC template with a 48-hour async comment window before any sync decision call."
      ]
    },
    {
      "stepTitle": "Design Timezone-Fair Handoffs and Rotating Sync Slots",
      "actions": [
        "Create a standardized end-of-day handoff note for follow-the-sun operations or paired work.",
        "If a recurring sync is unavoidable across wide time zones, rotate the meeting time monthly and record every session with AI/written notes."
      ]
    },
    {
      "stepTitle": "Audit and Tune Monthly",
      "actions": [
        "Measure weekly meeting hours per person and async decision turnaround time.",
        "Collect team pulse feedback on focus time and inclusion, adjusting norms quarterly."
      ]
    }
  ],
  "rules": [
    "Sync Justification Rule: if >50% of a meeting is one-way information sharing, convert it to a written doc or 5-minute Loom video.",
    "Async Decision Window: standard RFCs allow 48 business hours for async feedback across time zones before the Decision Owner closes the call.",
    "Handoff Completeness Rule: every shift/timezone handoff must state Current State, Next Action, and Blocker/Escalation Contact."
  ],
  "pitfalls": [
    "Expecting instant Slack replies during async work blocks, which recreates an always-on interrupt culture.",
    "Holding 'optional' live meetings where key decisions are made without documenting them for offline teammates.",
    "Burying critical decisions inside 200-message chat threads instead of promoting them to a canonical doc."
  ],
  "checklist": [
    "Team Working Agreement covering timezone overlap, deep-work hours, and channel SLAs.",
    "Async standup and weekly update templates.",
    "Written RFC / decision-log template with 48-hour feedback protocol.",
    "Monthly meeting-load and async health review checklist."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
