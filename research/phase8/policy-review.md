# Low-budget inference pilot · operator review

## Decision criteria

The independent historical replay uses exact 18-decimal ledger amounts in Runtime 1014042. The seven-day scenarios use the Phase 6 Runtime 1014047 signed-offer and fee input grid, fixed seed `20261206`, 72 cases per row, 10 policies and four assumption sets. `observed-session-costs.json` and `high-fee-scenarios.json` keep those evidence streams separate. The modeled budget includes starter grants, qualifying refills and fee subsidies. Observed results do not include pilot expenditure.

| Testnet policy | Mid-case first and repeat settlements out of 72 | Incremental outlay in that scenario | Deployment consideration |
| --- | ---: | ---: | --- |
| 1 FLOP baseline | 0 and 0 | 0 FLOP | Both terminal paths must remain affordable. |
| Starter 2 FLOP | 0 and 0 | 72 FLOP | Adds 1,000 FLOP per 1,000 grants before refills. |
| Starter 5 FLOP | 1 and 1 | 308 FLOP | Adds 4,000 FLOP per 1,000 grants before refills. |
| Starter 10 FLOP | 10 and 6 | 838 FLOP | Adds 9,000 FLOP per 1,000 grants before refills. |
| Up to 3 FLOP opening subsidy | 0 and 0 | 0 FLOP used | The retained escrow and second fee gate prevented the assumed draw. Requires funded, authenticated demand and a cap on retries. |
| Escrow limit of 0.5 FLOP | 0 and 0 | 0 FLOP | Requires a service price and settlement guarantee compatible with the lower lock. |
| Refill threshold of 0.25 FLOP | 0 and 0 | 0 FLOP | Only helps after an initial settlement, and would change the current qualifying-spend rule. |
| Multiplier cap of 10× | 13 and 3 | 240 FLOP | Adds a congestion-admission trade-off. Never infer the cost of changing network-wide fee behavior from this scenario. |
| Twice the miner slot capacity | 0 and 0 | 0 FLOP | Requires real, independently available offers. Extra slots cannot unblock upfront capital. |
| 10× and 0.5 FLOP escrow | 56 and 34 | 1,280 FLOP | Includes simulated refills. Under a 1 FLOP task price and stressed assumptions, there were no settlements. |
| Miner pays both recorded fees | Historical replay 1,082/2,736 affordable at 1 FLOP | Incidence changes by the assigned fee amount | On observed fee-paying paths, measure actual miner marginal costs and require explicit opt-in. |
| Reduce timeout loss | Historical 1,183 paired recoveries | An upper-bound refund subsidy costs at most the cap times funded recoveries | Bound recovery cost in advance and record irrecoverable fees separately from refund principal. |

## Proposed bounded pilot

- Offer price and required escrow of 0.5 FLOP, conditioned on actual signed miner offers and the current qualifying-spend rule. With 1 FLOP in the wallet and 0.01 held in reserve, the **combined** user-paid opening fee plus the larger of settlement and timeout recovery must fit 0.49 FLOP. The effective bound must also satisfy any chain minimum balance and fee changes between the two legs. Stop if either cannot be priced. No credit is given for a promised refund while the escrow is locked.
- Budget each identity for one funded attempt in the pilot. For example, a 0.10 FLOP opening subsidy and a 0.10 FLOP terminal-fee ceiling on reimbursements would limit program exposure to 200 FLOP per 1,000 eligible attempts, before optional refills and excluding existing starter grants. An overshoot rejects execution or requires a preauthorized official payer. The numbers illustrate fiscal bounds and need operator approval.
- A funded attempt implies one open and at most one terminal transaction. A qualifying refill is separate. Record the fee payer, quoted/realized fee, actual escrow, refund principal, observed delay and terminal result. Evaluate completion and wallet loss with mature cohorts. Publish aggregate budgets, capacity and error rates. Include volume caps, checked authorization, one-time settlement/recovery accounting and an idempotent subsidy counter. Fund only genuine work within the official eligibility rules.
- Require at least one signed low-budget offer for a useful model and verified prices for both terminal paths before launch. Pause if the reserve is insufficient or the terminal budget cannot be guaranteed. Workforce, subsidy and block-capacity costs beyond the scoped pilot are unmeasured.

The immediate proposal is an opt-in fixed-budget path with fee and escrow observability. The history does not identify how many people would return under any simulated policy. [Study methods and limitations](paper-en.md)
