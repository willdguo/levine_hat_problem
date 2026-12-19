import Levine.RankSevenTwo.FullGraph15Left
import Levine.RankSevenTwo.FullGraph15Right

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem branchGraph_15 :
    blocks 66 graphPath 3 [27030] = true :=
  graph_of_quick <| merge quickPath 2 [27030]
    branchGraph_15_0 branchGraph_15_1 branchGraph_15_2 branchGraph_15_3
    branchGraph_15_4 branchGraph_15_5 branchGraph_15_6 branchGraph_15_7
    branchGraph_15_8 branchGraph_15_9 branchGraph_15_10 branchGraph_15_11
    branchGraph_15_12 branchGraph_15_13 branchGraph_15_14 branchGraph_15_15

end Levine.RankSeven.Two.Full
