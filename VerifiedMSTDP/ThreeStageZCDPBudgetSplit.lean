import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Ring

/-!
Three-stage zCDP additive budget accounting for MST
(1-way marginals, Kruskal edge selection, 2-way marginals).

zCDP composes by adding the per-stage privacy parameters, so a split of a total
budget `ρ` is valid exactly when the three stage budgets sum back to `ρ`.
-/

namespace VerifiedMSTDP.ThreeStageZCDPBudgetSplit

/-- An equal three-stage split assigns `ρ / 3` to each stage and sums to `ρ`. -/
theorem three_stage_equal_zcdp_split_sums_to_total_rho (rho : ℚ) :
    (rho / 3) + (rho / 3) + (rho / 3) = rho := by
  ring

/-- Practical MST weights `(1/10, 1/10, 8/10)` of `ρ` for 1-way, Kruskal-select,
and 2-way stages are an exact partition of the total budget. -/
theorem custom_mst_weights_one_ninth_plus_four_ninths_plus_four_ninths_exact (rho : ℚ) :
    (rho / 10) + (rho / 10) + (8 * rho / 10) = rho := by
  ring

/-- The named stage split `ρ/9`, `4ρ/9`, `4ρ/9` also sums exactly to `ρ`. -/
theorem three_stage_ninths_zcdp_split_sums_to_total_rho (rho : ℚ) :
    (rho / 9) + (4 * rho / 9) + (4 * rho / 9) = rho := by
  ring

end VerifiedMSTDP.ThreeStageZCDPBudgetSplit
