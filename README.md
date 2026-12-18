# Designing Async-First Operating Cadences for Distributed Teams (Thiết kế nhịp vận hành Async-First cho đội ngũ làm việc từ xa)

> **Category / Danh mục:** Operations, Projects & Leadership | **Repository:** `vbc-official/prj-async-remote-team-operating` | **License:** MIT

- **EN:** Establishes async-first communication norms, written decision protocols, timezone-inclusive handoffs, and lightweight sync rituals for distributed and hybrid teams.
- **VI:** **Thiết kế nhịp vận hành Async-First cho đội ngũ làm việc từ xa** - Thiết lập chuẩn mực giao tiếp bất đồng bộ ưu tiên văn bản, quy trình ra quyết định, bàn giao xuyên múi giờ và nghi thức đồng bộ tinh gọn cho nhóm phân tán.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Designing Async-First Operating Cadences for Distributed Teams** (**Thiết kế nhịp vận hành Async-First cho đội ngũ làm việc từ xa**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- A team spans 3+ time zones and suffers from meeting fatigue, late-night calls, or slow decision cycles.
- Transitioning a co-located team to remote or hybrid work without losing alignment or velocity.
- Replacing ad-hoc Slack/chat interruptions with structured written updates and clear response SLAs.

**Sample Prompts (EN / VI):**
- *"Use `prj-async-remote-team-operating` to execute Designing Async-First Operating Cadences for Distributed Teams for my current project."*
- *"Áp dụng skill `prj-async-remote-team-operating` (Thiết kế nhịp vận hành Async-First cho đội ngũ làm việc từ xa) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Designing Async-First Operating Cadences for Distributed Teams."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Default to writing: proposals, status updates, and project decisions live in durable documents, not ephemeral chat threads.
- Reserve synchronous meetings strictly for high-bandwidth debate, conflict resolution, and relationship building.
- Protect core deep-work blocks and never require out-of-hours attendance for routine status updates.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Team Timezone Distribution** | Locations and working-hour overlap windows for all team members. |
| **Tool Stack** | Chat, docs/wiki, project tracker, and video/async-video tools in use. |
| **Current Pain Points** | Meeting overload, missed handoffs, notification burnout, or decision delays. |
| **Operational SLA Needs** | Urgency expectations for customer incidents vs. routine collaboration. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Team Timezone Distribution": "<Locations and working-hour overlap windows for a>",
  "Tool Stack": "<Chat, docs/wiki, project tracker, and video/asyn>",
  "Current Pain Points": "<Meeting overload, missed handoffs, notification >",
  "Operational SLA Needs": "<Urgency expectations for customer incidents vs. >"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Map Timezone Overlap and Deep-Work Windows
  - Chart working hours across all team time zones to identify the true golden overlap window (often 1-2 hours).
  - Designate non-overlap hours as protected async deep-work blocks.

### Step 2: Define Channel Taxonomy and Response SLAs
  - Assign each communication medium a clear purpose (e.g., Docs = decisions/specs, Tracker = task status, Chat = quick coordination, Pager = urgent incidents).
  - Publish explicit response SLAs (e.g., 24h for async docs, 4h for chat, 15m for P1 incident channel).

### Step 3: Implement Async Standups and Written Decision Protocols
  - Replace daily live status standups with a structured async check-in (Yesterday, Today, Blockers/Help Needed).
  - Adopt a 6-page/1-page RFC template with a 48-hour async comment window before any sync decision call.

### Step 4: Design Timezone-Fair Handoffs and Rotating Sync Slots
  - Create a standardized end-of-day handoff note for follow-the-sun operations or paired work.
  - If a recurring sync is unavoidable across wide time zones, rotate the meeting time monthly and record every session with AI/written notes.

### Step 5: Audit and Tune Monthly
  - Measure weekly meeting hours per person and async decision turnaround time.
  - Collect team pulse feedback on focus time and inclusion, adjusting norms quarterly.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Sync Justification Rule: if >50% of a meeting is one-way information sharing, convert it to a written doc or 5-minute Loom video.
- Async Decision Window: standard RFCs allow 48 business hours for async feedback across time zones before the Decision Owner closes the call.
- Handoff Completeness Rule: every shift/timezone handoff must state Current State, Next Action, and Blocker/Escalation Contact.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Expecting instant Slack replies during async work blocks, which recreates an always-on interrupt culture.
- [!] Holding 'optional' live meetings where key decisions are made without documenting them for offline teammates.
- [!] Burying critical decisions inside 200-message chat threads instead of promoting them to a canonical doc.

### Verification Checklist
- [ ] Team Working Agreement covering timezone overlap, deep-work hours, and channel SLAs.
- [ ] Async standup and weekly update templates.
- [ ] Written RFC / decision-log template with 48-hour feedback protocol.
- [ ] Monthly meeting-load and async health review checklist.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/prj-async-remote-team-operating.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\prj-async-remote-team-operating` (Windows) or `~/.gemini/config/plugins/prj-async-remote-team-operating` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/prj-async-remote-team-operating/` into `.agents/skills/prj-async-remote-team-operating` or `.claude/skills/prj-async-remote-team-operating`.

### Repository Layout / Cấu trúc tệp
```text
prj-async-remote-team-operating/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/prj-async-remote-team-operating/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
