import Levine.RankSevenTwo.FullScore0
import Levine.RankSevenTwo.FullScore1
import Levine.RankSevenTwo.FullScore2
import Levine.RankSevenTwo.FullScore3
import Levine.RankSevenTwo.FullScore4
import Levine.RankSevenTwo.FullScore5
import Levine.RankSevenTwo.FullScore6
import Levine.RankSevenTwo.FullScore7
import Levine.RankSevenTwo.FullScore8
import Levine.RankSevenTwo.FullScore9
import Levine.RankSevenTwo.FullScore10
import Levine.RankSevenTwo.FullScore11
import Levine.RankSevenTwo.FullScore12
import Levine.RankSevenTwo.FullScore13
import Levine.RankSevenTwo.FullScore14
import Levine.RankSevenTwo.FullScore15
import Levine.RankSevenTwo.FullGraph0
import Levine.RankSevenTwo.FullGraph1
import Levine.RankSevenTwo.FullGraph2
import Levine.RankSevenTwo.FullGraph3
import Levine.RankSevenTwo.FullGraph4
import Levine.RankSevenTwo.FullGraph5
import Levine.RankSevenTwo.FullGraph6
import Levine.RankSevenTwo.FullGraph7
import Levine.RankSevenTwo.FullGraph8
import Levine.RankSevenTwo.FullGraph9
import Levine.RankSevenTwo.FullGraph10
import Levine.RankSevenTwo.FullGraph11
import Levine.RankSevenTwo.FullGraph12
import Levine.RankSevenTwo.FullGraph13
import Levine.RankSevenTwo.FullGraph14
import Levine.RankSevenTwo.FullGraph15

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem allScore : blocks 66 pricePath 4 [] = true :=
  merge pricePath 3 []
    branchScore_0 branchScore_1 branchScore_2 branchScore_3
    branchScore_4 branchScore_5 branchScore_6 branchScore_7
    branchScore_8 branchScore_9 branchScore_10 branchScore_11
    branchScore_12 branchScore_13 branchScore_14 branchScore_15

theorem allGraph : blocks 66 graphPath 4 [] = true :=
  merge graphPath 3 []
    branchGraph_0 branchGraph_1 branchGraph_2 branchGraph_3
    branchGraph_4 branchGraph_5 branchGraph_6 branchGraph_7
    branchGraph_8 branchGraph_9 branchGraph_10 branchGraph_11
    branchGraph_12 branchGraph_13 branchGraph_14 branchGraph_15

theorem all : hybrid (prices true) 66 (page66.check 7) = true :=
  combine allScore allGraph

end Levine.RankSeven.Two.Full
