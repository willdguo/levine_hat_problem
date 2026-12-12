import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchGraph_3_0 :
    blocks 66 graphPath 2 [0, 26214] = true :=
  by kernel_check_true

private theorem branchGraph_3_1 :
    blocks 66 graphPath 2 [43690, 26214] = true :=
  by kernel_check_true

private theorem branchGraph_3_2 :
    blocks 66 graphPath 2 [52428, 26214] = true :=
  by kernel_check_true

private theorem branchGraph_3_3 :
    blocks 66 graphPath 2 [26214, 26214] = true :=
  by kernel_check_true

private theorem branchGraph_3_4 :
    blocks 66 graphPath 2 [61680, 26214] = true :=
  by kernel_check_true

private theorem branchGraph_3_5 :
    blocks 66 graphPath 2 [23130, 26214] = true :=
  by kernel_check_true

private theorem branchGraph_3_6 :
    blocks 66 graphPath 2 [15420, 26214] = true :=
  by kernel_check_true

private theorem branchGraph_3_7 :
    blocks 66 graphPath 2 [38550, 26214] = true :=
  by kernel_check_true

private theorem branchGraph_3_8 :
    blocks 66 graphPath 2 [65280, 26214] = true :=
  by kernel_check_true

private theorem branchGraph_3_9 :
    blocks 66 graphPath 2 [21930, 26214] = true :=
  by kernel_check_true

private theorem branchGraph_3_10 :
    blocks 66 graphPath 2 [13260, 26214] = true :=
  by kernel_check_true

private theorem branchGraph_3_11 :
    blocks 66 graphPath 2 [39270, 26214] = true :=
  by kernel_check_true

private theorem branchGraph_3_12 :
    blocks 66 graphPath 2 [4080, 26214] = true :=
  by kernel_check_true

private theorem branchGraph_3_13 :
    blocks 66 graphPath 2 [42330, 26214] = true :=
  by kernel_check_true

private theorem branchGraph_3_14 :
    blocks 66 graphPath 2 [49980, 26214] = true :=
  by kernel_check_true

private theorem branchGraph_3_15 :
    blocks 66 graphPath 2 [27030, 26214] = true :=
  by kernel_check_true

theorem branchGraph_3 :
    blocks 66 graphPath 3 [26214] = true :=
  merge graphPath 2 [26214]
    branchGraph_3_0 branchGraph_3_1 branchGraph_3_2 branchGraph_3_3
    branchGraph_3_4 branchGraph_3_5 branchGraph_3_6 branchGraph_3_7
    branchGraph_3_8 branchGraph_3_9 branchGraph_3_10 branchGraph_3_11
    branchGraph_3_12 branchGraph_3_13 branchGraph_3_14 branchGraph_3_15

end Levine.RankSeven.Two.Full
