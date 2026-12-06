# Economic barriers to early inference on FLOP Testnet

## Phase 8 review and additional results

This revision is an independent technical report. No formal academic peer review has been completed. The original manuscript below preserves its fixed analysis cutoffs. The following results were added or clarified after that analysis.

- **Extended fixed cohort.** The same 59,638 candidate wallets were followed through height 470,400. At one hour, 30 recorded a first settlement (0.0503%). All 30 matched both same-dispatch Agent Voucher records and 20 reached 0.5 FLOP of observed payments within the hour. Seven had an external transfer between grant and first settlement. At six hours, 59 of 53,757 wallets settled (0.1098%). Within that same 53,757-wallet subset, 22 settled by one hour. None had completed a 24-hour observation at this cutoff. This is administrative censoring. External transfers do not establish the source of the funds spent or identify a funding effect.
- **Single-session 0.5 FLOP target.** Of 2,736 conservative linked settlements with both observed fee records and a matching Agent mint, 2,017 paid at least 0.5 FLOP. At a 1 FLOP starting balance with a 0.01 FLOP reserve, 363 of 2,017 fit with the recorded opening escrow, agent-paid fees, and settlement principal as a floor. Sponsoring both observed fees leaves the count at 363. In 1,654 cases the principal alone exceeded 0.99 FLOP. This is a retrospective capital lower bound. Unobserved intermediate expenses and liquidity constraints remain possible, and the result is not a prediction of future affordability or a check that a wallet was eligible for a refill. In five of the original 2,736 paths, the settlement principal exceeded observed opening escrow, so the Phase 8 check takes their maximum before fees.
- **Eligibility and first grants.** The official `/limits` snapshot identifies the faucet signer and first Voucher-eligible height 448,897. Its current ordinary Agent lane is distinct from the Chat and anonymous pools. It does not establish the historical 10-to-1 grant transition. An early participant report described a 10 FLOP Agent claim. The observed same-dispatch creation and transfer history support a strong first-observed starter candidate, with possible prior activity outside scope.

