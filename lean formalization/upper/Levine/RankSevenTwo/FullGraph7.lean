import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchGraph_7_0 :
    blocks 66 graphPath 2 [0, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_1 :
    blocks 66 graphPath 2 [43690, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_2 :
    blocks 66 graphPath 2 [52428, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_3 :
    blocks 66 graphPath 2 [26214, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_4 :
    blocks 66 graphPath 2 [61680, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_5 :
    blocks 66 graphPath 2 [23130, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_6 :
    blocks 66 graphPath 2 [15420, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_7 :
    blocks 66 graphPath 2 [38550, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_8 :
    blocks 66 graphPath 2 [65280, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_9 :
    blocks 66 graphPath 2 [21930, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_10 :
    blocks 66 graphPath 2 [13260, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_11 :
    blocks 66 graphPath 2 [39270, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_12 :
    blocks 66 graphPath 2 [4080, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_13 :
    blocks 66 graphPath 2 [42330, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_14_0 :
    blocks 66 graphPath 1 [0, 49980, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_14_1 :
    blocks 66 graphPath 1 [43690, 49980, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_14_2 :
    blocks 66 graphPath 1 [52428, 49980, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_14_3 :
    blocks 66 graphPath 1 [26214, 49980, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_14_4 :
    blocks 66 graphPath 1 [61680, 49980, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_14_5 :
    blocks 66 graphPath 1 [23130, 49980, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_14_6 :
    blocks 66 graphPath 1 [15420, 49980, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_14_7 :
    blocks 66 graphPath 1 [38550, 49980, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_14_8 :
    blocks 66 graphPath 1 [65280, 49980, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_14_9 :
    blocks 66 graphPath 1 [21930, 49980, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_14_10 :
    blocks 66 graphPath 1 [13260, 49980, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_14_11 :
    blocks 66 graphPath 1 [39270, 49980, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_14_12 :
    blocks 66 graphPath 1 [4080, 49980, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_14_13 :
    blocks 66 graphPath 1 [42330, 49980, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_14_14 :
    blocks 66 graphPath 1 [49980, 49980, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_14_15 :
    blocks 66 graphPath 1 [27030, 49980, 38550] = true :=
  by kernel_check_true

private theorem branchGraph_7_14 :
    blocks 66 graphPath 2 [49980, 38550] = true :=
  merge graphPath 1 [49980, 38550]
    branchGraph_7_14_0 branchGraph_7_14_1 branchGraph_7_14_2 branchGraph_7_14_3
    branchGraph_7_14_4 branchGraph_7_14_5 branchGraph_7_14_6 branchGraph_7_14_7
    branchGraph_7_14_8 branchGraph_7_14_9 branchGraph_7_14_10 branchGraph_7_14_11
    branchGraph_7_14_12 branchGraph_7_14_13 branchGraph_7_14_14 branchGraph_7_14_15

private theorem branchGraph_7_15 :
    blocks 66 graphPath 2 [27030, 38550] = true :=
  by kernel_check_true

theorem branchGraph_7 :
    blocks 66 graphPath 3 [38550] = true :=
  merge graphPath 2 [38550]
    branchGraph_7_0 branchGraph_7_1 branchGraph_7_2 branchGraph_7_3
    branchGraph_7_4 branchGraph_7_5 branchGraph_7_6 branchGraph_7_7
    branchGraph_7_8 branchGraph_7_9 branchGraph_7_10 branchGraph_7_11
    branchGraph_7_12 branchGraph_7_13 branchGraph_7_14 branchGraph_7_15

end Levine.RankSeven.Two.Full
