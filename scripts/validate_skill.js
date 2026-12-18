#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
