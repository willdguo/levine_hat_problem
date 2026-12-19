import Levine.RankSevenTwo.FullGraph1Left
import Levine.RankSevenTwo.FullGraph1Right

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem branchGraph_1 :
    blocks 66 graphPath 3 [43690] = true :=
  graph_of_quick <| merge quickPath 2 [43690]
    branchGraph_1_0 branchGraph_1_1 branchGraph_1_2 branchGraph_1_3
    branchGraph_1_4 branchGraph_1_5 branchGraph_1_6 branchGraph_1_7
    branchGraph_1_8 branchGraph_1_9 branchGraph_1_10 branchGraph_1_11
    branchGraph_1_12 branchGraph_1_13 branchGraph_1_14 branchGraph_1_15

end Levine.RankSeven.Two.Full
