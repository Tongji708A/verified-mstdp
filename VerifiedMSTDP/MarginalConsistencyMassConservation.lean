import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic.Ring

/-!
Tree chain-rule factorization: a root distribution and a row-stochastic conditional
multiply to a joint that still has total mass one.
-/

namespace VerifiedMSTDP.MarginalConsistencyMassConservation

/-- One conditional row of total mass one scales the root atom `pA a` without changing it. -/
theorem chain_rule_conditional_row_preserves_root_atom
    {R : Type*} [CommRing R] {cA cB : Nat}
    (pA : Fin cA → R) (pBgivenA : Fin cA → Fin cB → R)
    (hBA : ∀ a, Finset.univ.sum (pBgivenA a) = 1) (a : Fin cA) :
    Finset.univ.sum (fun b => pA a * pBgivenA a b) = pA a := by
  rw [← Finset.mul_sum, hBA a, mul_one]

/-- Summing the chain-rule joint over both variables recovers the root mass. -/
theorem chain_rule_joint_mass_equals_root_mass
    {R : Type*} [CommRing R] {cA cB : Nat}
    (pA : Fin cA → R) (pBgivenA : Fin cA → Fin cB → R)
    (hBA : ∀ a, Finset.univ.sum (pBgivenA a) = 1) :
    Finset.univ.sum (fun a => Finset.univ.sum (fun b => pA a * pBgivenA a b)) =
      Finset.univ.sum pA := by
  simp only [chain_rule_conditional_row_preserves_root_atom pA pBgivenA hBA]

/-- If `pA` sums to one and each conditional row `pBgivenA a` sums to one,
the chain-rule joint `pA a * pBgivenA a b` sums to one over all pairs. -/
theorem consistent_tree_chain_rule_joint_distribution_sums_to_one
    {R : Type*} [CommRing R] {cA cB : Nat}
    (pA : Fin cA → R) (pBgivenA : Fin cA → Fin cB → R)
    (hA : Finset.univ.sum pA = 1)
    (hBA : ∀ a, Finset.univ.sum (pBgivenA a) = 1) :
    Finset.univ.sum (fun a => Finset.univ.sum (fun b => pA a * pBgivenA a b)) = 1 := by
  rw [chain_rule_joint_mass_equals_root_mass pA pBgivenA hBA, hA]

end VerifiedMSTDP.MarginalConsistencyMassConservation
