# Finance Dashboard Access Agent — linear runbook

One file. Start at step 1. Do not jump between docs. Every paste lives in a fenced block under the step that needs it.

**Machine:** Windows desktop (`Hartso`)  
**Repo folder:** `C:\Users\Hartso\Documents\finance-access-agent`  
**Locked names:** agent `Finance Dashboard Access Agent` · flow `Request Finance Dashboard Access` · solution `FinanceDashboardAccessAgent` · team `Portfolio Demos` · channel `Finance Access Requests` · list `FinanceDashboardAccessLog`

**Rules:** Use your **Microsoft 365 Developer Program** work/school account only. Do not put real secrets, tenant GUIDs, or personal production emails into git. Keep private notes (env URL, your UPN) outside the repo.

**Before you start:** Pull this runbook onto disk if the clone is still on old `main`:

```powershell
cd C:\Users\Hartso\Documents\finance-access-agent
git fetch origin
git checkout cursor/build-assets
git pull origin cursor/build-assets
```

---

# Part A — Accounts and environment

### A1. Open the Microsoft 365 Developer Program

1. In Edge or Chrome, go to:

```text
https://developer.microsoft.com/microsoft-365/dev-program
```

2. Sign in with your **work or school** Developer Program account (not a personal outlook.com / gmail consumer account for this demo path).
3. **Success:** You see your developer subscription / tenant dashboard (or a Join / Set up flow).

> **If you see** a personal Microsoft account warning or no developer tenant: switch accounts (avatar → sign out) and sign in with the Dev Program work/school UPN.

### A2. Confirm you can open Microsoft 365 apps

1. Open:

```text
https://www.office.com
```

2. Sign in with the same Dev Program account.
3. **Success:** App launcher shows Outlook, Teams, OneDrive, etc.

### A3. Activate the Power Apps Developer Plan

1. Open:

```text
https://www.microsoft.com/power-platform/products/power-apps/free
```

   (or search “Power Apps Developer Plan” and open the official Microsoft page)

2. Choose **Get started** / **Start free** for the **Developer Plan**.
3. When prompted, pick your **work/school** Dev Program account and the developer tenant.
4. **Success:** You land in a Power Apps experience and a **developer environment** is created or offered.

> **If you see** “you need a work or school account”: stop using a personal MSA; use the Dev Program UPN.  
> **If you see** only a 30-day trial offer: that also works for this demo — accept it into the same tenant, then continue.

### A4. Open make.powerapps.com and pick the environment

1. Open:

```text
https://make.powerapps.com
```

2. Top-right environment picker → select the **Developer** environment (name often includes “Developer” or your org + Dev).
3. **Success:** The shell loads; left nav shows Home, Create, Apps, Flows (or Solutions), etc., for that environment.

> **If you see** the default org / production environment only: open the picker again and choose the Developer one. Building in the wrong env is the #1 later failure.

### A5. Confirm Power Automate and Copilot Studio in the same environment

1. Open Power Automate (same env):

```text
https://make.powerautomate.com
```

2. Confirm the environment name matches step A4.
3. Open Copilot Studio (same env):

```text
https://copilotstudio.microsoft.com
```

4. Confirm the environment name matches again.
5. **Success:** All three portals show the same developer environment name.

> **If you see** a different environment in Copilot Studio: use the environment switcher until it matches make.powerapps.com.

### A6. Create Teams team `Portfolio Demos`

1. Open the **Teams** desktop app (already on this machine) or https://teams.microsoft.com — sign in with the Dev Program account.
2. Left rail → **Teams** → **Join or create a team** → **Create team** → **From scratch** (or **Other**).
3. Privacy: **Private** is fine.
4. Name — paste:

```text
Portfolio Demos
```

5. Create the team (skip adding members for a solo demo).
6. **Success:** Team `Portfolio Demos` appears in your team list.

### A7. Create channel `Finance Access Requests`

1. Next to team `Portfolio Demos` → **⋯** → **Add channel**.
2. Channel name — paste:

```text
Finance Access Requests
```

3. Create.
4. Optional: post one pin message so the channel is easy to find on camera:

