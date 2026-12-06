# Independent review of the starter-wallet cohort

This technical review rederived the Phase 7 cohort and its outcomes from archived event SCALE fields and signed extrinsic bytes. It uses a separate, Python-standard-library implementation without the production SQL projections or the private cohort table. It checks read-only archives, the pinned endpoint hashes, the parent links, block-time progression, event counts and ordinals before reporting aggregates. The reviewer selected stricter tests that could invalidate the original conclusions. This review has not undergone academic peer review.

## Results on the original frozen cohort

| End height | Horizon | Mature wallets | First settlements | Agent Voucher in the same successful dispatch and for the exact same gross amount | Administratively censored |
| --- | ---: | ---: | ---: | ---: | ---: |
| 460,272 | 1 hour | 55,059 | 25 | 25 | 4,579 |
| 464,960 | 1 hour | 59,638 | 30 | 30 | 0 |
| 464,960 | 6 hours | 41,268 | 3 | 3 | 18,370 |
| 470,400 | 1 hour | 59,638 | 30 | 30 | 0 |
| 470,400 | 6 hours | 53,757 | 59 | 59 | 5,881 |

- **Origin rule.** The strict 1 FLOP candidate count was 59,638. All included accounts were created before the transfer event in the same successful dispatch. No included wallet had earlier native transfer, independently observed account creation, mint, deposit or endowment in a different dispatch within the covered origin window. The exclusions included two other first-observed 1 FLOP recipients and 106 first-observed 10 FLOP recipients. These exclusions leave their prior lifecycle and faucet tier unclassified. A same-dispatch account-creation event is on-chain evidence for the classification, with earlier lifetimes outside coverage unresolved.
- **Faucet attribution.** For this run through height 464,960, 2,111 distinct dispatches had encoded signing-account bytes matching the indexed faucet sender and no examined dispatch contained a different signing account. The review independently decodes the current official signer's SS58 checksum, reads the account from each reviewed signed V4 extrinsic and recomputes its encoded-byte hash. This checks the account field against the archived transaction, without rerunning signature or block execution verification. FLOP's live limits give the current ordinary Agent grant of 1 FLOP, 10 FLOP refill and 0.5 FLOP minimum qualifying spend. The same data identify 448,897 as the first voucher-eligible block. A November 25 participant report records an earlier 10 FLOP Agent claim. The exact 10→1 FLOP policy transition is still unresolved, and the 106 transfers cannot identify it. [Live faucet limits](https://faucet.flop.network/limits) · [Earlier grant report](https://github.com/flop-labs/network/issues/1544)
- **Payment and vouchers.** The reviewer required a unique channel opening and unique successful terminal settlement, different agent and miner accounts, an exact Agent mint recipient and gross amount in the same dispatch and a corresponding ledger issuance. The original 30 wallets survived all these checks. None used a channel opened before its grant in the observed window. Only **20 of 30** had at least 0.5 FLOP of observed cumulative gross settlements within one hour. A Voucher mint alone cannot establish the 0.5 FLOP condition. Conversely, observing cumulative gross of at least 0.5 FLOP does not prove that the faucet counted it, approved a refill or assessed ownership independence between accounts.
- **Follow-up and funding.** The six-hour subset at 464,960 had two first settlements by hour one and three by hour six. All three reached 0.5 FLOP of observed cumulative gross by six hours, including one that needed more than its first payment. At 470,400, the larger six-hour subset had 22 first settlements by hour one and 59 by hour six. Of those 59, 20 reached 0.5 FLOP cumulative and 34 had an outside transfer before first settlement. The one-hour result stayed at 30 settlements, with seven prior outside transfers. No reported horizon had a grant exactly on the administrative deadline. These transfers show that some wallets could have drawn on additional funding, with no inference about the source, use or effect of those payments. The Phase 7 30-minute landmark examines a different population and interval, so its 0/30 and 8/55,012 results do not contradict these counts.
- **Interpretation.** The 0.0503% ratio describes the mature, fixed, identified-wallet cohort. The study does not observe failed off-chain claims, client demand, fee offers available to each wallet, prior history before 448,897, or payments after the relevant deadline. The 24-hour and later windows in the table's reporting cutoff had no mature wallets. The affordable-path comparison is conditioned on completed, fee-linked channels, and opening escrow sized for a completed contract need not be a miner's advertised minimum. A single historical runtime window and an unequal mix of grant times and fee payers cannot identify a causal effect of fees, or establish that all users can reproduce a selected successful path.

The raw implementation rechecks unique openings and terminals across the entire covered window. It agrees with the operational incremental results at both anchors. A future repeated terminal on an old channel would require reassessing the earlier provisional join. The exact-boundary, conflicting-terminal and wrong-amount cases are covered in separate tests.

## Replay

Run the review with the fixed Phase 7 intake snapshot and a read-only warehouse with the follow-up span. A base-only invocation rechecks the original 55,059-wallet one-hour subset. The output contains aggregate counts and no participant accounts. The known faucet signer and pin hashes in source code are public network identifiers.

```text
python phase8_review.py scoring-448897-810355.sqlite review-countercheck.json --followup indexed-through-followup.sqlite
```

To reproduce the later Phase 8 maturity point, add `--through-phase8` and give a source committed through height 470,400. The reviewer keeps both follow-up points in the output and validates their pinned endpoint hashes.

## 日本語の要点

- 公式Faucetの公開署名口座を、アーカイブされた署名付き取引の送信者バイト列から独立に照合した。付与取引・口座作成の順序と先行入金を確認し、1 FLOP候補59,638口座を再現した。公式のVoucher対象は高さ448,897からで、付与制度自体が10から1 FLOPへ変わった正確な時点は未確認。 [公式Faucet枠](https://faucet.flop.network/limits)
- 1時間追跡を全口座で完了し、30口座の初回決済が同一ディスパッチのAgent Voucherと受取先・金額まで一致した。1時間で決済の合計が0.5 FLOP以上に達したのは20口座で、外部からの入金が初回決済前に観測されたのは7口座だった。Faucet側の適格判定や資金の使途は別に確認が必要。
- 高さ464,960で6時間が満了したのは41,268口座。同じ集団で1時間以内の初回決済が2件、6時間以内が3件だった。18,370口座は未満了。全59,638口座の1時間率とこの部分集団の6時間率を、そのまま同一集団の推移として比較できない。
- 高さ470,400では6時間満了が53,757口座、初回決済59件、同一ディスパッチで照合したVoucher59件、未満了5,881口座。同じ部分集団の1時間以内は22件。59件中、決済総額が0.5 FLOPに達した口座は20、初回決済前の外部入金が見えた口座は34。24時間以上の追跡は未満了。
