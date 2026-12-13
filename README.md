# Hanbali taḥrīr al-madhhab research

**Question:** Under what reviewed, edition-pinned school-precedence policy can a reported school position be identified, disputed or withheld?

Part of [Hanbali formalization](https://github.com/larsbx/hanbali-formalization), reusing the existing [Islamic Deontic Algebra programme](https://github.com/larsbx/usul-al-fiqh-deontic-circuits/tree/6df5be0b5d12bd36a0696a9052fc90b9b08e28e9/formal/lean).

## Implemented seed

`HanbaliTahrir.lean` wraps `Usul.Reconcile.prevail`, IDA's existing **descriptive attribution** convention. Only a certified list of attested, structurally valid source references with one attribution per (position, holder) enters that function. Duplicate copies or scans cannot add votes; multiple attributions from the same holder require prior adjudication. Equal profiles remain unresolved.

The result is what the reviewed labels favor, **not** a final muʿtamad classification, a proof-based tarjīḥ result, or a fatwa. In particular `Usul.Tarjih` and `Usul.Taarud` remain separate engines with different meanings.

The Lean file contains exact gate theorems and synthetic fixtures (including malformed, duplicate, contested and equal-ranked rows). The positive examples involving upstream sorting are executable `#guard` checks rather than kernel-reduced propositions. `scripts/controls.py` independently computes small descriptive attribution profiles and tests omission, duplication and order reversal.

## Source and research plan

Primary source targets (not yet ingested or certified here):

- Al-Mardāwī, *al-Inṣāf* (upstream work ID `mardawi.insaf`, edition ID `openiti-insaf-shamela21609`).
- Al-Ḥajjāwī, *al-Iqnāʿ* (upstream work ID `hajjawi.iqna`, edition ID `openiti-hajjawi-iqna-shamela7360`).
- Ibn al-Najjār al-Futūḥī, *Muntahā al-Irādāt* (upstream work ID `ibn_najjar.muntaha`, edition ID `openiti-ibnnajjar-muntaha-sham19y13664`).
- Al-Buhūtī's corresponding commentarial works, with exact editions and disagreement passages to be established.

No blanket precedence rule is assumed from the order of those works. Encode a precisely stated rule only after a reviewed source passage supports it, including its application scope and exceptions.

### First proof obligations

- **TAH-01 — Attribution identity:** record narrator/holder, riwāya or wajh, issue identity, edition, source passage and alternative readings; reject copied-source duplication.
- **TAH-02 — Policy:** extract edition-pinned rules for between-author and within-author attribution, with scopes and explicit exceptions; state when a policy is inapplicable rather than supplying a default winner.
- **TAH-03 — Finite comparison:** prove that unique maxima under an explicit strict partial order are independent of enumeration order; preserve incomparability, cycles, and insufficient coverage.
- **TAH-04 — Correspondence:** independently adjudicated cases and disagreement controls from the late-classical texts, with source-pinned candidate selection traces and a distinct proof-based tarjīḥ projection.

Sources and passage identities belong in [hanbali-textual-corpus](https://github.com/larsbx/hanbali-textual-corpus).

## Build

```sh
lake build
python3 scripts/controls.py
```

The toolchain is Lean 4.34.1; dependency revisions are immutable. No complete late-school precedence algorithm is claimed.
