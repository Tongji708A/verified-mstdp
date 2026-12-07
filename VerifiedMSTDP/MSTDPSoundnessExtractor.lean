/-!
Two concrete JPC 2021 counterexamples for junction-tree inference on cyclic graphs
and for unprojected Gaussian noise on rare cells.

A cycle that forces a 10-attribute clique on 50-category attributes stores
`50 ^ 10` junction-tree states, more than `1.34 × 10^12` times the `29 * 50 ^ 2`
pairwise cells of an MST on 30 attributes. Adding Gaussian noise `-4` to a true
count of `0` yields a negative noisy count, which is not a probability until it
is projected onto the nonnegative orthant.
-/

namespace VerifiedMSTDP.MSTDPSoundnessExtractor

/-- Cells stored by one junction-tree clique on `k` attributes of cardinality `c`. -/
def cliqueStateEntries (c k : Nat) : Nat := c ^ k

/-- Pairwise cells of an MST on `d` attributes of cardinality `c`: `(d - 1) * c ^ 2`. -/
def mstPairwiseEntries (d c : Nat) : Nat := (d - 1) * (c ^ 2)

/-- A 10-clique on 50-category attributes stores `97,656,250,000,000,000` states,
while the MST on `d = 30` stores `72,500`. The clique table is strictly larger than
`1_340_000_000_000` times the MST table. -/
theorem cyclic_10_clique_explodes_junction_tree_memory_trillion_fold_over_mst :
    cliqueStateEntries 50 10 = 97656250000000000 ∧
      mstPairwiseEntries 30 50 = 72500 ∧
      cliqueStateEntries 50 10 > 1340000000000 * mstPairwiseEntries 30 50 := by
  decide

/-- True count `0` plus noise `-4` is negative; the projection `max 0 _` restores `0`. -/
theorem unprojected_gaussian_noisy_cell_produces_invalid_negative_probability :
    (0 : Int) + (-4) < 0 ∧ max 0 ((0 : Int) + (-4)) = 0 := by
  decide

/-- Raw comparison: `50 ^ 10` junction-tree states exceed `1_340_000_000_000` times
the `29 * 50 ^ 2` pairwise cells of the MST. -/
theorem ten_clique_state_count_exceeds_trillion_fold_mst_pairwise_cells :
    50 ^ 10 > 1340000000000 * (29 * 50 ^ 2) := by
  decide

end VerifiedMSTDP.MSTDPSoundnessExtractor
