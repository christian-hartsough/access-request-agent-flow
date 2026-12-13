# End-to-end test script

Run in the **same developer environment** as the agent and flow. Use placeholder emails only in screenshots destined for public repos.

**Unverified until you run:** Approvals delivery latency in your Dev Program tenant; whether the Test pane populates `System.User.Email`.

---

## Preconditions

- [ ] Flow `Request Finance Dashboard Access` saved; Approvals + Teams (+ SharePoint if Option A) connected
- [ ] Agent `Finance Dashboard Access Agent` published or Test pane can call unpublished topics *(verify studio behavior)*
- [ ] Topic `RequestFinanceDashboardAccess` calls the flow; inputs mapped
- [ ] Teams team `Portfolio Demos` / channel `Finance Access Requests` open
- [ ] Approver mailbox / Teams Approvals ready for `APPROVER_UPN_PLACEHOLDER`
- [ ] SharePoint list exists **or** Option C documented

---

## Run A — Approve

### Exact inputs

| Step | Who | Exact input |
| --- | --- | --- |
| 1 | You → Test pane | `I need access to the finance dashboard` |
| 2 | You → justification | `Quarter-end forecast review for FP&A` |
| 3 | You → timeframe | `Next 5 business days` |
| 4 | You → UserEmail *(only if asked)* | `demo.user@YOURTENANT.onmicrosoft.com` *(placeholder shape — use your sandbox UPN, do not commit it)* |
| 5 | Approver | Open approval titled like `Finance dashboard access — …` → **Approve** |

### Expected outputs

| Check | Expected |
| --- | --- |
| Agent while waiting | Acknowledgement / “starting approval” style message; conversation waits on the flow |
| Approval payload | Shows requester, justification `Quarter-end forecast review for FP&A`, timeframe `Next 5 business days` |
| Teams channel | New post: Decision **Approved**, same requester / justification / timeframe, timestamp present |
| SharePoint (Option A only) | New item: Decision `Approved`, fields populated, Timestamp set |
| SharePoint (Option C) | No list write — skip this check |
| Agent final reply | Exact string: `Approved and access granted` |

---

## Run B — Reject

Start a **new** test conversation (do not reuse the approved thread).

### Exact inputs

| Step | Who | Exact input |
| --- | --- | --- |
| 1 | You → Test pane | `Request finance dashboard access` |
| 2 | You → justification | `Ad-hoc chart check for a meeting` |
| 3 | You → timeframe | `Today only` |
| 4 | Approver | Open new pending approval → **Reject** |

### Expected outputs

| Check | Expected |
| --- | --- |
| Teams channel | New post: Decision **Rejected**, justification / timeframe from this run |
| SharePoint (default sheet) | **No** new “Approved” row; reject write only if you added it deliberately |
| Agent final reply | Exact string: `Rejected` |

---

## Pass / fail log (copy for notes)

```text
Date (local): _______________
Environment: developer
Option A / B / C: ___

Approve run: PASS / FAIL
  Teams post: Y/N
  List item: Y/N/NA
  Agent reply exact: Y/N

Reject run: PASS / FAIL
  Teams post: Y/N
  Agent reply exact: Y/N

Notes:
```

---

## Troubleshooting

| Symptom | Likely cause | What to try |
| --- | --- | --- |
| Flow run fails immediately on Approvals / Teams / SharePoint | Connection not authenticated or wrong account | Open the flow → connection references → sign in again as the demo account; re-save |
| Flow does not appear when adding an action in the agent | Different environment; flow not saved; wrong trigger type | Confirm agent and flow are in the **same** environment; trigger must be Copilot/agent (“When an agent calls the flow”), not only Manual; refresh Studio |
| Topic saves but Test never calls the flow | Trigger phrases not hitting topic; generative orchestration ignoring topic | Add/clearer trigger phrases; set topic description/`modelDescription`; temporarily disable competing topics; use classic trigger phrases |
| Approval email / Teams Approvals notification not arriving | Assignee UPN wrong; Approvals mail delayed; junk folder | Confirm **Assigned to** = your sandbox UPN; check Teams **Approvals** app; wait 1–2 minutes; check flow run history for “Start and wait” still running vs failed |
| Approval arrives but condition always takes Reject path | Compared to `Approved` instead of `Approve`; wrong Outcome field | Condition must equal **`Approve`** (case-sensitive); use Outcome from `Start_and_wait_for_an_approval` |
| Teams post action fails | Wrong team/channel; Flow bot not allowed; connection scope | Re-pick team `Portfolio Demos` and channel `Finance Access Requests`; re-auth Teams connection; confirm you are a member of the team |
| Teams post succeeds but HTML looks raw | Channel message mode / Adaptive Card only | Use expression `concat(...)` HTML body from the flow sheet, or post plain text with line breaks |
| SharePoint Create item fails | List missing; column internal name mismatch; site URL wrong | Re-run list setup; re-select columns from the Create item picker; confirm Option C if you want to skip |
| Agent reply empty or variable name shown | Respond output name ≠ topic binding; Respond missing on a branch | Both branches need Respond with `ResultMessage`; re-map output in InvokeFlowAction; verify in code editor |
| `System.User.Email` blank in Test | Test pane identity not populated | Ask for email with a Question node; or test from a channel where the user is signed in |
| Second run seems stuck | Previous approval still pending | Cancel/approve orphaned runs in flow history; reject/approve leftover Approvals |

---

## Done when

- [ ] Approve path: Teams post + exact agent reply (+ list item if Option A)
- [ ] Reject path: Teams post + exact agent reply `Rejected`
- [ ] No secrets or production emails captured in screenshots you will publish
