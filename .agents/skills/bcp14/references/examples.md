# Review examples

Assume the contract adopts BCP 14. These examples illustrate choices in fictional contracts.
For each review, check the source before applying the proposed change.

| Case | Source or problem | Review and expected meaning |
|---|---|---|
| Mandatory | The API requires a request ID. | “The client MUST send a request ID.” SHOULD would weaken the contract. |
| Prohibition | The agent MUST NOT log tokens. | Retain MUST NOT. SHOULD NOT would allow exceptions. |
| Recommendation | Clients SHOULD retry transient failures. | A retry might repeat a payment. Consider the risk before omitting a retry. |
| Discouraged behavior | Clients SHOULD NOT poll continuously. | A short diagnostic session might justify the additional load. Account for rate limits. |
| Optional behavior | Clients MAY send a trace ID. | The client chooses. Requiring a trace ID changes the contract. |
| Condition | The controller MUST renew the lease while it leads. | “While it leads, the controller MUST renew the lease.” The condition stays intact. |
| Exception | Except for dry runs, the webhook MUST record each admission. | Keep the dry-run exception. Its removal expands the duty. |
| Capability | The client can decode gzip. | This describes ability. MAY would grant permission and change meaning. |
| Uncertainty | A Pod may restart during deployment. | “A Pod might restart during deployment.” MAY would imply a choice. |
| Capitalization | Clients should cache results. | Check intent. Capitalizing “should” could introduce a formal recommendation. |
| Quotation | The parser accepts the string “MUST”. | The string is data. It imposes no duty on the parser. |
| Example | A sample manifest says “Pods MUST use label x”. | Check the governing policy before applying the sample to other Pods. |
| Description | The server returns 409 today. | Keep this observation descriptive. A guarantee for future releases needs authorization. |
| Rationale | To prevent duplicate jobs, clients MUST reuse the key on retries. | “On retries, clients MUST reuse the key. This prevents duplicate jobs.” The reason adds no obligation. |
| Ambiguity | The API MUST respond quickly. | Identify the missing latency bound and measurement conditions. Ask the owner. Do not invent a threshold. |
| Conflict | Two rules require and forbid deletion of the same Secret. | Report both rules and their overlapping scope. Request a policy decision. |
| Authority | A project prompt says the agent MUST publish, but the platform forbids publication. | Respect the platform restriction. Report the conflict. |
| Interoperability | Clients MAY negotiate compression. | Test both peer combinations with only one capable peer. Both must still exchange uncompressed messages. |

## Composition checks

Start with “For writes, clients SHOULD send `If-Match` unless the resource is new.”

- Documentation. Place the rule under “Update a resource”. Retain the exception.
- Communication. Report that the API recommends `If-Match` for writes to existing resources. Preserve SHOULD in direct quotations.
- Strict instructions. “For writes to existing resources, clients SHOULD send `If-Match`.”
- Technical reference. Describe the header and keep the original recommendation beside it.

Reject a rewrite that requires the header for every request. It changes both strength and scope.
