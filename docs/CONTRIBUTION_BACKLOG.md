# Contribution backlog

Only issue 1 is a confirmed static defect. Other entries are proposed improvements or test coverage investigations, not verified bugs. Check existing behavior before changing code.

## 1. Repair repository validation script

Area: `scripts/validate_repo.sh`

Acceptance criteria: bash -n succeeds; remove stray Markdown fences and verify Python import-check indentation.

## 2. Validate unknown edge endpoints

Area: `core/execution_engine.py`

Acceptance criteria: Reject edges referencing missing nodes with a descriptive validation error.

## 3. Reject duplicate node IDs

Area: `core/execution_engine.py`

Acceptance criteria: Return a clear validation error before execution.

## 4. Test cyclic graphs

Area: `core/execution_engine.py`

Acceptance criteria: Cover self-loops and disconnected cycles.

## 5. Test parallel execution levels

Area: `core/execution_engine.py`

Acceptance criteria: Verify independent nodes share a level and dependent nodes run later.

## 6. Test retry exhaustion

Area: `core/execution_engine.py`

Acceptance criteria: Verify terminal failure after configured attempts.

## 7. Test cancellation behavior

Area: `core/execution_engine.py`

Acceptance criteria: Verify cancellation does not leave a run indefinitely active.

## 8. Test private IPv4 destinations

Area: `core/ssrf_guard.py`

Acceptance criteria: Verify loopback and private ranges are rejected.

## 9. Test IPv6 destination validation

Area: `core/ssrf_guard.py`

Acceptance criteria: Cover loopback and unique-local addresses.

## 10. Test redirect safety

Area: `core/ssrf_guard.py`

Acceptance criteria: Verify redirects to blocked destinations cannot bypass validation.

## 11. Test sandbox timeouts

Area: `core/sandbox.py`

Acceptance criteria: Verify runaway code terminates within configured limits.

## 12. Test sandbox network isolation

Area: `core/sandbox.py`

Acceptance criteria: Verify sandboxed code cannot open outbound connections.

## 13. Add Github integration contract tests

Area: `integrations/github/handler.py`

Acceptance criteria: Mock provider HTTP calls; cover successful response, authentication failure and rate limiting.

## 14. Add Slack integration contract tests

Area: `integrations/slack/handler.py`

Acceptance criteria: Mock provider HTTP calls; cover successful response, authentication failure and rate limiting.

## 15. Add Telegram integration contract tests

Area: `integrations/telegram/handler.py`

Acceptance criteria: Mock provider HTTP calls; cover successful response, authentication failure and rate limiting.

## 16. Add Whatsapp integration contract tests

Area: `integrations/whatsapp/handler.py`

Acceptance criteria: Mock provider HTTP calls; cover successful response, authentication failure and rate limiting.

## 17. Add Airtable integration contract tests

Area: `integrations/airtable/handler.py`

Acceptance criteria: Mock provider HTTP calls; cover successful response, authentication failure and rate limiting.

## 18. Add Notion integration contract tests

Area: `integrations/notion/handler.py`

Acceptance criteria: Mock provider HTTP calls; cover successful response, authentication failure and rate limiting.

## 19. Add Discord integration contract tests

Area: `integrations/discord/handler.py`

Acceptance criteria: Mock provider HTTP calls; cover successful response, authentication failure and rate limiting.

## 20. Add Hubspot integration contract tests

Area: `integrations/hubspot/handler.py`

Acceptance criteria: Mock provider HTTP calls; cover successful response, authentication failure and rate limiting.

## 21. Add Google Gmail integration tests

Area: `integrations/google/gmail.py`

Acceptance criteria: Mock provider calls and cover success and expired credentials.

## 22. Add Google Drive integration tests

Area: `integrations/google/drive.py`

Acceptance criteria: Mock provider calls and cover success and expired credentials.

## 23. Add Google Calendar integration tests

Area: `integrations/google/calendar.py`

Acceptance criteria: Mock provider calls and cover success and expired credentials.