```text
Demo channel for finance dashboard access approvals.
```

5. **Success:** Channel is listed under `Portfolio Demos`.

### A8. GitHub CLI login

1. Open **Windows PowerShell**.
2. Paste and run:

```powershell
gh auth login
```

3. Choose: **GitHub.com** → **HTTPS** → authenticate via browser → log in as the account that owns `christian-hartsough/finance-access-agent`.
4. Verify:

```powershell
gh auth status
```

5. **Success:** Shows you are logged in to github.com.

> **If you see** “not logged into any GitHub hosts”: re-run `gh auth login` and finish the browser step.

### A9. Power Platform CLI auth

1. In PowerShell, paste:

```powershell
pac auth create
```

2. Complete the browser device/login with the **same** Dev Program work/school account.
3. List profiles and environments:

```powershell
pac auth list
pac env list
```

4. Select your developer environment (use the **Environment Id** or URL from the list — keep it in private notes, do not commit):

```powershell
pac env select --environment PASTE_ENV_ID_OR_URL_HERE
```

5. **Success:** `pac env list` shows a `*` (or selected) on the developer environment.

> **If you see** empty `pac auth list`: `pac` is not authenticated — re-run `pac auth create`.  
> **If you see** `pac` not recognized: open a **new** PowerShell window (PATH was updated when pac was installed) or run `$env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")`.

### A10. Part A checkpoint

- [ ] Developer Plan / trial active  
- [ ] make.powerapps.com on **developer** environment  
- [ ] Teams team + channel exist  
- [ ] `gh auth status` OK  
- [ ] `pac auth list` + env selected  

---

# Part B — SharePoint list (simulated grant)

**Option C shortcut:** If you want the minimum path, skip Part B entirely. In Part C omit the SharePoint **Create item** action. Audit trail = Teams posts only. Note Option C in the README later.

### B1. Create or open a SharePoint site

1. Open:

```text
https://www.office.com
```

2. App launcher → **SharePoint** → open an existing team site, or **Create site** → **Team site**.
3. Copy the site URL from the browser address bar (shape only — do not commit the real URL):

```text
https://YOURTENANT.sharepoint.com/sites/YOURSITE
```

4. Keep that URL in the clipboard for B3.

### B2. Confirm PnP.PowerShell is available

```powershell
Get-Module PnP.PowerShell -ListAvailable
```

**Success:** Version listed (desktop prep installed 3.5.0 CurrentUser).

> **If you see** nothing: `Install-Module PnP.PowerShell -Scope CurrentUser`

### B3. Run the list script from the repo folder

1. Go to the repo:

```powershell
cd C:\Users\Hartso\Documents\finance-access-agent
```

2. Run (paste **your** site URL in place of the placeholder):

```powershell
.\docs\build-kit\create-finance-dashboard-access-log.ps1 -SiteUrl "https://YOURTENANT.sharepoint.com/sites/YOURSITE"
```

3. Complete the interactive browser login when PnP opens it.
4. **Success:** Console ends with something like: `Done. Use list name 'FinanceDashboardAccessLog' in the SharePoint Create item action.`

> **If you see** script not found: you are not on `cursor/build-assets` — re-run the git checkout/pull at the top of this runbook.  
> **If you see** `Connect-PnPOnline` / interactive auth fail: try `-DeviceLogin` by editing the script’s `Connect-PnPOnline` line locally (do not commit that change unless you intend to), or create the list with the click path in B4.  
> **If you see** “list already exists”: OK — fields are ensured; continue.

### B4. Click-by-click fallback (only if B3 failed)

1. On the SharePoint site → **New** → **List** → **Blank list**.
2. Name:

```text
FinanceDashboardAccessLog
```

3. Add columns (each: require information where noted):

| Column | Type |
| --- | --- |
| Requester | Single line of text (required) |
| Justification | Multiple lines of text (required) |
| Timeframe | Single line of text (required) |
| Decision | Single line of text (required) |
| Timestamp | Date and time, include time (required) |

4. Leave built-in **Title** as-is.
5. **Success:** List opens with those columns visible.

### B5. Part B checkpoint

