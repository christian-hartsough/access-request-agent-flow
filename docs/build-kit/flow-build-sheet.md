# Flow build sheet — `Request Finance Dashboard Access`

Paste-ready build sheet for the Power Automate cloud flow. Use in a **developer environment**. Do not put real tenant IDs, secrets, company names, or personal emails into this repo — use the placeholders below.

**Unverified in this package:** exact trigger connector display name (“When Copilot Studio calls a flow” vs “When an agent calls the flow” vs “Run a flow from Copilot”), and whether named trigger inputs serialize as `UserEmail` / `Justification` / `Timeframe` or as `text` / `text_1` / `text_2` in expressions. Prefer the **Dynamic content** picker; use the expression fallbacks only if the picker labels differ.

---

## Locked names

| Item | Value |
| --- | --- |
| Flow display name | `Request Finance Dashboard Access` |
| Approver | `APPROVER_UPN_PLACEHOLDER` (yourself for the solo demo) |
| Teams team | `Portfolio Demos` |
| Teams channel | `Finance Access Requests` |
| SharePoint list (Option A) | `FinanceDashboardAccessLog` |
| Site URL | `SITE_URL_PLACEHOLDER` |

---

## 0. Create the flow

1. Power Automate → **Create** → **Instant cloud flow** (or **Cloud flow**).
2. Flow name: `Request Finance Dashboard Access`.
3. Trigger (preferred for the agent): search **Copilot** / **agent** → pick **When an agent calls the flow** / **When Copilot Studio calls a flow** *(verify exact label in your tenant)*.
4. While unit-testing alone: you may start with **Manually trigger a flow**, then recreate or switch to the Copilot/agent trigger before wiring the agent.

---

## 1. Trigger inputs (exact names / types)

Add three **Text** inputs on the trigger. Names must match exactly (case-sensitive for expressions):

| Input name | Type | Description (optional) |
| --- | --- | --- |
| `UserEmail` | Text | Requester email / UPN |
| `Justification` | Text | Why access is needed |
| `Timeframe` | Text | How long access is needed |

**Respond / return output name (add on each Respond action later):**

| Output name | Type | Values |
| --- | --- | --- |
| `ResultMessage` | Text | `Approved and access granted` or `Rejected` |

---

## 2. Actions in order (exact titles)

Use these **exact action titles** so expressions below match. After adding each action, open **… → Rename** and paste the title.

| # | Branch | Exact title | Connector / action |
| --- | --- | --- | --- |
| 1 | Main | `Start_and_wait_for_an_approval` | Approvals → **Start and wait for an approval** |
| 2 | Main | `Check_approval_outcome` | **Condition** |
| 3a | If yes | `Create_access_log_item` | SharePoint → **Create item** *(skip if Option C)* |
| 4a | If yes | `Post_Teams_Approved` | Teams → **Post message in a chat or channel** |
| 5a | If yes | `Respond_Approved` | **Respond to the agent** / **Respond to Copilot** *(verify label)* |
| 3b | If no | `Post_Teams_Rejected` | Teams → **Post message in a chat or channel** |
| 4b | If no | `Respond_Rejected` | **Respond to the agent** / **Respond to Copilot** |

Optional reject audit (not required for the demo): after `Post_Teams_Rejected`, clone `Create_access_log_item` with `Decision` = `Rejected`. Default sheet **does not** write an access-granted row on reject.

---

## 3. Action 1 — `Start_and_wait_for_an_approval`

| Field | Paste / select |
| --- | --- |
| Approval type | **Approve/Reject – First to respond** |
| Title | See expression below |
| Assigned to | `APPROVER_UPN_PLACEHOLDER` |
| Details | See expression below |

### Title (expression)

Open **Title** → **fx** → paste:

```text
concat('Finance dashboard access — ', triggerBody()?['UserEmail'])
```

**Fallback if `UserEmail` is empty at runtime** *(verify — try Dynamic content `UserEmail` first)*:

```text
concat('Finance dashboard access — ', triggerBody()?['text'])
```

### Details (expression)

```text
concat(
  'Requester: ', triggerBody()?['UserEmail'],
  '\nJustification: ', triggerBody()?['Justification'],
  '\nTimeframe: ', triggerBody()?['Timeframe']
)
```

**Fallback** if inputs serialize as `text` / `text_1` / `text_2` *(order = UserEmail, Justification, Timeframe)*:

```text
concat(
  'Requester: ', triggerBody()?['text'],
  '\nJustification: ', triggerBody()?['text_1'],
  '\nTimeframe: ', triggerBody()?['text_2']
)
```

---

## 4. Action 2 — `Check_approval_outcome`

Configure the condition with **Edit in advanced mode** (or the expression editor) and paste:

```text
equals(outputs('Start_and_wait_for_an_approval')?['body/outcome'], 'Approve')
```

