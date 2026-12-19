import Levine.RankSevenTwo.FullGraph11Left
import Levine.RankSevenTwo.FullGraph11Right

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem branchGraph_11 :
    blocks 66 graphPath 3 [39270] = true :=
  graph_of_quick <| merge quickPath 2 [39270]
    branchGraph_11_0 branchGraph_11_1 branchGraph_11_2 branchGraph_11_3
    branchGraph_11_4 branchGraph_11_5 branchGraph_11_6 branchGraph_11_7
    branchGraph_11_8 branchGraph_11_9 branchGraph_11_10 branchGraph_11_11
    branchGraph_11_12 branchGraph_11_13 branchGraph_11_14 branchGraph_11_15

end Levine.RankSeven.Two.Full