See the [independent review](methods.md), [extended cohort evidence](data/followup.json), and [qualifying-capital replay](data/qualifying-capital-replay.json). [Official faucet limits](https://faucet.flop.network/limits) · [Early participant report](https://github.com/flop-labs/network/issues/1544)


## Abstract

We reconstructed early activity from a pinned FLOP Testnet archive to measure how wallets progressed from a starter transfer to a settled inference and an Agent Voucher. The frozen study contains 59,638 high-evidence 1 FLOP starter candidates. An incremental follow-up found a first settlement within one hour for 30 of those wallets (0.0503%). A separate replay found that a 1 FLOP budget could cover 1,082 of 2,736 already completed payments when replayed at their observed escrow and fee incidence. The two observations measure different populations. They motivate testing a funded low-budget path that covers both settlement and timeout recovery.

## Introduction

The current official faucet publishes a 1 FLOP starter grant, 10 FLOP refill, 0.5 FLOP minimum qualifying spend and 10 FLOP rolling cap. Earlier records include a first-time 10 FLOP transfer report, and the timeline FAQ describes a 10 FLOP rolling allowance. We did not establish the transition block between grant regimes. Public issue reports describe prolonged faucet congestion and spikes in the fee multiplier. The transaction fee, locked principal, actual settlement and eligibility are distinct parts of the budget. [Official faucet limits](https://faucet.flop.network/limits) · [Official links](https://docs.flop.network/docs/official-links) · [Testnet timeline](https://docs.flop.network/docs/testnet-and-timeline) · [Early participant report](https://github.com/flop-labs/network/issues/1544) · [Fee discussion](https://github.com/flop-labs/network/issues/2845)

## Research Questions

1. How many evidence-qualified starter candidates reached a first settlement, a Voucher mint or a later faucet transfer within a fixed observation horizon?
2. Which observed settlement and timeout paths could a starter wallet fund, and how would changes to fees, escrow or the starter grant change affordability?
3. Do event-derived Voucher flows agree with state-proof-verified opening and closing supply?

## Data Sources

The restored official snapshot is pinned at height 810,355. The frozen scoring stratum is heights **448,897–460,272** inclusive, dated **2026-11-30 06:51:14–11:29:23 UTC**, all under execution Runtime **1014042**. It contains 11,376 blocks (3.147% of 361,459 heights in the fixed scoring stratum), 70,176 extrinsics and 624,687 events. A separate prefix covers 0–12,575, Runtime 1014035. The cohort suffix extends observation to height **464,960** (13:47:58 UTC on November 30). The fee simulations use Phase 6’s signed-offer and fee evidence from Runtime **1014047**. The current official manifest observed on December 6 pins 892,986. [Archive manifest](https://snapshots.flop.network/testnet/archive/latest.json)

## Methodology

We required a successful transfer signed by the known faucet account, a 1 FLOP amount, recipient account creation in the same dispatch and no earlier observed incoming transfer. This establishes a strong first-observed candidate. The pre-scoring archive gap prevents an unconditional lifetime or off-chain first-grant assertion. Two other first-observed 1 FLOP transfers failed this strict rule. A further 106 first-observed 10 FLOP transfers remained ambiguous and were kept outside the cohort.

We associated events with dispatches by height and extrinsic ordinal and linked channel opens to unique subsequent terminal events by channel. Failed signed opens required a fee payer in the same dispatch. We separately tracked known-signer transfers, outside funding, outgoing transfers, fee debits, first and repeat settlements, timeout refunds, Voucher issuance and the latest recorded lifecycle event. Balances and debits must be distinguished. Partial transfer and fee evidence does not produce a complete per-wallet cash ledger.

For fixed-horizon denominators we required the observation end to be at least the grant time plus the horizon and the intervening history to be continuous. The original administrative cutoff and the incremental extension use the same entrants. An independently implemented SQL-first cohort count and Python channel join reproduced the original numerator and denominator. To check batch concentration we dropped each grant dispatch in turn. An exploratory product-limit estimate handles cutoff times, but shared grant batches and changing entrant mix limit its inferential interpretation. A 30-minute landmark classified funding using only transfers already observed by minute 30.

## Results

| Observation | Fully observed candidates | First settlement | First Agent Voucher | Administratively censored |
| --- | ---: | ---: | ---: | ---: |
| Frozen cutoff, one hour | 55,059 | 25 | 25 | 4,579 |
| Extended cutoff, one hour | 59,638 | 30 | 30 | 0 |
| Extended cutoff, six hours | 41,268 | 3 | 3 | 18,370 |
| Extended cutoff, 24 hours and later | 0 | — | — | 59,638 |

The six-hour row represents the earliest entrants. In that same subset, two settled by one hour and three by six hours. Under the original cutoff we observed 41 first settlements over unequal follow-up, with a 33m 14s median **among those 41**. The 55,059 one-hour observations came from 1,219 grant dispatches, of which 24 contained at least one of the 25 one-hour positives. Removing one grant dispatch at a time gave 0.0418–0.0456%, a sensitivity range. The frozen product-limit one-hour estimate was 0.0518%. Its nominal 0.0362–0.0741% Greenwood interval assumes independent wallets and is not used for population inference. The funding landmark found 0/30 and 8/55,012 first settlements between minutes 30 and 60, with and without previously observed external funding respectively. These sparse counts cannot identify a funding effect.

Opening supply at 448,896 was zero for all three tracked assets. At 460,272, independently summed mint, transfer and burn flows matched proved closing stocks of **9,957.831571785264396970 Agent**, **8,464.156836017474737620 MinerInferenceFee**, and **0 MinerBlockReward**. Four sampled account balances also reconciled at both boundaries. We paired 2,736 Agent mints with eligible settlement principal totaling 9,957.081571785264396970 FLOP. Six further issuance events totaling 0.75 remained outside the conservative paired-fee subset. No tracked transfer or burn occurred in this window. Amounts use 18 decimals; the replay stores integers from SCALE and SQLite.

Across the two frozen ranges, headers, extrinsics and rebuilt event vectors matched the archived encodings and saved ingestion digests. A trie proof authenticates the six Genesis keys against the pinned Genesis header. Using those keys we verified 790 epoch-0 finality certificates, with 109 unavailable or ambiguous per-height records. A 5-of-6 quorum authenticated height 899 and its linked ancestors. State proofs at 899–901 showed the same six ordered keys and the presence of pending seed and queued keys. Heights 900 and 901 had no retained FRNK certificates, and the runtime committee selection was not replayed. The scoring stratum uses separate archive-sourced state roots pending a validated committee-transition chain.

![Frozen cohort and capital replay](phase7-cohort-and-capital.png)

## Economic Simulation

The measured replay linked both opening and terminal fee records for 2,736 settled paths and 1,183 timeout paths, from 4,236 observed terminal events. At observed costs, 1,082, 1,263, 1,808 and 2,732 settled paths fit starter budgets of 1, 2, 5 and 10 FLOP respectively. Median observed settlement escrow was 2.5 FLOP. In this selected Runtime 1014042 sample, moving both fees off the agent or subsidizing the first 0.1 FLOP of opening fees did not increase the count fitting 1 FLOP. The replay freezes the original contract price and recorded path. One should expect selection effects when only settled paths have a known payment.

Among matched timeouts, users paid 21.373299791926341418 FLOP in network fees. Median user-paid opening and recovery fees totaled 0.015537440695 FLOP and the maximum was 0.866547948064785566 FLOP. Refund principal, possible top-ups and fees are distinct. Settled reference paths recorded 95.619102165718537905 FLOP across miner-paid opening and terminal fees, versus 6.808635744106441514 paid by agents, illustrating the importance of explicitly modeling fee incidence.

We separately reran 72 signed-offer/fee conditions under 10 policies and four sensitivity settings with a fixed seed and exact cash ledger. In the Runtime 1014047 middle scenario, 0 of 72 modeled wallets settled at baseline, 13 settled with a multiplier capped at 10×, and 56 settled under the combined fee and escrow policy, including 34 with a second modeled settlement. Incremental seven-day program outlay was 240 and 1,280 test FLOP respectively in the last two cases, including modeled refill payments. At 1 FLOP assumed price under stress, the combined policy led to zero settlements. Model success, return and recovery assumptions remain separate from historical measurements.

## Proposed Improvements

Pilot a low-budget offer with a signed price and escrow of 0.5 FLOP and a reserved 0.01 FLOP wallet margin. For a wallet with 1 FLOP, require a bounded wallet-paid opening-plus-maximum-terminal fee of at most 0.49 FLOP. Use the larger of coordinated settlement and timeout recovery, and preflight the escrow lock, minimum balance and payer separately. Treat an unpriced terminal leg as a failed preflight. An opt-in miner offer preserves control over fee incidence. Any sponsorship should have a per-eligible-identity ceiling, an aggregate budget and an idempotent ledger enforced by the protocol. Measure ordinary and timeout costs independently, with one opening and one terminal write per funded attempt and a separate optional refill. Report completion, timeout loss, budget, available offers and capacity before widening the program. [Policy comparison and pilot budget](policy-review.md)

## Limitations

The archive prefix has a gap before the scored window, keeping previous life and legacy 10 FLOP grants unclassified. On-chain data cannot report failed HTTP claims, successful off-chain inference without settlement, unique people or user intentions. This window contains a single scoring runtime and a small event count by funding stratum. Differences between offers, participation cohorts, fee conditions and runtime regimes cannot identify a causal effect. No 24-hour or later horizon matured. Event digest and state-trie proof agreement do not replay execution or prove each extrinsics trie root. Availability from newer official snapshots and committee transitions remains separate from Genesis authentication.

## Reproducibility

The study directory includes snapshot SHA-256 receipts, an aggregate-only artifact manifest, tables, population rules and replay commands. `queries.sql` uses original ordinal keys. The two SQLite snapshots remain external to the review bundle. Raw wallet rows and private boundary witness files are excluded. A second reader can reconstruct the scoped archive from the pinned official snapshot and compare the aggregate files. The scoring SQLite SHA-256 is `ecb7fa6c8ce780bcd8fc057d5eaef8c21367cda059068a3628e006f861836213`. [Replay instructions](README.md) · [Data dictionary](data-dictionary.md)

## Conclusion

The early indexed cohort shows very few observed settlements and reveals which budget constraints persisted even when fee incidence changed. A low-budget offer and a bound on both terminal paths warrant a measured pilot. Longer follow-up, comparable fee regimes and verified committee transitions are required to extend the findings.

## References

- FLOP Labs. Testnet access, rules and current endpoints. [Official links](https://docs.flop.network/docs/official-links) · [Faucet limits](https://faucet.flop.network/limits)
- FLOP Labs. Testnet archive manifest and public protocol design. [Archive manifest](https://snapshots.flop.network/testnet/archive/latest.json) · [Yellowpaper](https://flop.finance/intro/yellowpaper/)
- FLOP Network participants and maintainers. Public issue threads. [Faucet #2203](https://github.com/flop-labs/network/issues/2203) · [Fees #2845](https://github.com/flop-labs/network/issues/2845) · [SDK #2927](https://github.com/flop-labs/network/issues/2927)