- [ ] List `FinanceDashboardAccessLog` exists **or** you chose Option C  
- [ ] Site URL saved in private notes for the flow  

---

# Part C — Power Automate flow

Stay in the **same developer environment** as Part A.

### C1. Create the cloud flow

1. Open https://make.powerautomate.com → confirm environment.
2. Left nav → **Create**.
3. Choose **Instant cloud flow** (or **Build an instant cloud flow**).
4. Flow name — paste:

```text
Request Finance Dashboard Access
```

5. For the trigger search box, type `agent` or `Copilot`. Select:

```text
When an agent calls the flow
```

   (Your tenant may say **When Copilot Studio calls a flow** or **Run a flow from Copilot** — pick the Copilot/agent trigger, not Manual.)

6. Create.
7. **Success:** Designer opens with that trigger as the first card.

> **If you see** only Manual trigger: create with Manual for a dry run, then **New step** is wrong — instead recreate the flow with the agent trigger before Part D (the agent cannot call a Manual-only flow).

### C2. Add trigger input `UserEmail`

1. On the trigger card → **Add an input** → **Text**.
2. Replace the default name with:

```text
UserEmail
```

3. **Success:** First text input shows `UserEmail`.

### C3. Add trigger input `Justification`

1. **Add an input** → **Text**.
2. Name:

```text
Justification
```

### C4. Add trigger input `Timeframe`

1. **Add an input** → **Text**.
2. Name:

```text
Timeframe
```

3. **Success:** Trigger shows three text inputs in this order: UserEmail, Justification, Timeframe.

### C5. Add approval action

1. **+ New step** → search `Start and wait for an approval` → select it (Approvals).
2. Rename the action (⋯ → **Rename**) to exactly:

```text
Start_and_wait_for_an_approval
```

3. **Approval type:** `Approve/Reject - First to respond`
4. **Assigned to:** type your sandbox UPN (yourself for the solo demo). Keep it out of git.
5. **Title:** click the field → **fx** (Expression) → paste → **OK**:

```text
concat('Finance dashboard access — ', triggerBody()?['UserEmail'])
```

6. **Details:** **fx** → paste → **OK**:

```text
concat('Requester: ', triggerBody()?['UserEmail'], '\nJustification: ', triggerBody()?['Justification'], '\nTimeframe: ', triggerBody()?['Timeframe'])
```

7. Sign in to the Approvals connection if prompted (Dev Program account).
8. **Success:** Action card shows type, title expression, assignee, details.

> **If you see** dynamic content with `text` / `text_1` / `text_2` instead of names: use this Title instead:  
> `concat('Finance dashboard access — ', triggerBody()?['text'])`  
> and Details:  
> `concat('Requester: ', triggerBody()?['text'], '\nJustification: ', triggerBody()?['text_1'], '\nTimeframe: ', triggerBody()?['text_2'])`

### C6. Add condition `Check_approval_outcome`

1. **+ New step** → **Condition** (Control).
2. Rename to:

```text
Check_approval_outcome
```

3. Prefer **Edit in advanced mode** (or the three-dot / formula entry) and paste:

```text
equals(outputs('Start_and_wait_for_an_approval')?['body/outcome'], 'Approve')
```

4. Or simple mode: left = dynamic content **Outcome** from the approval; operator **is equal to**; right:

```text
Approve
```

5. **Success:** Condition has **If yes** and **If no** branches.

> **If you see** runs always taking **If no**: you typed `Approved` — it must be exactly `Approve`.

### C7. If yes — SharePoint Create item (skip for Option C)

1. In **If yes** → **Add an action** → SharePoint → **Create item**.
2. Rename to:

```text
Create_access_log_item
```

3. **Site Address:** your site from Part B (picker or enter URL).
4. **List Name:**

```text
FinanceDashboardAccessLog
```

5. Map fields:

| Field | How |
| --- | --- |
| Title | **fx** → paste block below |
| Requester | Dynamic content **UserEmail** |
| Justification | Dynamic content **Justification** |
| Timeframe | Dynamic content **Timeframe** |
| Decision | Type literally: `Approved` |
| Timestamp | **fx** → `utcNow()` |

