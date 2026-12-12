import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchGraph_12_0 :
    blocks 66 graphPath 2 [0, 4080] = true :=
  by kernel_check_true

private theorem branchGraph_12_1 :
    blocks 66 graphPath 2 [43690, 4080] = true :=
  by kernel_check_true

private theorem branchGraph_12_2 :
    blocks 66 graphPath 2 [52428, 4080] = true :=
  by kernel_check_true

private theorem branchGraph_12_3 :
    blocks 66 graphPath 2 [26214, 4080] = true :=
  by kernel_check_true

private theorem branchGraph_12_4 :
    blocks 66 graphPath 2 [61680, 4080] = true :=
  by kernel_check_true

private theorem branchGraph_12_5 :
    blocks 66 graphPath 2 [23130, 4080] = true :=
  by kernel_check_true

private theorem branchGraph_12_6 :
    blocks 66 graphPath 2 [15420, 4080] = true :=
  by kernel_check_true

private theorem branchGraph_12_7 :
    blocks 66 graphPath 2 [38550, 4080] = true :=
  by kernel_check_true

private theorem branchGraph_12_8 :
    blocks 66 graphPath 2 [65280, 4080] = true :=
  by kernel_check_true

private theorem branchGraph_12_9 :
    blocks 66 graphPath 2 [21930, 4080] = true :=
  by kernel_check_true

private theorem branchGraph_12_10 :
    blocks 66 graphPath 2 [13260, 4080] = true :=
  by kernel_check_true

private theorem branchGraph_12_11 :
    blocks 66 graphPath 2 [39270, 4080] = true :=
  by kernel_check_true

private theorem branchGraph_12_12 :
    blocks 66 graphPath 2 [4080, 4080] = true :=
  by kernel_check_true

private theorem branchGraph_12_13 :
    blocks 66 graphPath 2 [42330, 4080] = true :=
  by kernel_check_true

private theorem branchGraph_12_14 :
    blocks 66 graphPath 2 [49980, 4080] = true :=
  by kernel_check_true

private theorem branchGraph_12_15 :
    blocks 66 graphPath 2 [27030, 4080] = true :=
  by kernel_check_true

theorem branchGraph_12 :
    blocks 66 graphPath 3 [4080] = true :=
  merge graphPath 2 [4080]
    branchGraph_12_0 branchGraph_12_1 branchGraph_12_2 branchGraph_12_3
    branchGraph_12_4 branchGraph_12_5 branchGraph_12_6 branchGraph_12_7
    branchGraph_12_8 branchGraph_12_9 branchGraph_12_10 branchGraph_12_11
    branchGraph_12_12 branchGraph_12_13 branchGraph_12_14 branchGraph_12_15

end Levine.RankSeven.Two.Full