## 24. Add Google Sheets integration tests

Area: `integrations/google/sheets.py`

Acceptance criteria: Mock provider calls and cover success and expired credentials.

## 25. Test workflow ownership boundaries

Area: `api/routes/workflows.py`

Acceptance criteria: Verify users cannot access another user’s workflow.

## 26. Test malformed workflow payloads

Area: `api/routes/workflows.py`

Acceptance criteria: Verify invalid requests receive clear client errors.

## 27. Test execution history pagination

Area: `api/routes/executions.py`

Acceptance criteria: Cover empty results and page boundaries.

## 28. Test execution access controls

Area: `api/routes/executions.py`

Acceptance criteria: Verify cross-user execution access is denied.

## 29. Test malformed webhook requests

Area: `api/routes/webhooks.py`

Acceptance criteria: Cover invalid payloads and unsupported methods.

## 30. Test invalid schedule expressions

Area: `api/routes/schedules.py`

Acceptance criteria: Reject invalid expressions with a client error.

## 31. Test credential response redaction

Area: `api/routes/credentials.py`

Acceptance criteria: Verify secrets are never returned in listing responses.

## 32. Improve keyboard navigation in workflow editor

Area: `frontend/src/components/canvas/WorkflowEditor.tsx`

Acceptance criteria: Provide accessible focus and keyboard controls.

## 33. Add workflow editor empty-state guidance

Area: `frontend/src/components/canvas/WorkflowEditor.tsx`

Acceptance criteria: Show useful instructions for a new workflow.

## 34. Test unsaved workflow changes

Area: `frontend/src/components/canvas/WorkflowEditor.tsx`

Acceptance criteria: Cover editing and navigation with unsaved changes.

## 35. Test node picker search

Area: `frontend/src/components/panels/NodePicker.tsx`

Acceptance criteria: Cover matching, no results and keyboard selection.

## 36. Improve node configuration validation feedback

Area: `frontend/src/components/panels/NodePanel.tsx`

Acceptance criteria: Show actionable messages for invalid configuration.

## 37. Improve execution history loading and error states

Area: `frontend/src/components/pages/ExecutionsPage.tsx`

Acceptance criteria: Show loading, empty and recoverable error states.

## 38. Improve credential form accessibility

Area: `frontend/src/components/pages/CredentialsPage.tsx`

Acceptance criteria: Associate labels and errors with fields.

## 39. Test authentication form validation

Area: `frontend/src/components/LoginPage.tsx`

Acceptance criteria: Cover missing fields and failed login feedback.

## 40. Improve workflow list empty state

Area: `frontend/src/components/WorkflowList.tsx`

Acceptance criteria: Provide a clear create-workflow action.

## 41. Test API client error handling

Area: `frontend/src/api/client.ts`

Acceptance criteria: Cover network failures and unauthorized responses.

## 42. Test dead-letter queue behavior

Area: `core/dlq.py`

Acceptance criteria: Cover failed job storage and retry handling.

## 43. Test workflow version restoration

Area: `core/versioning.py`

Acceptance criteria: Verify restoring a version preserves expected workflow data.

## 44. Test audit event redaction

Area: `core/audit.py`

Acceptance criteria: Verify sensitive fields are excluded from audit records.

## 45. Document telemetry configuration

Area: `core/telemetry.py`

Acceptance criteria: Explain configuration and local verification steps.

## 46. Document deployment health checks

Area: `docker-compose.yml`

Acceptance criteria: Describe how to verify service readiness and troubleshoot startup.

## 47. Document local development setup

Area: `README.md`

Acceptance criteria: Provide reproducible setup and smoke-test commands.

## 48. Document workflow examples

Area: `README.md`

Acceptance criteria: Provide a minimal workflow example and expected output.

## 49. Document testing and review expectations

Area: `CONTRIBUTING.md`

Acceptance criteria: Explain test commands and PR review criteria.

## 50. Add frontend automated test command

Area: `frontend/package.json`

Acceptance criteria: Choose a test runner and demonstrate a passing component test.