**Title expression:**

```text
concat('Access — ', triggerBody()?['UserEmail'], ' — Approved')
```

**Timestamp expression:**

```text
utcNow()
```

**Decision literal:**

```text
Approved
```

6. Sign in to SharePoint connection if prompted.
7. **Success:** All columns mapped; no red errors on the card.

> **If you see** missing columns: re-open List Name so fields refresh, or fix list columns in Part B.  
> **If you chose Option C:** delete this action and continue at C8.

### C8. If yes — Teams post (Approved)

1. Still in **If yes** → **Add an action** → Microsoft Teams → **Post message in a chat or channel**.
2. Rename to:

```text
Post_Teams_Approved
```

3. **Post in:** Channel  
4. **Team:** `Portfolio Demos`  
5. **Channel:** `Finance Access Requests`  
6. **Message:** switch to HTML/code if available, or use **fx** with the expression form.

**HTML (try first):**

```html
<p><strong>Finance dashboard access — Approved</strong></p>
<ul>
  <li><strong>Requester:</strong> @{triggerBody()?['UserEmail']}</li>
  <li><strong>Justification:</strong> @{triggerBody()?['Justification']}</li>
  <li><strong>Timeframe:</strong> @{triggerBody()?['Timeframe']}</li>
  <li><strong>Decision:</strong> Approved</li>
  <li><strong>Timestamp:</strong> @{utcNow()}</li>
</ul>
```

**Expression form (if HTML tokens fail):**

```text
concat('<p><strong>Finance dashboard access — Approved</strong></p><ul><li><strong>Requester:</strong> ', triggerBody()?['UserEmail'], '</li><li><strong>Justification:</strong> ', triggerBody()?['Justification'], '</li><li><strong>Timeframe:</strong> ', triggerBody()?['Timeframe'], '</li><li><strong>Decision:</strong> Approved</li><li><strong>Timestamp:</strong> ', utcNow(), '</li></ul>')
```

7. Sign in to Teams connection if prompted.
8. **Success:** Team/channel selected; message body filled.

> **If you see** team/channel empty: confirm you are a member of `Portfolio Demos` with this account; re-auth the Teams connection.

### C9. If yes — Respond to agent (Approved)

1. Still in **If yes** → **Add an action** → search `Respond to the agent` or `Respond to Copilot` → select it.
2. Rename to:

```text
Respond_Approved
```

3. **Add an output** → Text. Name:

```text
ResultMessage
```

4. Value — paste exactly:

```text
Approved and access granted
```

5. **Success:** Output `ResultMessage` shows that string.

### C10. If no — Teams post (Rejected)

1. In **If no** → **Add an action** → Teams → **Post message in a chat or channel**.
2. Rename to:

```text
Post_Teams_Rejected
```

3. Same Team / Channel as C8.
4. Message HTML:

```html
<p><strong>Finance dashboard access — Rejected</strong></p>
<ul>
  <li><strong>Requester:</strong> @{triggerBody()?['UserEmail']}</li>
  <li><strong>Justification:</strong> @{triggerBody()?['Justification']}</li>
  <li><strong>Timeframe:</strong> @{triggerBody()?['Timeframe']}</li>
  <li><strong>Decision:</strong> Rejected</li>
  <li><strong>Timestamp:</strong> @{utcNow()}</li>
</ul>
```

**Expression form:**

```text
concat('<p><strong>Finance dashboard access — Rejected</strong></p><ul><li><strong>Requester:</strong> ', triggerBody()?['UserEmail'], '</li><li><strong>Justification:</strong> ', triggerBody()?['Justification'], '</li><li><strong>Timeframe:</strong> ', triggerBody()?['Timeframe'], '</li><li><strong>Decision:</strong> Rejected</li><li><strong>Timestamp:</strong> ', utcNow(), '</li></ul>')
```

### C11. If no — Respond to agent (Rejected)

1. Still in **If no** → **Respond to the agent** / **Respond to Copilot**.
2. Rename to:

```text
Respond_Rejected
```

3. Output name:

```text
ResultMessage
```

4. Value:

```text
Rejected
```

