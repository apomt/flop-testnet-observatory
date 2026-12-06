# FLOP Testnet Observatory

An independent community tool for public FLOP Testnet data. It has no affiliation with FLOP Labs.

Open `index.html` in a modern browser. No installation, local server, wallet or service account is required. Use 日本語 / English to change languages, and Demo to switch to a labelled synthetic snapshot. The diagram compares public evidence, and the rank table holds the snapshot fixed while varying the faucet budget. Click Demo again to restore the bundled observations.

`index.html` をブラウザで開きます。言語ボタンで日英を切り替え、デモでは架空の集計値に切り替えられます。資金フロー欄は確定確認済みとインデクサ上の候補を区別し、順位試算は観測時点の台帳に当てはめます。

Optional URL parameters are `?lang=en` and `?demo=1`. Desktop screenshots show the Japanese evidence view and the English demo. The demo deliberately uses a different block and synthetic balances.

[Independent research / 独立研究レポート](research/phase8/)

## Data and methodology / データと集計方法

- Voucher balances were reconciled against supply at finalized FLOP Testnet block **850,873**, **2026-12-05 14:08:13 UTC** (23:08:13 JST). The snapshot covers 202,500 accounts. Concentration divides summed top balances by the reconciled Voucher supply. Displayed amounts use 18 decimals before formatting. Daily observations compare total supply at the sampled boundaries.
- Funding counts distinguish **246 confirmed transfer edges** from **464 indexer hints**. Confirmed transfers were checked against finalized successful extrinsics and transfer events. Coverage is sampled, includes reads after the balance snapshot, and has missing indexer pages. Transfers alone cannot identify an operator, payment purpose, or full funding history.
- Budget ranks are illustrative. They use a 1 Test FLOP starter and 10 Test FLOP daily refills against the frozen ledger, assume every grant arrives and all of it qualifies as Voucher-earning spend, and omit fees, downtime, and future participant activity. The figures do not estimate Mainnet entitlement or payouts. The separately labeled English demo uses synthetic data.
- The dashboard bundles anonymized aggregates. It uses browser HTML, CSS and JavaScript, with no third-party runtime libraries or background network requests. The source links are [FLOPScan](https://testnet.flopscan.io/) and [Faucet limits](https://faucet.flop.network/limits).

残高の基準は確定ブロック **850,873**（**2026年12月5日23:08:13 JST**、202,500口座）です。上位保有率は上位残高の合計を照合済み供給量で割った値です。資金フローは確定照合済み246件とインデクサ候補464件を区別します。調査は標本に限られ、欠測と基準ブロック後の取得を含みます。口座の運営者や資金の目的は特定できません。

順位試算は、初回1 Test FLOPと毎日10 Test FLOPを全回受け取り、全額が適格支出になると仮定して固定台帳に当てはめた値です。手数料、停止時間、他参加者の変動は含まず、Mainnet配布資格や受取額は推定しません。このアプリはFLOP Labsと提携していない独立コミュニティツールです。

## Screenshots / 画面

- [日本語の集計画面](dashboard-ja.png)
- [English synthetic demo](dashboard-en-demo.png)

## License / ライセンス

MIT. See [LICENSE](LICENSE) and [license notice](LICENSE-NOTICE.md). The standalone application and its aggregate snapshot are in `index.html`. Verify distribution files with `SHA256SUMS.txt`.
