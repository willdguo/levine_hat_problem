import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchGraph_0_0 :
    blocks 66 graphPath 2 [0, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_1 :
    blocks 66 graphPath 2 [43690, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_2 :
    blocks 66 graphPath 2 [52428, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_3 :
    blocks 66 graphPath 2 [26214, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_4 :
    blocks 66 graphPath 2 [61680, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_5 :
    blocks 66 graphPath 2 [23130, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_6 :
    blocks 66 graphPath 2 [15420, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_7 :
    blocks 66 graphPath 2 [38550, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_8 :
    blocks 66 graphPath 2 [65280, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_9 :
    blocks 66 graphPath 2 [21930, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_10 :
    blocks 66 graphPath 2 [13260, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_11 :
    blocks 66 graphPath 2 [39270, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_12 :
    blocks 66 graphPath 2 [4080, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_13 :
    blocks 66 graphPath 2 [42330, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_14_0 :
    blocks 66 graphPath 1 [0, 49980, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_14_1 :
    blocks 66 graphPath 1 [43690, 49980, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_14_2 :
    blocks 66 graphPath 1 [52428, 49980, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_14_3 :
    blocks 66 graphPath 1 [26214, 49980, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_14_4 :
    blocks 66 graphPath 1 [61680, 49980, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_14_5 :
    blocks 66 graphPath 1 [23130, 49980, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_14_6 :
    blocks 66 graphPath 1 [15420, 49980, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_14_7 :
    blocks 66 graphPath 1 [38550, 49980, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_14_8 :
    blocks 66 graphPath 1 [65280, 49980, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_14_9 :
    blocks 66 graphPath 1 [21930, 49980, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_14_10 :
    blocks 66 graphPath 1 [13260, 49980, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_14_11 :
    blocks 66 graphPath 1 [39270, 49980, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_14_12 :
    blocks 66 graphPath 1 [4080, 49980, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_14_13 :
    blocks 66 graphPath 1 [42330, 49980, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_14_14 :
    blocks 66 graphPath 1 [49980, 49980, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_14_15 :
    blocks 66 graphPath 1 [27030, 49980, 0] = true :=
  by kernel_check_true

private theorem branchGraph_0_14 :
    blocks 66 graphPath 2 [49980, 0] = true :=
  merge graphPath 1 [49980, 0]
    branchGraph_0_14_0 branchGraph_0_14_1 branchGraph_0_14_2 branchGraph_0_14_3
    branchGraph_0_14_4 branchGraph_0_14_5 branchGraph_0_14_6 branchGraph_0_14_7
    branchGraph_0_14_8 branchGraph_0_14_9 branchGraph_0_14_10 branchGraph_0_14_11
    branchGraph_0_14_12 branchGraph_0_14_13 branchGraph_0_14_14 branchGraph_0_14_15

private theorem branchGraph_0_15 :
    blocks 66 graphPath 2 [27030, 0] = true :=
  by kernel_check_true

theorem branchGraph_0 :
    blocks 66 graphPath 3 [0] = true :=
  merge graphPath 2 [0]
    branchGraph_0_0 branchGraph_0_1 branchGraph_0_2 branchGraph_0_3
    branchGraph_0_4 branchGraph_0_5 branchGraph_0_6 branchGraph_0_7
    branchGraph_0_8 branchGraph_0_9 branchGraph_0_10 branchGraph_0_11
    branchGraph_0_12 branchGraph_0_13 branchGraph_0_14 branchGraph_0_15

end Levine.RankSeven.Two.Full
