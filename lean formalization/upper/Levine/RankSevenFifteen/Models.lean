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
set_option maxHeartbeats 12000000
set_option exponentiation.threshold 66000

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
    exact word_val x.val ▸ eq (GraphicMinor.Codes.word x.val)
  have rk := Ambient.seven_rank (15 : Fin (Archive.count 7))
  fin_cases a
  · exact rejects_of_sum image rk ext0 (ChartPackedColumns.columns 7 15)
      (ChartPackedColumns.columns_read 7 15) shape0 (aligned (gain 0) (profit ext0) agrees0 pays) f
  · exact rejects_of_sum image rk ext1 (ChartPackedColumns.columns 7 15)
      (ChartPackedColumns.columns_read 7 15) shape1 (aligned (gain 1) (profit ext1) agrees1 pays) f
  · exact rejects_of_sum image rk ext2 (ChartPackedColumns.columns 7 15)
      (ChartPackedColumns.columns_read 7 15) shape2 (aligned (gain 2) (profit ext2) agrees2 pays) f
  · exact rejects_of_sum image rk ext3 (ChartPackedColumns.columns 7 15)
      (ChartPackedColumns.columns_read 7 15) shape3 (aligned (gain 3) (profit ext3) agrees3 pays) f
  · exact (ChartStarProfit.excludes i j distinct odd image rk 8 dim star4 rfl (aligned (gain 4) (ChartStarProfit.score 7 15 8 star4) agrees4 pays)).elim
  · exact rejects_of_sum image rk ext5 (ChartPackedColumns.columns 7 15)
      (ChartPackedColumns.columns_read 7 15) shape5 (aligned (gain 5) (profit ext5) agrees5 pays) f
  · exact (ChartStarProfit.excludes i j distinct odd image rk 8 dim star6 rfl (aligned (gain 6) (ChartStarProfit.score 7 15 8 star6) agrees6 pays)).elim

end Levine.RankSeven.Fifteen.Models
