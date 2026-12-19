import Levine.RankSevenTwo.FullGraph14Left
import Levine.RankSevenTwo.FullGraph14Right

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem branchGraph_14 :
    blocks 66 graphPath 3 [49980] = true :=
  graph_of_quick <| merge quickPath 2 [49980]
    branchGraph_14_0 branchGraph_14_1 branchGraph_14_2 branchGraph_14_3
    branchGraph_14_4 branchGraph_14_5 branchGraph_14_6 branchGraph_14_7
    branchGraph_14_8 branchGraph_14_9 branchGraph_14_10 branchGraph_14_11
    branchGraph_14_12 branchGraph_14_13 branchGraph_14_14 branchGraph_14_15

end Levine.RankSeven.Two.Full
