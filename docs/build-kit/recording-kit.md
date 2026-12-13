# Recording kit — Finance Dashboard Access Agent

Teleprompter + setup for the **5–8 minute** demo. Narration lines are mirrored from the project-store `demo-script.md` so this repo is self-contained for recording day.

**Unverified:** Your OBS/Loom version UI labels; exact Approvals surface (Teams app vs email) in the Dev Program tenant.

---

## Pre-flight checklist

- [ ] Approve-path E2E already passed ([`test-script.md`](./test-script.md))
- [ ] Reject path tested at least once (optional on camera)
- [ ] Copilot Studio Test pane open on agent `Finance Dashboard Access Agent`
- [ ] Teams channel `Finance Access Requests` open in a second window
- [ ] Approvals app or email ready; you can approve within a few seconds
- [ ] Notifications muted; unrelated tabs closed
- [ ] Browser zoom ≥ 110% on Teams post and Test pane for readability
- [ ] No real secrets, personal production mailboxes, or unrelated emails on screen
- [ ] Placeholder / sandbox UPNs only if visible
- [ ] Mic level checked; 3-second slate of silence at start optional

---

## Window layout

```text
┌─────────────────────────────┬─────────────────────────────┐
│  LEFT (primary)             │  RIGHT (secondary)          │
│  Copilot Studio Test pane   │  Teams → Portfolio Demos    │
│  or Approvals when needed   │  → Finance Access Requests  │
└─────────────────────────────┴─────────────────────────────┘
```

- **0:00–2:30:** Left = Studio Test pane (full or ~60%); Right = Teams channel idle.
- **2:30–4:00:** Switch primary to **Teams Approvals** or approval **email**; keep Studio visible if picture-in-picture helps.
- **4:00–5:30:** Primary = Teams channel post; then switch back to Test pane for final reply.
- **5:30–end:** Optional flow canvas / solution name `FinanceDashboardAccessAgent`; end on Test pane + Teams side by side.

Display: 1920×1080 if possible. Crop browser chrome noise (bookmarks bar off).

---

## OBS / Loom settings

### Loom (fastest)

| Setting | Value |
| --- | --- |
| Mode | Screen + camera optional (camera off is fine) |
| Display | Full screen or Chrome window |
| Mic | Default headset; noise reduction on |
| Mirror | Off for screen |
| Privacy | Unlisted / workspace-only until README link is ready |

### OBS Studio

| Setting | Value |
| --- | --- |
| Base / output resolution | 1920×1080 |
| FPS | 30 |
| Encoder | x264 or hardware (NVENC/QuickSync) |
| Rate control | CBR ~6000 kbps (screen demo) |
| Audio | 160 kbps AAC, mono or stereo |
| Scene | Display capture or Window capture (browser) |
| Hotkeys | Start/Stop recording reachable without showing the OBS window |

Do not record desktop notifications. Pause if an unexpected email toast appears.

---

## Teleprompter — exact lines per scene

Speak naturally; times are guides.

### Scene 1 — Hook and context (0:00–0:45)

**Show:** Agent home / Test pane (or title with agent name).

**Say (exact):**

> This is the Finance Dashboard Access Agent — a Copilot Studio agent that doesn’t just answer questions. It collects a request, runs a Power Automate approval, simulates granting access, posts a summary to Teams, and replies with the outcome. Everything runs in a free Microsoft developer environment so the pattern is reproducible.

---

### Scene 2 — Agent conversation (0:45–2:30)

**Show:** Copilot Studio test pane.

**Do:**

1. Type: `I need access to the finance dashboard`
2. Justification: `Quarter-end forecast review for FP&A`
3. Timeframe: `Next 5 business days`
4. Leave the waiting-on-approval moment visible for a beat.

**Say (exact):**

> The topic asks for justification and timeframe, then calls a Power Automate flow as an action — that’s the agent taking work off the chat and into a measurable workflow.

---

### Scene 3 — Approval (2:30–4:00)

**Show:** Teams Approvals or the approval email.

**Do:**

1. Open the pending approval.
2. Briefly show title, requester, justification, timeframe.
3. Click **Approve**.

**Say (exact):**

> The flow started an Approve/Reject and waited. I’m approving as the manager so we can watch the side effects land.

---

### Scene 4 — Teams summary + agent reply (4:00–5:30)

**Show:** Channel `Finance Access Requests`, then Test pane.

**Do:**

1. Point out the new post: requester, justification, timeframe, decision, timestamp.
2. Optional: SharePoint/Dataverse row if Option A/B.
3. Return to the agent → final reply `Approved and access granted`.

**Say (exact):**

> On approval, the flow posts a clear audit-friendly summary to Teams and returns the result to Copilot Studio so the user gets a definitive answer in the same conversation.

---

### Scene 5 — Why it matters (5:30–6:30)

**Show:** Optional flow canvas or solution `FinanceDashboardAccessAgent`.

**Say (exact):**

> This pattern — agent, actions, approval, channel notification, traceable outcome — is what teams need when they move from Q&A bots to agents that actually move work. The solution is exported and unpacked on GitHub so someone else can pack, import, and rebind connections in their own developer environment.

---

### Scene 6 — Buffer / optional reject (6:30–8:00)

Use only if needed:

- ~20–30s reject-path mention: same flow branches to Rejected and still posts to Teams, **or**
- ~20–30s README / `pac solution unpack` for technical viewers.

**End on:** agent final reply + Teams post side by side.

---

## On-screen checklist while recording

- [ ] Trigger phrase spoken or typed clearly
- [ ] Justification and timeframe audible/visible
- [ ] Approval UI visible before click
- [ ] Teams post readable (zoom if needed)
- [ ] Final agent reply visible
- [ ] No secrets, personal production data, or unrelated emails on screen

---

## 2-minute short-cut version

Use when you need a tight cut for social / resume link.

| Time | Show | Say / do |
| --- | --- | --- |
| 0:00–0:20 | Test pane | *“Finance Dashboard Access Agent — Copilot Studio plus Power Automate approval, Teams audit post, outcome back in chat.”* |
| 0:20–0:50 | Type + answers | Phrase → `Quarter-end forecast review for FP&A` → `Next 5 business days` → wait beat |
| 0:50–1:20 | Approvals | Open → Approve → *“Approve/Reject wait, then side effects.”* |
| 1:20–1:50 | Teams + reply | Point at Approved post → cut to `Approved and access granted` |
| 1:50–2:00 | Side by side | *“Pattern is reproducible in a free developer environment — solution on GitHub.”* |

Skip reject path, solution canvas, and SharePoint close-up in the short cut.

---

## After recording

1. Publish unlisted (YouTube / Stream / Loom).
2. Keep URL for README — see [`post-build.md`](./post-build.md).
3. Do **not** commit raw video binaries to git unless you intentionally host them elsewhere.
