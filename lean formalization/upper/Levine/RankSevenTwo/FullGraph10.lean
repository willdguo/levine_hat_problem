import Levine.RankSevenTwo.FullGraph10Left
import Levine.RankSevenTwo.FullGraph10Right

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem branchGraph_10 :
    blocks 66 graphPath 3 [13260] = true :=
  graph_of_quick <| merge quickPath 2 [13260]
    branchGraph_10_0 branchGraph_10_1 branchGraph_10_2 branchGraph_10_3
    branchGraph_10_4 branchGraph_10_5 branchGraph_10_6 branchGraph_10_7
    branchGraph_10_8 branchGraph_10_9 branchGraph_10_10 branchGraph_10_11
    branchGraph_10_12 branchGraph_10_13 branchGraph_10_14 branchGraph_10_15

end Levine.RankSeven.Two.Full
