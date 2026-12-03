import Levine.AffineWordBounds
import Levine.MarkedCutTests
import Levine.PhysicalMaskRanks
import Levine.RankFiveMass
import Levine.Quotient.Archive.Dims3

/-! Three chosen hats in row 11 of the rank-three archive leave 32
possible cuts. Their eight known shifts form four cosets. The marked
price pays every completion of this prefix at either admissible size. -/
namespace Levine.AffinePrefixEleven

open Anchor CutSpace QuotientBridge SpaceCensus FiniteGame Finset
open RankSeven.BitScores PhysicalStarPatterns AffineWordBounds
open private high_allowed from Levine.PhysicalMaskRanks
open private lookupCost lookup_eq from Levine.RankFiveMass
open scoped BigOperators
set_option maxRecDepth 65536
set_option maxHeartbeats 0

def chosen : List ℕ := [7690, 16747, 8417]
def allowed : List CutWord := [0, 7710, 32640, 24990, 4, 7706, 32644, 24986, 16, 7694, 32656, 24974, 20, 7690, 32660, 24970, 24437, 16747, 8437, 16107, 24433, 16751, 8433, 16111, 24421, 16763, 8421, 16123, 24417, 16767, 8417, 16127]

def permitted := PhysicalPrefixSearch.permitted (LowStarChart.candidates (Archive.basis 3 11)) 107
def raw (u : CutWord) := MarkedMaskBudget.digit 6 u.val
def weighted (u : CutWord) := scale 6 * raw u
def limit (r : ℕ) : ℤ := if r=4 then -56 else 44

theorem allowance_sixteen : budget allowed chosen 16 raw (-14) = 176 := by decide +kernel
theorem allowance_thirty_two : budget allowed chosen 32 raw 11 = 352 := by decide +kernel

private theorem sizes : ∀ p : Fin 8, 3 ≤ p.val → PhysicalMaskRanks.allowed 3 20 p.val = true →
    0 ≤ budget allowed chosen (2^p.val) weighted (limit p.val) := by decide +kernel

private theorem priced (x : CutWord) :
    weighted x ≤ 16 * (∑ v, (normals 6 v : ℤ)) - 5 * WeightedCuts.unsigned (normals 6) (bits (AffineWordBounds.decode x)) := by
  have field : bits (AffineWordBounds.decode x) = GradientMask.cutBits x.val := by
    funext v
    change decide ((if x.val.testBit (numbered.symm v).val then (1:Bit) else 0) ≠ 0) = _
    cases h : x.val.testBit (numbered.symm v).val <;> simp [GradientMask.cutBits, h]
  have cap := MarkedCutPrice.unsigned_le MarkedCutTable.all_words 6 x.val x.isLt
  rw [field, threshold_eq]
  unfold weighted raw MarkedMaskBudget.digit
  linarith only [cap]

/-- The rule can see hats outside the chosen prefix, including hats
unused by the graph. The span conditions are those supplied by the
physical prefix search before the remaining endpoints are assigned. -/
theorem excludes {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v, i v ≠ j v)
    (odd : ¬∃ side : Fin n → Bool, ∀ v, side (i v) ≠ side (j v))
    (image : LinearMap.range (projected i j)=SpaceCensus.decode (Archive.basis 3 11))
    (lower : spanOf chosen ≤ LinearMap.range (cutMap i j))
    (upper : LinearMap.range (cutMap i j) ≤ spanOf chosen ⊔ spanOf permitted)
    (rule : Word n → Four →ₗ[Bit] Bit) : ¬ GraphRelabel.High i j rule := by
  intro high
  let S := LinearMap.range (cutMap i j)
  let p := Module.finrank Bit S
  have rk := Archive.dims3 11 (by decide) (by decide)
  have dim := Archive.dim_of_rank rk
  have mass : (20:ℤ) ≤ SpaceCensus.mass (SpaceCensus.decode (Archive.basis 3 11)) := by
    have h : 20 ≤ lookupCost (Archive.basis 3 11) 0 := by decide +kernel
    rw [lookup_eq, ←Packed.cost_value] at h
    rw [PhysicalLeaderMass.packed_mass rk]
    exact_mod_cast h
  obtain ⟨lo, hi⟩ := PhysicalLeaderMass.cut_dimension i j image dim
  have actual := high_allowed i j distinct odd image dim 20 mass rule high
  have card : Nat.card S = 2^p := by
    rw [Nat.card_eq_fintype_card, Module.card_eq_pow_finrank (K:=Bit)]
    rfl
  have bound := sizes ⟨p, by change Module.finrank Bit (LinearMap.range (cutMap i j)) < 8; omega⟩ lo actual
  have nonzero : ∃ v, 0 < normals 6 v := by decide +kernel
  exact AffineWordBounds.rejects i j chosen permitted lower upper allowed (by decide +kernel)
    (by decide +kernel) (by decide +kernel) (normals 6) nonzero weighted priced (limit p)
    (by rw [show Nat.card (LinearMap.range (cutMap i j)) = 2^p from card]; exact bound) rule high

end Levine.AffinePrefixEleven