### C12. Save the flow

1. Top bar → **Save**.
2. Fix any validation errors (red !).
3. **Success:** “Flow ready” / saved with no errors; connections show green / connected.

### C13. Part C checkpoint

- [ ] Flow name exact  
- [ ] Three inputs  
- [ ] Approval + condition `Approve`  
- [ ] Both branches post to Teams and Respond  
- [ ] SharePoint create only on approve (or Option C)  

---

# Part D — Copilot Studio agent and topic

### D1. Create the agent

1. Open https://copilotstudio.microsoft.com → same developer environment.
2. **Create** → **New agent** (or **+ New agent**).
3. Name — paste:

```text
Finance Dashboard Access Agent
```

4. Description — paste:

```text
Collects finance dashboard access requests, runs a Power Automate approve/reject workflow, simulates granting access on approval, posts a Teams summary, and replies with the outcome.
```

5. Instructions / guidance — paste:

```text
You help users request temporary access to the finance dashboard.
When a user asks for finance dashboard access, use the RequestFinanceDashboardAccess topic.
Collect a brief justification and a timeframe before starting approval.
Do not invent approval outcomes. After the flow returns, reply with the exact result string from the flow.
Do not ask for passwords, secrets, or production account credentials.
Keep answers concise and professional.
```

6. Create / Confirm.
7. **Success:** Agent overview shows that name.

### D2. Create topic from blank

1. Left nav → **Topics**.
2. **+ Add a topic** → **From blank**.
3. Topic name — paste (no periods):

```text
RequestFinanceDashboardAccess
```

4. **Success:** Canvas shows a Trigger node.

### D3. Paste topic YAML (preferred)

1. On the topic canvas → **More** (⋯) → **Open code editor**.
2. Select all existing YAML → Delete.
3. Paste **only** the block below (from `kind:` through `outputType: {}`):

```yaml
kind: AdaptiveDialog
modelDescription: Collects justification and timeframe for a finance dashboard access request, calls the Power Automate approval flow, and replies with the outcome.
beginDialog:
  kind: OnRecognizedIntent
  id: main
  intent:
    displayName: RequestFinanceDashboardAccess
    triggerQueries:
      - I need access to the finance dashboard
      - Request finance dashboard access
      - finance dashboard access
      - get finance dashboard access
      - approve me for the finance dashboard
  actions:
    - kind: SendMessage
      id: ackRequest
      message: I can help with a finance dashboard access request. I will collect a short justification and timeframe, then start an approval.
    - kind: Question
      id: askJustification
      alwaysPrompt: false
      variable: init:Topic.Justification
      prompt: What is the justification for access? One sentence is enough.
      entity: StringPrebuiltEntity
    - kind: Question
      id: askTimeframe
      alwaysPrompt: false
      variable: init:Topic.Timeframe
      prompt: What timeframe do you need access for? For example, Next 5 business days.
      entity: StringPrebuiltEntity
    - kind: SendMessage
      id: startingApproval
      message: Thanks. I am starting the approval now. This may take a moment while a manager responds.
    - kind: InvokeFlowAction
      id: callRequestFinanceDashboardAccess
      input:
        binding:
          UserEmail: =System.User.Email
          Justification: =Topic.Justification
          Timeframe: =Topic.Timeframe
      output:
        binding:
          ResultMessage: Topic.ResultMessage
      flowId: FLOW_ID_PLACEHOLDER
    - kind: SendMessage
      id: replyWithResult
      message: "{Topic.ResultMessage}"
inputType: {}
outputType: {}
```

4. **Save**, then **Close code editor**.
5. **Success:** Canvas shows Message → Question → Question → Message → Call flow → Message.

> **If you see** validation errors on paste: close the editor without saving and use **D4 click path** instead (Microsoft does not fully support designing complex topics only in YAML).  
> **If you see** `SendActivity` after Studio rewrites: OK — leave Studio’s rewrite.  
> **FLOW_ID_PLACEHOLDER:** do step D5 (pick the flow in the UI) so Studio fills the real `flowId`.

### D4. Click-by-click fallback (if YAML failed)

1. Trigger phrases — add each on its own line:

