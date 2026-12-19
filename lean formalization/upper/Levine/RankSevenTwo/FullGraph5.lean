import Levine.RankSevenTwo.FullGraph5Left
import Levine.RankSevenTwo.FullGraph5Right

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem branchGraph_5 :
    blocks 66 graphPath 3 [23130] = true :=
  graph_of_quick <| merge quickPath 2 [23130]
    branchGraph_5_0 branchGraph_5_1 branchGraph_5_2 branchGraph_5_3
    branchGraph_5_4 branchGraph_5_5 branchGraph_5_6 branchGraph_5_7
    branchGraph_5_8 branchGraph_5_9 branchGraph_5_10 branchGraph_5_11
    branchGraph_5_12 branchGraph_5_13 branchGraph_5_14 branchGraph_5_15

end Levine.RankSeven.Two.Full
