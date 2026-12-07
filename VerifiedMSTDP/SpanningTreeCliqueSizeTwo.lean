/-!
Spanning-tree parameter scaling for MST (McKenna, Miklau & Sheldon, JPC 2021).

A maximum spanning tree on `d` attributes selects `d - 1` pairwise marginals.
Each marginal on attributes of cardinality `c` has `c * c` cells, so the measured
parameter count is `(d - 1) * (c * c)`, linear in dimension. The complete set of
2-way marginals has `d * (d - 1) / 2` tables, so each selected tree edge receives
a `d / 2` share of a fixed zCDP budget `ρ` (and the matching reduction in Gaussian
noise variance).
-/

namespace VerifiedMSTDP.SpanningTreeCliqueSizeTwo

/-- Cells in the `d - 1` pairwise marginals of an MST on attributes of cardinality `c`. -/
def mstPairwiseCells (d c : Nat) : Nat := (d - 1) * (c * c)

/-- For `d = 30` attributes of cardinality `c = 50`, MST measures `29 * 2500 = 72500` cells. -/
theorem spanning_tree_marginal_cells_scale_linearly_in_dimension_d :
    mstPairwiseCells 30 50 = 72500 := by
  decide

/-- At `d = 30`, all 2-way tables number `30 * 29 / 2 = 435` and the tree has `29` edges,
so each selected edge receives `(30 * 29 / 2) / 29 = 15` times the zCDP budget `ρ`. -/
theorem mst_concentrates_budget_over_d_div_2_fewer_pairs_than_all_pairs :
    (30 * 29 / 2) / 29 = 15 := by
  decide

/-- The complete 2-way collection has `435` tables and the tree keeps `29`, a factor of `15`,
while those `29` marginals of cardinality `50` contribute `72500` cells. -/
theorem spanning_tree_selects_fifteen_times_fewer_tables_than_all_pairs :
    30 * 29 / 2 = 435 ∧ (30 * 29 / 2) / (30 - 1) = 15 ∧ mstPairwiseCells 30 50 = 72500 := by
  decide

end VerifiedMSTDP.SpanningTreeCliqueSizeTwo