```text
I need access to the finance dashboard
```

```text
Request finance dashboard access
```

```text
finance dashboard access
```

```text
get finance dashboard access
```

```text
approve me for the finance dashboard
```

2. **+** under Trigger → **Send a message** — paste:

```text
I can help with a finance dashboard access request. I will collect a short justification and timeframe, then start an approval.
```

3. **+** → **Ask a question**  
   - Prompt:

```text
What is the justification for access? One sentence is enough.
```

   - Identify: **User's entire response** (or Text)  
   - Save as variable name: `Justification`

4. **+** → **Ask a question**  
   - Prompt:

```text
What timeframe do you need access for? For example, Next 5 business days.
```

   - Save as: `Timeframe`

5. **+** → **Send a message**:

```text
Thanks. I am starting the approval now. This may take a moment while a manager responds.
```

6. Continue at D5 to attach the flow, then D6 for the reply message.

### D5. Call the Power Automate flow from the topic

1. On the canvas, on the **InvokeFlowAction** node (or **+** → **Call an action** / **Call a tool**).
2. Select flow:

```text
Request Finance Dashboard Access
```

3. Map inputs:

| Flow input | Bind to |
| --- | --- |
| UserEmail | **System** → **User** → **Email** (or a Question variable if blank in Test) |
| Justification | `Topic.Justification` |
| Timeframe | `Topic.Timeframe` |

4. Map output `ResultMessage` → topic variable `ResultMessage`.
5. **Save**.
6. **Success:** Flow name appears on the node; no missing-input warnings.

> **If you see** the flow missing from the picker: wrong environment, or flow trigger is not the agent/Copilot trigger — fix Part C, Save, refresh Studio.  
> **If you see** blank email in Test later: add a Question “What email should we use for this request?” and bind UserEmail to that variable.

### D6. Reply with the flow result

1. After the flow node → Message node content should show the result variable, or paste:

```text
{Topic.ResultMessage}
```

2. Prefer the variable picker → **ResultMessage** if the brace form does not resolve.
3. **Save** the topic.

### D7. Part D checkpoint

- [ ] Agent named correctly  
- [ ] Topic `RequestFinanceDashboardAccess` saved  
- [ ] Flow wired with three inputs + ResultMessage  
- [ ] No `.` in topic name  

---

# Part E — Approve and reject tests

Keep Teams channel `Finance Access Requests` open in a second window. Keep Approvals (Teams app or email) ready.

### E1. Approve run — start the conversation

1. In Copilot Studio, open the agent → **Test** pane.
2. Paste / type:

```text
I need access to the finance dashboard
```

3. When asked for justification, paste:

```text
Quarter-end forecast review for FP&A
```

4. When asked for timeframe, paste:

```text
Next 5 business days
```

5. **Success:** Agent acknowledges and waits on approval (flow running).

### E2. Approve run — complete the approval

1. Open **Teams → Approvals** (or the approval email).
2. Open the pending item titled like `Finance dashboard access — …`.
3. Confirm justification and timeframe match E1.
4. Click **Approve**.
5. **Success:** Approval completes; flow run continues.

> **If you see** no approval after 1–2 minutes: Power Automate → **My flows** → this flow → **Run history** — check failures (connections) or still-running wait. Confirm **Assigned to** is your UPN.

### E3. Approve run — verify side effects

| Check | Expected |
| --- | --- |
| Teams channel | New post, **Decision: Approved**, same justification/timeframe, timestamp |
| SharePoint (if not Option C) | New item, Decision `Approved` |
| Test pane | Exact reply: `Approved and access granted` |

**Expected agent reply — must match exactly:**

```text
Approved and access granted
```

### E4. Reject run — new conversation

1. Start a **new** test chat (do not reuse the approved thread).
2. Type:

```text
Request finance dashboard access
```

3. Justification:

```text
Ad-hoc chart check for a meeting
```

4. Timeframe:

```text
Today only
```

5. In Approvals, open the **new** request → click **Reject**.
6. **Success:**

| Check | Expected |
| --- | --- |
| Teams | Post with **Decision: Rejected** |
| Agent reply | Exact: `Rejected` |

