import Levine.RankSevenSixteen.Model

namespace Levine.RankSeven.Sixteen
open SpaceCensus.CensusTable

set_option maxHeartbeats 12000000
set_option maxRecDepth 65536
set_option Elab.async false

private theorem segment3_0 : Holds (equalAt 3 (ChartStarProfit.score 7 16 7 star)) 0 256 :=
  @tile _ 0 256 (by kernel_check_true)

private theorem segment3_256 : Holds (equalAt 3 (ChartStarProfit.score 7 16 7 star)) 256 512 :=
  @tile _ 256 256 (by kernel_check_true)

private theorem segment3_512 : Holds (equalAt 3 (ChartStarProfit.score 7 16 7 star)) 512 768 :=
  @tile _ 512 256 (by kernel_check_true)

private theorem segment3_768 : Holds (equalAt 3 (ChartStarProfit.score 7 16 7 star)) 768 1024 :=
  @tile _ 768 256 (by kernel_check_true)

private theorem segment3_1024 : Holds (equalAt 3 (ChartStarProfit.score 7 16 7 star)) 1024 1280 :=
  @tile _ 1024 256 (by kernel_check_true)

private theorem segment3_1280 : Holds (equalAt 3 (ChartStarProfit.score 7 16 7 star)) 1280 1536 :=
  @tile _ 1280 256 (by kernel_check_true)

private theorem segment3_1536 : Holds (equalAt 3 (ChartStarProfit.score 7 16 7 star)) 1536 1792 :=
  @tile _ 1536 256 (by kernel_check_true)

private theorem segment3_1792 : Holds (equalAt 3 (ChartStarProfit.score 7 16 7 star)) 1792 2048 :=
  @tile _ 1792 256 (by kernel_check_true)

theorem agrees3 (x : Fin 2048) : gain 3 x.val = ChartStarProfit.score 7 16 7 star x.val := by
  have range := (join (join (join segment3_0 segment3_256) (join segment3_512 segment3_768)) (join (join segment3_1024 segment3_1280) (join segment3_1536 segment3_1792)))
  exact of_decide_eq_true (range x.val (Nat.zero_le _) x.isLt)

end Levine.RankSeven.Sixteen
