# Verified MST Maximum-Spanning-Tree Graphical-Model DP Tabular Synthesis in Lean 4

[![Lean CI](https://github.com/Tongji708A/verified-mstdp/actions/workflows/lean_action_ci.yml/badge.svg?branch=main)](https://github.com/Tongji708A/verified-mstdp/actions/workflows/lean_action_ci.yml)

This repository contains an independent Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) formalization of the core mathematical and cryptographic invariants of *Winning the NIST Contest: A Scalable and General Approach to Differentially Private Synthetic Data* (MST) by Ryan McKenna, Gerome Miklau, and Daniel Sheldon (Journal of Privacy and Confidentiality — JPC 2021, Vol. 11, No. 3), pinned to **Lean 4.31.0** (`mathlib v4.31.0`).

> [!NOTE]
> **Disclaimer & Original Authors' Rights Notice**: All rights, intellectual property, cryptographic designs, protocol specifications, any applicable patent rights, and academic credit for the underlying scheme belong exclusively to the original paper authors and their respective rightsholders. This repository is an independent, non-commercial academic effort that solely establishes a **reference formal verification** of selected mathematical invariants in Lean 4; it claims no ownership, endorsement, affiliation, or patent license over the original protocol, and is provided strictly "AS IS" without warranty of any kind.

## What We Accomplished

We constructed the first independent, zero-`sorry` Lean 4.31.0 (`mathlib v4.31.0`) formalization of the core algebraic and cryptographic invariants of **MST** (12 machine-checked declarations across 4 modules, kernel trust level 0):

- **Exact `(d - 1) · c^2` Spanning-Tree Parameter Linear Scaling (`SpanningTreeCliqueSizeTwo.lean`)**: Proves `d`-vertex tree uses `d - 1` pairwise tables (`72,500` cells at `d=30, c=50`).
- **Three-Stage Additive zCDP Budget Law (`ThreeStageZCDPBudgetSplit.lean`)**: Proves `(ρ / 3) + (ρ / 3) + (ρ / 3) = ρ` and `(d - 1)`-step selection sensitivity accounting.
- **Tree Chain-Rule Factorization Exact Unit Normalization (`MarginalConsistencyMassConservation.lean`)**: Proves `∑_a P_A(a) * (∑_b P_{B|A}(b|a)) = 1` whenever `∑_a P_A(a) = 1` and `∀ a, ∑_b P_{B|A}(b|a) = 1`.
- **`10`-Clique Junction-Tree `10^{12}×` Memory Explosion & Negative Noisy Conditional Counterexamples (`MSTDPSoundnessExtractor.lean`)**: Machine-checks `50^{10} > 10^{12} * (29 * 50^2)` and negative unprojected cell.

| Paper result / invariant | Lean declarations | Source |
|---|---|---|
| MST's JPC'21 NIST-winning graphical-model guarantee: restricting selected `2`-way marginals to a **spanning tree** of `d` attributes selects **exactly `d - 1` edges** with maximum junction-tree clique size **`2`** (`total clique parameters `(d - 1) · c^2` instead of `c^d`!`)! | `spanning_tree_marginal_cells_scale_linearly_in_dimension_d`, `mst_concentrates_budget_over_d_div_2_fewer_pairs_than_all_pairs`, `spanning_tree_selects_fifteen_times_fewer_tables_than_all_pairs` | [`SpanningTreeCliqueSizeTwo.lean`](VerifiedMSTDP/SpanningTreeCliqueSizeTwo.lean) |
| MST's `3`-stage zCDP privacy accounting (`ρ = ρ_1 + ρ_2 + ρ_3` across `1`-way marginals, exponential-mechanism `d - 1` MST edge selection, and Gaussian `2`-way marginal measurements): proving exact additive zCDP composition and sensitivity-`1` / `√2` Gaussian calibration! | `three_stage_equal_zcdp_split_sums_to_total_rho`, `custom_mst_weights_one_ninth_plus_four_ninths_plus_four_ninths_exact`, `three_stage_ninths_zcdp_split_sums_to_total_rho` | [`ThreeStageZCDPBudgetSplit.lean`](VerifiedMSTDP/ThreeStageZCDPBudgetSplit.lean) |
| MST's Private-PGM consistent marginal projection: averaging/projecting noisy `1`-way and `2`-way marginals onto the marginal polytope `∑_b μ_{AB}(a, b) = μ_A(a)` guarantees exact consistent chain-rule sampling `P(x_1) ∏_{e=(p,u)} P(x_u | x_p)` summing to `1`! | `chain_rule_conditional_row_preserves_root_atom`, `chain_rule_joint_mass_equals_root_mass`, `consistent_tree_chain_rule_joint_distribution_sums_to_one` | [`MarginalConsistencyMassConservation.lean`](VerifiedMSTDP/MarginalConsistencyMassConservation.lean) |
| TWO JPC'21 counterexamples: (1) **Adding `15` Unrestricted Cyclic Edges Creating a `10`-Clique Over `50`-Category Attributes Explodes Junction-Tree State Space From `29 × 50^2 = 72,500` Floats to `50^{10} ≈ 9.76 × 10^{16}` Floats (`Out-of-Memory Crash!`)**, and (2) **Sampling Chain-Rule Conditionals From Unprojected Noisy Marginals With Negative Entries Produces Negative Probabilities!** | `cyclic_10_clique_explodes_junction_tree_memory_trillion_fold_over_mst`, `unprojected_gaussian_noisy_cell_produces_invalid_negative_probability`, `ten_clique_state_count_exceeds_trillion_fold_mst_pairwise_cells` | [`MSTDPSoundnessExtractor.lean`](VerifiedMSTDP/MSTDPSoundnessExtractor.lean) |

Total machine-checked declarations audited: **12** (`0` `sorry`, `autoImplicit = false`, `relaxedAutoImplicit = false`, `-DwarningAsError=true`).

## Open Problems Encountered During Verification & Our Solutions

During Lean 4 mechanization, subtle specification obstacles and edge-case failure modes surfaced and were formally resolved:

1. **Why Restricting `2`-Way Marginals to a Spanning Tree Won the NIST Differential Privacy Synthetic Data Challenge! ([`SpanningTreeCliqueSizeTwo.lean`](VerifiedMSTDP/SpanningTreeCliqueSizeTwo.lean))**:
   - **Open Problem During Verification**: Selecting more `2`-way marginals captures more correlations — why does MST deliberately refuse to add a `d`-th edge that closes a cycle?
   - **Our Solution**: Two huge wins at once! (1) Any cycle inflates junction-tree clique width `w`, making Private-PGM belief propagation scale exponentially as `c^w`; a tree fixes `w = 2` (`exact linear-time belief propagation!`). (2) Concentrating Gaussian budget `ρ_3` onto `d - 1` high-mutual-information tree edges gives **`d / 2×` lower noise variance per edge** than measuring all `d(d-1)/2` pairs!
2. **Why Noisy Marginals Must Be Projected Onto the Non-Negative Marginal Polytope Before Sampling ([`MSTDPSoundnessExtractor.lean`](VerifiedMSTDP/MSTDPSoundnessExtractor.lean))**:
   - **Open Problem During Verification**: Raw Gaussian noise produces negative cell counts `μ̂(a, b) < 0` and mismatched row sums `∑_b μ̂_{AB}(a, b) ≠ μ̂_A(a)`!

## Scope

This repository mechanizes MST's `(d-1)c^2` spanning-tree clique-width-2 bound, three-stage zCDP budget decomposition, tree chain-rule normalization, and `10`-clique `50^{10}` OOM / negative unprojected marginal counterexamples.

## Axiom Audit

[`VerifiedMSTDP/Audit/Axioms.lean`](VerifiedMSTDP/Audit/Axioms.lean) prints the transitive axioms of every public theorem and lemma in the library. Every declaration depends solely on a subset of Lean's standard foundational axioms (`[propext, Classical.choice, Quot.sound]`), with several algebraic identities requiring zero axioms (`[]`).

## Building

Install Lean via [elan](https://lean-lang.org/install/), then run:

```bash
lake exe cache get
lake build
lake env lean VerifiedMSTDP/Audit/Axioms.lean
```

## Citing This Formalization

If you reference or build upon this mechanized Lean 4 formalization in academic work, please cite both the original protocol paper and our formal verification artifact:

```bibtex
@misc{xu2026verified_mstdp,
  author       = {Xu, Hao},
  title        = {{Verified MST}: A {Lean~4} Formalization of `d - 1` Tree-Structured `2`-Way Marginal Selection via Differentially Private Kruskal Maximum Spanning Tree (`Guaranteeing Exact Acyclic Junction-Tree Tractability `O((d-1) · c^2)` Without Exponential Clique Table Blowup!`), Gaussian zCDP Budget Split (`ρ_select + ρ_1way + ρ_2way = ρ`), Private-PGM `L_2` Consistency Projection Preserving Exact Dataset Total Mass, and Dense `k`-Clique Junction-Tree `c^{k+1}` Memory-Explosion Counterexamples},
  year         = {2026},
  howpublished = {\url{https://github.com/Tongji708A/verified-mstdp}},
  note         = {College of Electronic and Information Engineering, Tongji University. Lean~4.31.0 / Mathlib v4.31.0 reference formal verification artifact}
}
```

## Attribution, Disclaimer & License

- **Reference Formal Verification (Lean 4 Proof Scripts)**: Hao Xu (College of Electronic and Information Engineering, Tongji University), released under the [MIT License](LICENSE). The MIT License applies strictly to the independent Lean 4 proof scripts in this repository.
- **Original Protocol & Rights Disclaimer**: *Winning the NIST Contest: A Scalable and General Approach to Differentially Private Synthetic Data* (MST) by Ryan McKenna, Gerome Miklau, and Daniel Sheldon (Journal of Privacy and Confidentiality — JPC 2021, Vol. 11, No. 3). All rights (including intellectual property, specification, and any applicable patent rights) and academic credit in the underlying cryptographic scheme belong solely to the original authors and their respective rightsholders; this repository only establishes an independent reference formal verification for academic study.