**UI equivalent (no advanced mode):**

| Left | Operator | Right |
| --- | --- | --- |
| Dynamic content → **Outcome** (from `Start_and_wait_for_an_approval`) | **is equal to** | `Approve` |

`Approve` is case-sensitive. Do not use `Approved`.

---

## 5. If yes (approved)

### 5a. `Create_access_log_item` (Option A — SharePoint)

Skip this action entirely for **Option C** (Teams + return string only). See [`sharepoint-list-setup.md`](./sharepoint-list-setup.md).

| Field | Value |
| --- | --- |
| Site Address | `SITE_URL_PLACEHOLDER` |
| List Name | `FinanceDashboardAccessLog` |

**Item field mappings** (map each list column):

| List column | Value to paste / pick |
| --- | --- |
| Title | Expression below |
| Requester | Dynamic content **UserEmail** (or expression `triggerBody()?['UserEmail']`) |
| Justification | Dynamic content **Justification** |
| Timeframe | Dynamic content **Timeframe** |
| Decision | Literal text: `Approved` |
| Timestamp | Expression: `utcNow()` |

**Title expression:**

```text
concat('Access — ', triggerBody()?['UserEmail'], ' — Approved')
```

**Timestamp:** click the **Timestamp** field → **fx** → paste:

```text
utcNow()
```

If your list uses **Date and Time** for Timestamp, `utcNow()` is correct. If you created Timestamp as **Single line of text**, still use `utcNow()` (ISO string) or `string(utcNow())` *(verify)*.

### 5b. `Post_Teams_Approved`

| Field | Value |
| --- | --- |
| Post as | Flow bot *(default; verify)* |
| Post in | **Channel** |
| Team | `Portfolio Demos` |
| Channel | `Finance Access Requests` |
| Message | Switch to **HTML** / Code view if available; paste body below |

**Message body (HTML) — paste:**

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

If the designer rejects `@{...}` inside HTML, build the body as an **expression** instead:

```text
concat(
  '<p><strong>Finance dashboard access — Approved</strong></p><ul>',
  '<li><strong>Requester:</strong> ', triggerBody()?['UserEmail'], '</li>',
  '<li><strong>Justification:</strong> ', triggerBody()?['Justification'], '</li>',
  '<li><strong>Timeframe:</strong> ', triggerBody()?['Timeframe'], '</li>',
  '<li><strong>Decision:</strong> Approved</li>',
  '<li><strong>Timestamp:</strong> ', utcNow(), '</li>',
  '</ul>'
)
```

### 5c. `Respond_Approved`

Add output:

| Name | Type | Value |
| --- | --- | --- |
| `ResultMessage` | Text | `Approved and access granted` |

Exact string (copy including spaces/casing):

```text
Approved and access granted
```

---

## 6. If no (rejected)

### 6a. `Post_Teams_Rejected`

Same Team / Channel as approved. **Message body (HTML):**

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
concat(
  '<p><strong>Finance dashboard access — Rejected</strong></p><ul>',
  '<li><strong>Requester:</strong> ', triggerBody()?['UserEmail'], '</li>',
  '<li><strong>Justification:</strong> ', triggerBody()?['Justification'], '</li>',
  '<li><strong>Timeframe:</strong> ', triggerBody()?['Timeframe'], '</li>',
  '<li><strong>Decision:</strong> Rejected</li>',
  '<li><strong>Timestamp:</strong> ', utcNow(), '</li>',
  '</ul>'
)
```

### 6b. `Respond_Rejected`

| Name | Type | Value |
| --- | --- | --- |
| `ResultMessage` | Text | `Rejected` |

```text
Rejected
```

---

## 7. Save and connections

1. **Save** the flow.
2. Authenticate connections as the demo account: Approvals, Teams, and SharePoint *(if Option A)*.
3. Confirm the flow appears when adding an action/tool inside Copilot Studio (same environment).

---

## Quick reference — all paste strings

| Purpose | Exact paste |
| --- | --- |
| Approval title | `concat('Finance dashboard access — ', triggerBody()?['UserEmail'])` |
| Condition | `equals(outputs('Start_and_wait_for_an_approval')?['body/outcome'], 'Approve')` |
| Timestamp | `utcNow()` |
| Decision (approve row) | `Approved` |
| Respond approve | `Approved and access granted` |
| Respond reject | `Rejected` |

---

## Honesty checklist (unverified until you build)

- [ ] Trigger display name in your tenant
- [ ] Trigger body property names (`UserEmail` vs `text`)
- [ ] “Respond to the agent” vs “Respond to Copilot” label
- [ ] Teams “Post message” HTML vs Adaptive Card only in your connector version
- [ ] SharePoint Create item column internal names after list creation (see setup doc)
