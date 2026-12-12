import Levine.RankSevenFifteen.Model0
import Levine.RankSevenFifteen.Model1
import Levine.RankSevenFifteen.Model2
import Levine.RankSevenFifteen.Model3
import Levine.RankSevenFifteen.Model4
import Levine.RankSevenFifteen.Model5
import Levine.RankSevenFifteen.Model6

namespace Levine.RankSeven.Fifteen.Models

open Anchor CutSpace FiniteGame Quotient QuotientBridge SpaceCensus RankEight.Fourier PhysicalCutMasks
open PhysicalCutMasks.Exterior ChartWalshPrice
open scoped BigOperators Classical

set_option maxRecDepth 65536
set_option maxHeartbeats 800000
set_option Elab.async false
set_option exponentiation.threshold 66000

/-- Separate the finite identification of each entry from the argument
on a physical space. No case split on the ambient sum is required. -/
private inductive Price (g : ℕ → ℤ) : Prop
  | exterior (c : PhysicalCutMasks.Exterior.Certificate)
      (valid : shape 7 (ChartPackedColumns.columns 7 15) c = true)
      (eq : ∀ x : Fin 2048, g x.val = profit c x.val)
  | star (c : WeightedStarBudget.Certificate) (zero : c.scale = 0)
      (eq : ∀ x : Fin 2048, g x.val = ChartStarProfit.score 7 15 8 c x.val)

private theorem price (a : Fin 7) : Price (gain a) := by
  fin_cases a
  · exact .exterior ext0 shape0 agrees0
  · exact .exterior ext1 shape1 agrees1
  · exact .exterior ext2 shape2 agrees2
  · exact .exterior ext3 shape3 agrees3
  · exact .star star4 rfl agrees4
  · exact .exterior ext5 shape5 agrees5
  · exact .star star6 rfl agrees6

theorem excludes {n : ℕ} (i j : Point → Fin n) (distinct : ∀ v, i v ≠ j v)
    (odd : ArchivePhysical.IsOdd i j)
    (image : LinearMap.range (projected i j) = decode (Archive.basis 7 15))
    (dim : 8 ≤ Module.finrank Bit (LinearMap.range (cutMap i j))) (a : Fin 7)
    (pays : 0 ≤ ∑ x : Ambient.physicalSpace (r:=7) (k:=15) (LinearMap.range (cutMap i j)),
      gain a (encode x.val)) (f : Word n → Four →ₗ[Bit] Bit) : ¬GraphRelabel.High i j f := by
  let T := Ambient.physicalSpace (r:=7) (k:=15) (LinearMap.range (cutMap i j))
  have aligned (g h : ℕ → ℤ) (eq : ∀ x : Fin 2048, g x.val = h x.val)
      (small : 0 ≤ ∑ x : T, g (encode x.val)) : 0 ≤ ∑ x : T, h (encode x.val) := by
    apply small.trans_eq
    apply Finset.sum_congr rfl
    intro x _
    have e := eq (GraphicMinor.Codes.word x.val)
    rw [word_val] at e
    exact e
  have rk := Archive.dim_of_rank (Archive.dims7 15 (Nat.zero_le _) (by decide))
  cases price a with
  | exterior c valid eq =>
    exact rejects_of_sum image rk c _ (ChartPackedColumns.columns_read 7 15)
      valid (aligned (gain a) (profit c) eq pays) f
  | star c zero eq =>
    exact (ChartStarProfit.excludes i j distinct odd image rk 8 dim c zero
      (aligned (gain a) (ChartStarProfit.score 7 15 8 c) eq pays)).elim

end Levine.RankSeven.Fifteen.Models