```text
Rejected
```

> **If you see** condition always Reject after you clicked Approve: Outcome compare string is wrong (`Approve` vs `Approved`). Fix C6.  
> **If you see** Teams post fails: rebind Teams connection; re-pick team/channel.  
> **If you see** empty agent reply: both branches need Respond with `ResultMessage`; re-map output in the topic.

### E5. Part E checkpoint

- [ ] Approve path green  
- [ ] Reject path green  
- [ ] Ready to record  

---

# Part F — Record with OBS

### F1. Pre-flight

- [ ] E3 and E4 passed  
- [ ] Mute Windows notifications  
- [ ] Close unrelated tabs  
- [ ] Browser zoom ~110% on Test pane and Teams  
- [ ] Headset mic selected (not camera mic) in Windows Sound  
- [ ] Folders ready: `C:\Users\Hartso\Desktop\FinanceAgentDemo\recordings`

### F2. Window layout

```text
LEFT:  Copilot Studio Test pane (primary)
RIGHT: Teams → Portfolio Demos → Finance Access Requests
```

For the approval scene, switch primary to **Teams Approvals** (or email), then back to Teams channel, then Test pane.

### F3. OBS settings

1. Open **OBS Studio**.
2. **Settings → Video:**

| Setting | Value |
| --- | --- |
| Base (Canvas) Resolution | `1920x1080` |
| Output (Scaled) Resolution | `1920x1080` |
| FPS | `30` |

3. **Settings → Output:** Encoder x264 or hardware; bitrate ~6000 kbps; recording path:

```text
C:\Users\Hartso\Desktop\FinanceAgentDemo\recordings
```

4. **Settings → Audio:** Mic/Aux = your **headset** microphone.
5. Sources → **Display Capture** (primary monitor) or **Window Capture** (browser).
6. **Success:** Preview shows 1080p canvas; mic meter moves when you speak.

> **If you see** wrong mic: Windows Sound → Input → set headset as default, then re-pick in OBS.

### F4. Record — narration lines (say these)

Start recording, then:

**0:00–0:45 — say:**

```text
This is the Finance Dashboard Access Agent — a Copilot Studio agent that doesn’t just answer questions. It collects a request, runs a Power Automate approval, simulates granting access, posts a summary to Teams, and replies with the outcome. Everything runs in a free Microsoft developer environment so the pattern is reproducible.
```

**0:45–2:30 — do:** type `I need access to the finance dashboard` → justification `Quarter-end forecast review for FP&A` → timeframe `Next 5 business days` → pause on waiting. **Say:**

```text
The topic asks for justification and timeframe, then calls a Power Automate flow as an action — that’s the agent taking work off the chat and into a measurable workflow.
```

**2:30–4:00 — do:** open Approvals → show fields → **Approve**. **Say:**

```text
The flow started an Approve/Reject and waited. I’m approving as the manager so we can watch the side effects land.
```

**4:00–5:30 — do:** show Teams Approved post → optional SharePoint row → Test pane final reply. **Say:**

```text
On approval, the flow posts a clear audit-friendly summary to Teams and returns the result to Copilot Studio so the user gets a definitive answer in the same conversation.
```

**5:30–6:30 — optional flow/solution glance. Say:**

```text
This pattern — agent, actions, approval, channel notification, traceable outcome — is what teams need when they move from Q&A bots to agents that actually move work. The solution is exported and unpacked on GitHub so someone else can pack, import, and rebind connections in their own developer environment.
```

6. Stop recording. **Success:** File appears under `FinanceAgentDemo\recordings`.

### F5. Publish the video

1. Upload to unlisted YouTube, Microsoft Stream, or Loom.
2. Copy the public/unlisted URL into private notes (for Part G).
3. **Success:** URL opens in a private window without exposing secrets on screen.

---

# Part G — Export, unpack, pack, commit with video link

### G1. Create the unmanaged solution

1. https://make.powerapps.com → same developer environment → **Solutions** → **New solution**.
2. Display name / Name:

```text
FinanceDashboardAccessAgent
```

