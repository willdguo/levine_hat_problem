import Levine.RankSevenFifteen.ModelCommon

namespace Levine.RankSeven.Fifteen.Models

open Anchor CutSpace FiniteGame Quotient QuotientBridge SpaceCensus RankEight.Fourier PhysicalCutMasks
open PhysicalCutMasks.Exterior ChartWalshPrice
open scoped BigOperators Classical

set_option maxRecDepth 65536
set_option maxHeartbeats 12000000
set_option exponentiation.threshold 66000

open SpaceCensus.CensusTable
set_option Elab.async false

def star6 : WeightedStarBudget.Certificate := ⟨0, 6, ![1, 3, 2, 0, 2, 0, 2, 2, 2, 2, 2, 1, 2, 2, 1]⟩

private theorem segment6_0 : Holds (equalAt 6 (ChartStarProfit.score 7 15 8 star6)) 0 256 :=
  @tile _ 0 256 (by kernel_check_true)

private theorem segment6_256 : Holds (equalAt 6 (ChartStarProfit.score 7 15 8 star6)) 256 512 :=
  @tile _ 256 256 (by kernel_check_true)

private theorem segment6_512 : Holds (equalAt 6 (ChartStarProfit.score 7 15 8 star6)) 512 768 :=
  @tile _ 512 256 (by kernel_check_true)

private theorem segment6_768 : Holds (equalAt 6 (ChartStarProfit.score 7 15 8 star6)) 768 1024 :=
  @tile _ 768 256 (by kernel_check_true)

private theorem segment6_1024 : Holds (equalAt 6 (ChartStarProfit.score 7 15 8 star6)) 1024 1280 :=
  @tile _ 1024 256 (by kernel_check_true)

private theorem segment6_1280 : Holds (equalAt 6 (ChartStarProfit.score 7 15 8 star6)) 1280 1536 :=
  @tile _ 1280 256 (by kernel_check_true)

private theorem segment6_1536 : Holds (equalAt 6 (ChartStarProfit.score 7 15 8 star6)) 1536 1792 :=
  @tile _ 1536 256 (by kernel_check_true)

private theorem segment6_1792 : Holds (equalAt 6 (ChartStarProfit.score 7 15 8 star6)) 1792 2048 :=
  @tile _ 1792 256 (by kernel_check_true)

theorem agrees6 (x : Fin 2048) : gain 6 x.val = ChartStarProfit.score 7 15 8 star6 x.val := by
  have range := (join (join (join segment6_0 segment6_256) (join segment6_512 segment6_768)) (join (join segment6_1024 segment6_1280) (join segment6_1536 segment6_1792)))
  exact of_decide_eq_true (range x.val (Nat.zero_le _) x.isLt)

end Levine.RankSeven.Fifteen.Models
