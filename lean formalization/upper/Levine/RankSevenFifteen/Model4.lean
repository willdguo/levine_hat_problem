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

def star4 : WeightedStarBudget.Certificate := ⟨0, 4, ![1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1]⟩

private theorem segment4_0 : Holds (equalAt 4 (ChartStarProfit.score 7 15 8 star4)) 0 256 :=
  @tile _ 0 256 (by kernel_check_true)

private theorem segment4_256 : Holds (equalAt 4 (ChartStarProfit.score 7 15 8 star4)) 256 512 :=
  @tile _ 256 256 (by kernel_check_true)

private theorem segment4_512 : Holds (equalAt 4 (ChartStarProfit.score 7 15 8 star4)) 512 768 :=
  @tile _ 512 256 (by kernel_check_true)

private theorem segment4_768 : Holds (equalAt 4 (ChartStarProfit.score 7 15 8 star4)) 768 1024 :=
  @tile _ 768 256 (by kernel_check_true)

private theorem segment4_1024 : Holds (equalAt 4 (ChartStarProfit.score 7 15 8 star4)) 1024 1280 :=
  @tile _ 1024 256 (by kernel_check_true)

private theorem segment4_1280 : Holds (equalAt 4 (ChartStarProfit.score 7 15 8 star4)) 1280 1536 :=
  @tile _ 1280 256 (by kernel_check_true)

private theorem segment4_1536 : Holds (equalAt 4 (ChartStarProfit.score 7 15 8 star4)) 1536 1792 :=
  @tile _ 1536 256 (by kernel_check_true)

private theorem segment4_1792 : Holds (equalAt 4 (ChartStarProfit.score 7 15 8 star4)) 1792 2048 :=
  @tile _ 1792 256 (by kernel_check_true)

theorem agrees4 (x : Fin 2048) : gain 4 x.val = ChartStarProfit.score 7 15 8 star4 x.val := by
  have range := (join (join (join segment4_0 segment4_256) (join segment4_512 segment4_768)) (join (join segment4_1024 segment4_1280) (join segment4_1536 segment4_1792)))
  exact of_decide_eq_true (range x.val (Nat.zero_le _) x.isLt)

end Levine.RankSeven.Fifteen.Models
