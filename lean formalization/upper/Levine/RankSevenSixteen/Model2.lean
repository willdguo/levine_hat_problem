import Levine.RankSevenSixteen.Model

namespace Levine.RankSeven.Sixteen
open SpaceCensus.CensusTable

set_option maxHeartbeats 12000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem segment2_0 : Holds (equalAt 2 (ChartStarProfit.score 7 16 8 star)) 0 256 :=
  @tile _ 0 256 (by kernel_check_true)

private theorem segment2_256 : Holds (equalAt 2 (ChartStarProfit.score 7 16 8 star)) 256 512 :=
  @tile _ 256 256 (by kernel_check_true)

private theorem segment2_512 : Holds (equalAt 2 (ChartStarProfit.score 7 16 8 star)) 512 768 :=
  @tile _ 512 256 (by kernel_check_true)

private theorem segment2_768 : Holds (equalAt 2 (ChartStarProfit.score 7 16 8 star)) 768 1024 :=
  @tile _ 768 256 (by kernel_check_true)

private theorem segment2_1024 : Holds (equalAt 2 (ChartStarProfit.score 7 16 8 star)) 1024 1280 :=
  @tile _ 1024 256 (by kernel_check_true)

private theorem segment2_1280 : Holds (equalAt 2 (ChartStarProfit.score 7 16 8 star)) 1280 1536 :=
  @tile _ 1280 256 (by kernel_check_true)

private theorem segment2_1536 : Holds (equalAt 2 (ChartStarProfit.score 7 16 8 star)) 1536 1792 :=
  @tile _ 1536 256 (by kernel_check_true)

private theorem segment2_1792 : Holds (equalAt 2 (ChartStarProfit.score 7 16 8 star)) 1792 2048 :=
  @tile _ 1792 256 (by kernel_check_true)

theorem agrees2 (x : Fin 2048) : gain 2 x.val = ChartStarProfit.score 7 16 8 star x.val := by
  have range := (join (join (join segment2_0 segment2_256) (join segment2_512 segment2_768)) (join (join segment2_1024 segment2_1280) (join segment2_1536 segment2_1792)))
  exact of_decide_eq_true (range x.val (Nat.zero_le _) x.isLt)

end Levine.RankSeven.Sixteen
