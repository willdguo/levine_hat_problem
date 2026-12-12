import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchGraph_8_0 :
    blocks 66 graphPath 2 [0, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_1 :
    blocks 66 graphPath 2 [43690, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_2 :
    blocks 66 graphPath 2 [52428, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_3 :
    blocks 66 graphPath 2 [26214, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_4 :
    blocks 66 graphPath 2 [61680, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_5 :
    blocks 66 graphPath 2 [23130, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_6 :
    blocks 66 graphPath 2 [15420, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_7 :
    blocks 66 graphPath 2 [38550, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_8 :
    blocks 66 graphPath 2 [65280, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_9 :
    blocks 66 graphPath 2 [21930, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_10 :
    blocks 66 graphPath 2 [13260, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_11 :
    blocks 66 graphPath 2 [39270, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_12 :
    blocks 66 graphPath 2 [4080, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_13 :
    blocks 66 graphPath 2 [42330, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_14_0 :
    blocks 66 graphPath 1 [0, 49980, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_14_1 :
    blocks 66 graphPath 1 [43690, 49980, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_14_2 :
    blocks 66 graphPath 1 [52428, 49980, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_14_3 :
    blocks 66 graphPath 1 [26214, 49980, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_14_4 :
    blocks 66 graphPath 1 [61680, 49980, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_14_5 :
    blocks 66 graphPath 1 [23130, 49980, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_14_6 :
    blocks 66 graphPath 1 [15420, 49980, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_14_7 :
    blocks 66 graphPath 1 [38550, 49980, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_14_8 :
    blocks 66 graphPath 1 [65280, 49980, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_14_9 :
    blocks 66 graphPath 1 [21930, 49980, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_14_10 :
    blocks 66 graphPath 1 [13260, 49980, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_14_11 :
    blocks 66 graphPath 1 [39270, 49980, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_14_12 :
    blocks 66 graphPath 1 [4080, 49980, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_14_13 :
    blocks 66 graphPath 1 [42330, 49980, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_14_14 :
    blocks 66 graphPath 1 [49980, 49980, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_14_15 :
    blocks 66 graphPath 1 [27030, 49980, 65280] = true :=
  by kernel_check_true

private theorem branchGraph_8_14 :
    blocks 66 graphPath 2 [49980, 65280] = true :=
  merge graphPath 1 [49980, 65280]
    branchGraph_8_14_0 branchGraph_8_14_1 branchGraph_8_14_2 branchGraph_8_14_3
    branchGraph_8_14_4 branchGraph_8_14_5 branchGraph_8_14_6 branchGraph_8_14_7
    branchGraph_8_14_8 branchGraph_8_14_9 branchGraph_8_14_10 branchGraph_8_14_11
    branchGraph_8_14_12 branchGraph_8_14_13 branchGraph_8_14_14 branchGraph_8_14_15

private theorem branchGraph_8_15 :
    blocks 66 graphPath 2 [27030, 65280] = true :=
  by kernel_check_true

theorem branchGraph_8 :
    blocks 66 graphPath 3 [65280] = true :=
  merge graphPath 2 [65280]
    branchGraph_8_0 branchGraph_8_1 branchGraph_8_2 branchGraph_8_3
    branchGraph_8_4 branchGraph_8_5 branchGraph_8_6 branchGraph_8_7
    branchGraph_8_8 branchGraph_8_9 branchGraph_8_10 branchGraph_8_11
    branchGraph_8_12 branchGraph_8_13 branchGraph_8_14 branchGraph_8_15

end Levine.RankSeven.Two.Full