3. Publisher: create/select a personal publisher (e.g. display `PortfolioDemo`) — do not invent GUIDs into git.
4. Create.

### G2. Add components

1. Open the solution → **Add existing**.
2. Add cloud flow `Request Finance Dashboard Access`.
3. Add agent `Finance Dashboard Access Agent`.
4. On the agent, use **Add required objects** so topics/dependencies travel.
5. **Success:** Both components listed in the solution.

> **If you see** export errors about a topic name with `.`:** rename the topic (no periods) and save before export.

### G3. Export unmanaged

1. Solution → **Export** → **Unmanaged** → Export / download.
2. Move the zip to the repo root. Expect a publisher prefix, e.g. `PortfolioDemo_FinanceDashboardAccessAgent.zip`.
3. **Success:** Zip sits in `C:\Users\Hartso\Documents\finance-access-agent\` (gitignored).

**Optional CLI export** (after `pac env select`):

```powershell
cd C:\Users\Hartso\Documents\finance-access-agent
pac solution export --name FinanceDashboardAccessAgent --path .\FinanceDashboardAccessAgent.zip --managed false
```

> **If you see** name not found: use the **unique name** from solution details (often includes publisher prefix).

### G4. Unpack into `.\solution`

```powershell
cd C:\Users\Hartso\Documents\finance-access-agent
pac solution unpack --zipfile .\YOUR_EXPORTED_SOLUTION.zip --folder .\solution
```

Replace `YOUR_EXPORTED_SOLUTION.zip` with the real filename.

Check help for YAML/modernflows flags on your pac:

```powershell
pac solution unpack --help
```

**Success:** You see `solution\Other\Solution.xml` and/or `solution\solutions\<Name>\solution.yml`.

> **If you see** packager errors: confirm zip path; confirm export completed.  
> On re-unpack after deleting components, add `--allowDelete`.

### G5. Review before staging

```powershell
git status
```

Skim new files for secrets, real emails, connection strings. Restore `solution\README.md` from git if unpack overwrote it.

### G6. Optional pack smoke check

```powershell
pac solution pack --folder .\solution --zipfile .\FinanceDashboardAccessAgent-packed.zip
```

**Success:** Packed zip created. (Packing the old notes-only placeholder without a real unpack is **expected to fail**.)

### G7. Put the video link in README

1. Open `README.md`.
2. Find `VIDEO_URL_PLACEHOLDER` under **Demo video**.
3. Replace that section with (use your real unlisted URL):

```markdown
## Demo video

[5–8 minute walkthrough](https://YOUR_UNLISTED_VIDEO_URL_HERE)
```

4. If you used Option C, add one Prerequisite line: simulated grant write skipped; Teams post is the audit trail.
5. **Success:** No `VIDEO_URL_PLACEHOLDER` left; link opens.

### G8. Commit and push

```powershell
cd C:\Users\Hartso\Documents\finance-access-agent
git checkout -b cursor/solution-export-5a04
git add solution README.md
git status
git commit -m "Export FinanceDashboardAccessAgent solution and link demo video"
git push -u origin HEAD
```

Then open a PR on GitHub (or `gh pr create`).

> **Do not** `git add` the `.zip` files (ignored).  
> **If you see** secrets in the diff: remove them before commit.

### G9. Done checklist

- [ ] Approve + reject tested  
- [ ] Video published and linked  
- [ ] Solution unpacked under `solution/`  
- [ ] README has video link, no secrets  
- [ ] PR opened for the export  

---

## Quick troubleshooting (cross-cutting)

| You see | Do this |
| --- | --- |
| Wrong Power Platform environment | Switch env in every portal before building |
| Flow not in Copilot action picker | Same env + agent/Copilot trigger + Save + refresh |
| Approval never arrives | Check Assigned to UPN; Teams Approvals app; flow run history |
| Teams post fails | Re-auth Teams; re-select `Portfolio Demos` / `Finance Access Requests` |
| SharePoint create fails | Confirm list/columns; or switch to Option C |
| Agent reply empty | Respond on **both** branches; remap `ResultMessage` |
| `pac` / `gh` unknown cmd | New PowerShell window after install |
