import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchGraph_5_0 :
    blocks 66 graphPath 2 [0, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_0 :
    blocks 66 graphPath 1 [0, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_1 :
    blocks 66 graphPath 1 [43690, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_2 :
    blocks 66 graphPath 1 [52428, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_3 :
    blocks 66 graphPath 1 [26214, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_4 :
    blocks 66 graphPath 1 [61680, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_5 :
    blocks 66 graphPath 1 [23130, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_6 :
    blocks 66 graphPath 1 [15420, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_7 :
    blocks 66 graphPath 1 [38550, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_8 :
    blocks 66 graphPath 1 [65280, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_9 :
    blocks 66 graphPath 1 [21930, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_10_0 :
    blocks 66 graphPath 0 [0, 13260, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_10_1 :
    blocks 66 graphPath 0 [43690, 13260, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_10_2 :
    blocks 66 graphPath 0 [52428, 13260, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_10_3 :
    blocks 66 graphPath 0 [26214, 13260, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_10_4 :
    blocks 66 graphPath 0 [61680, 13260, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_10_5 :
    blocks 66 graphPath 0 [23130, 13260, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_10_6 :
    blocks 66 graphPath 0 [15420, 13260, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_10_7 :
    blocks 66 graphPath 0 [38550, 13260, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_10_8 :
    blocks 66 graphPath 0 [65280, 13260, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_10_9 :
    blocks 66 graphPath 0 [21930, 13260, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_10_10 :
    blocks 66 graphPath 0 [13260, 13260, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_10_11 :
    blocks 66 graphPath 0 [39270, 13260, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_10_12 :
    blocks 66 graphPath 0 [4080, 13260, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_10_13 :
    blocks 66 graphPath 0 [42330, 13260, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_10_14 :
    blocks 66 graphPath 0 [49980, 13260, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_10_15 :
    blocks 66 graphPath 0 [27030, 13260, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_10 :
    blocks 66 graphPath 1 [13260, 43690, 23130] = true :=
  merge graphPath 0 [13260, 43690, 23130]
    branchGraph_5_1_10_0 branchGraph_5_1_10_1 branchGraph_5_1_10_2 branchGraph_5_1_10_3
    branchGraph_5_1_10_4 branchGraph_5_1_10_5 branchGraph_5_1_10_6 branchGraph_5_1_10_7
    branchGraph_5_1_10_8 branchGraph_5_1_10_9 branchGraph_5_1_10_10 branchGraph_5_1_10_11
    branchGraph_5_1_10_12 branchGraph_5_1_10_13 branchGraph_5_1_10_14 branchGraph_5_1_10_15

private theorem branchGraph_5_1_11 :
    blocks 66 graphPath 1 [39270, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_12 :
    blocks 66 graphPath 1 [4080, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_13 :
    blocks 66 graphPath 1 [42330, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_14_0 :
    blocks 66 graphPath 0 [0, 49980, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_14_1 :
    blocks 66 graphPath 0 [43690, 49980, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_14_2 :
    blocks 66 graphPath 0 [52428, 49980, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_14_3 :
    blocks 66 graphPath 0 [26214, 49980, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_14_4 :
    blocks 66 graphPath 0 [61680, 49980, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_14_5 :
    blocks 66 graphPath 0 [23130, 49980, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_14_6 :
    blocks 66 graphPath 0 [15420, 49980, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_14_7 :
    blocks 66 graphPath 0 [38550, 49980, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_14_8 :
    blocks 66 graphPath 0 [65280, 49980, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_14_9 :
    blocks 66 graphPath 0 [21930, 49980, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_14_10 :
    blocks 66 graphPath 0 [13260, 49980, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_14_11 :
    blocks 66 graphPath 0 [39270, 49980, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_14_12 :
    blocks 66 graphPath 0 [4080, 49980, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_14_13 :
    blocks 66 graphPath 0 [42330, 49980, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_14_14 :
    blocks 66 graphPath 0 [49980, 49980, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_14_15 :
    blocks 66 graphPath 0 [27030, 49980, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1_14 :
    blocks 66 graphPath 1 [49980, 43690, 23130] = true :=
  merge graphPath 0 [49980, 43690, 23130]
    branchGraph_5_1_14_0 branchGraph_5_1_14_1 branchGraph_5_1_14_2 branchGraph_5_1_14_3
    branchGraph_5_1_14_4 branchGraph_5_1_14_5 branchGraph_5_1_14_6 branchGraph_5_1_14_7
    branchGraph_5_1_14_8 branchGraph_5_1_14_9 branchGraph_5_1_14_10 branchGraph_5_1_14_11
    branchGraph_5_1_14_12 branchGraph_5_1_14_13 branchGraph_5_1_14_14 branchGraph_5_1_14_15

private theorem branchGraph_5_1_15 :
    blocks 66 graphPath 1 [27030, 43690, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_1 :
    blocks 66 graphPath 2 [43690, 23130] = true :=
  merge graphPath 1 [43690, 23130]
    branchGraph_5_1_0 branchGraph_5_1_1 branchGraph_5_1_2 branchGraph_5_1_3
    branchGraph_5_1_4 branchGraph_5_1_5 branchGraph_5_1_6 branchGraph_5_1_7
    branchGraph_5_1_8 branchGraph_5_1_9 branchGraph_5_1_10 branchGraph_5_1_11
    branchGraph_5_1_12 branchGraph_5_1_13 branchGraph_5_1_14 branchGraph_5_1_15

private theorem branchGraph_5_2_0 :
    blocks 66 graphPath 1 [0, 52428, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_2_1 :
    blocks 66 graphPath 1 [43690, 52428, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_2_2 :
    blocks 66 graphPath 1 [52428, 52428, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_2_3 :
    blocks 66 graphPath 1 [26214, 52428, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_2_4 :
    blocks 66 graphPath 1 [61680, 52428, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_2_5 :
    blocks 66 graphPath 1 [23130, 52428, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_2_6 :
    blocks 66 graphPath 1 [15420, 52428, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_2_7 :
    blocks 66 graphPath 1 [38550, 52428, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_2_8 :
    blocks 66 graphPath 1 [65280, 52428, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_2_9 :
    blocks 66 graphPath 1 [21930, 52428, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_2_10 :
    blocks 66 graphPath 1 [13260, 52428, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_2_11 :
    blocks 66 graphPath 1 [39270, 52428, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_2_12 :
    blocks 66 graphPath 1 [4080, 52428, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_2_13 :
    blocks 66 graphPath 1 [42330, 52428, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_2_14 :
    blocks 66 graphPath 1 [49980, 52428, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_2_15 :
    blocks 66 graphPath 1 [27030, 52428, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_2 :
    blocks 66 graphPath 2 [52428, 23130] = true :=
  merge graphPath 1 [52428, 23130]
    branchGraph_5_2_0 branchGraph_5_2_1 branchGraph_5_2_2 branchGraph_5_2_3
    branchGraph_5_2_4 branchGraph_5_2_5 branchGraph_5_2_6 branchGraph_5_2_7
    branchGraph_5_2_8 branchGraph_5_2_9 branchGraph_5_2_10 branchGraph_5_2_11
    branchGraph_5_2_12 branchGraph_5_2_13 branchGraph_5_2_14 branchGraph_5_2_15

private theorem branchGraph_5_3_0 :
    blocks 66 graphPath 1 [0, 26214, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_3_1 :
    blocks 66 graphPath 1 [43690, 26214, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_3_2 :
    blocks 66 graphPath 1 [52428, 26214, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_3_3 :
    blocks 66 graphPath 1 [26214, 26214, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_3_4 :
    blocks 66 graphPath 1 [61680, 26214, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_3_5 :
    blocks 66 graphPath 1 [23130, 26214, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_3_6 :
    blocks 66 graphPath 1 [15420, 26214, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_3_7 :
    blocks 66 graphPath 1 [38550, 26214, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_3_8 :
    blocks 66 graphPath 1 [65280, 26214, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_3_9 :
    blocks 66 graphPath 1 [21930, 26214, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_3_10 :
    blocks 66 graphPath 1 [13260, 26214, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_3_11 :
    blocks 66 graphPath 1 [39270, 26214, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_3_12 :
    blocks 66 graphPath 1 [4080, 26214, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_3_13 :
    blocks 66 graphPath 1 [42330, 26214, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_3_14 :
    blocks 66 graphPath 1 [49980, 26214, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_3_15 :
    blocks 66 graphPath 1 [27030, 26214, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_3 :
    blocks 66 graphPath 2 [26214, 23130] = true :=
  merge graphPath 1 [26214, 23130]
    branchGraph_5_3_0 branchGraph_5_3_1 branchGraph_5_3_2 branchGraph_5_3_3
    branchGraph_5_3_4 branchGraph_5_3_5 branchGraph_5_3_6 branchGraph_5_3_7
    branchGraph_5_3_8 branchGraph_5_3_9 branchGraph_5_3_10 branchGraph_5_3_11
    branchGraph_5_3_12 branchGraph_5_3_13 branchGraph_5_3_14 branchGraph_5_3_15

private theorem branchGraph_5_4_0 :
    blocks 66 graphPath 1 [0, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_1 :
    blocks 66 graphPath 1 [43690, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_2 :
    blocks 66 graphPath 1 [52428, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_3 :
    blocks 66 graphPath 1 [26214, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_4 :
    blocks 66 graphPath 1 [61680, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_5 :
    blocks 66 graphPath 1 [23130, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_6 :
    blocks 66 graphPath 1 [15420, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_7 :
    blocks 66 graphPath 1 [38550, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_8 :
    blocks 66 graphPath 1 [65280, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_9 :
    blocks 66 graphPath 1 [21930, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_10 :
    blocks 66 graphPath 1 [13260, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_11_0 :
    blocks 66 graphPath 0 [0, 39270, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_11_1 :
    blocks 66 graphPath 0 [43690, 39270, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_11_2 :
    blocks 66 graphPath 0 [52428, 39270, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_11_3 :
    blocks 66 graphPath 0 [26214, 39270, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_11_4 :
    blocks 66 graphPath 0 [61680, 39270, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_11_5 :
    blocks 66 graphPath 0 [23130, 39270, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_11_6 :
    blocks 66 graphPath 0 [15420, 39270, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_11_7 :
    blocks 66 graphPath 0 [38550, 39270, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_11_8 :
    blocks 66 graphPath 0 [65280, 39270, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_11_9 :
    blocks 66 graphPath 0 [21930, 39270, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_11_10 :
    blocks 66 graphPath 0 [13260, 39270, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_11_11 :
    blocks 66 graphPath 0 [39270, 39270, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_11_12 :
    blocks 66 graphPath 0 [4080, 39270, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_11_13 :
    blocks 66 graphPath 0 [42330, 39270, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_11_14 :
    blocks 66 graphPath 0 [49980, 39270, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_11_15 :
    blocks 66 graphPath 0 [27030, 39270, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_11 :
    blocks 66 graphPath 1 [39270, 61680, 23130] = true :=
  merge graphPath 0 [39270, 61680, 23130]
    branchGraph_5_4_11_0 branchGraph_5_4_11_1 branchGraph_5_4_11_2 branchGraph_5_4_11_3
    branchGraph_5_4_11_4 branchGraph_5_4_11_5 branchGraph_5_4_11_6 branchGraph_5_4_11_7
    branchGraph_5_4_11_8 branchGraph_5_4_11_9 branchGraph_5_4_11_10 branchGraph_5_4_11_11
    branchGraph_5_4_11_12 branchGraph_5_4_11_13 branchGraph_5_4_11_14 branchGraph_5_4_11_15

private theorem branchGraph_5_4_12 :
    blocks 66 graphPath 1 [4080, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_13 :
    blocks 66 graphPath 1 [42330, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_14 :
    blocks 66 graphPath 1 [49980, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_15_0 :
    blocks 66 graphPath 0 [0, 27030, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_15_1 :
    blocks 66 graphPath 0 [43690, 27030, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_15_2 :
    blocks 66 graphPath 0 [52428, 27030, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_15_3 :
    blocks 66 graphPath 0 [26214, 27030, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_15_4 :
    blocks 66 graphPath 0 [61680, 27030, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_15_5 :
    blocks 66 graphPath 0 [23130, 27030, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_15_6 :
    blocks 66 graphPath 0 [15420, 27030, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_15_7 :
    blocks 66 graphPath 0 [38550, 27030, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_15_8 :
    blocks 66 graphPath 0 [65280, 27030, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_15_9 :
    blocks 66 graphPath 0 [21930, 27030, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_15_10 :
    blocks 66 graphPath 0 [13260, 27030, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_15_11 :
    blocks 66 graphPath 0 [39270, 27030, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_15_12 :
    blocks 66 graphPath 0 [4080, 27030, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_15_13 :
    blocks 66 graphPath 0 [42330, 27030, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_15_14 :
    blocks 66 graphPath 0 [49980, 27030, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_15_15 :
    blocks 66 graphPath 0 [27030, 27030, 61680, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_4_15 :
    blocks 66 graphPath 1 [27030, 61680, 23130] = true :=
  merge graphPath 0 [27030, 61680, 23130]
    branchGraph_5_4_15_0 branchGraph_5_4_15_1 branchGraph_5_4_15_2 branchGraph_5_4_15_3
    branchGraph_5_4_15_4 branchGraph_5_4_15_5 branchGraph_5_4_15_6 branchGraph_5_4_15_7
    branchGraph_5_4_15_8 branchGraph_5_4_15_9 branchGraph_5_4_15_10 branchGraph_5_4_15_11
    branchGraph_5_4_15_12 branchGraph_5_4_15_13 branchGraph_5_4_15_14 branchGraph_5_4_15_15

private theorem branchGraph_5_4 :
    blocks 66 graphPath 2 [61680, 23130] = true :=
  merge graphPath 1 [61680, 23130]
    branchGraph_5_4_0 branchGraph_5_4_1 branchGraph_5_4_2 branchGraph_5_4_3
    branchGraph_5_4_4 branchGraph_5_4_5 branchGraph_5_4_6 branchGraph_5_4_7
    branchGraph_5_4_8 branchGraph_5_4_9 branchGraph_5_4_10 branchGraph_5_4_11
    branchGraph_5_4_12 branchGraph_5_4_13 branchGraph_5_4_14 branchGraph_5_4_15

private theorem branchGraph_5_5_0 :
    blocks 66 graphPath 1 [0, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_1 :
    blocks 66 graphPath 1 [43690, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_2 :
    blocks 66 graphPath 1 [52428, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_3 :
    blocks 66 graphPath 1 [26214, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_4 :
    blocks 66 graphPath 1 [61680, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_5 :
    blocks 66 graphPath 1 [23130, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_6 :
    blocks 66 graphPath 1 [15420, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_7 :
    blocks 66 graphPath 1 [38550, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_8 :
    blocks 66 graphPath 1 [65280, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_9 :
    blocks 66 graphPath 1 [21930, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_10 :
    blocks 66 graphPath 1 [13260, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_11 :
    blocks 66 graphPath 1 [39270, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_12 :
    blocks 66 graphPath 1 [4080, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_13 :
    blocks 66 graphPath 1 [42330, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_14_0 :
    blocks 66 graphPath 0 [0, 49980, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_14_1 :
    blocks 66 graphPath 0 [43690, 49980, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_14_2 :
    blocks 66 graphPath 0 [52428, 49980, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_14_3 :
    blocks 66 graphPath 0 [26214, 49980, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_14_4 :
    blocks 66 graphPath 0 [61680, 49980, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_14_5 :
    blocks 66 graphPath 0 [23130, 49980, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_14_6 :
    blocks 66 graphPath 0 [15420, 49980, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_14_7 :
    blocks 66 graphPath 0 [38550, 49980, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_14_8 :
    blocks 66 graphPath 0 [65280, 49980, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_14_9 :
    blocks 66 graphPath 0 [21930, 49980, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_14_10 :
    blocks 66 graphPath 0 [13260, 49980, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_14_11 :
    blocks 66 graphPath 0 [39270, 49980, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_14_12 :
    blocks 66 graphPath 0 [4080, 49980, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_14_13 :
    blocks 66 graphPath 0 [42330, 49980, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_14_14 :
    blocks 66 graphPath 0 [49980, 49980, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_14_15 :
    blocks 66 graphPath 0 [27030, 49980, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5_14 :
    blocks 66 graphPath 1 [49980, 23130, 23130] = true :=
  merge graphPath 0 [49980, 23130, 23130]
    branchGraph_5_5_14_0 branchGraph_5_5_14_1 branchGraph_5_5_14_2 branchGraph_5_5_14_3
    branchGraph_5_5_14_4 branchGraph_5_5_14_5 branchGraph_5_5_14_6 branchGraph_5_5_14_7
    branchGraph_5_5_14_8 branchGraph_5_5_14_9 branchGraph_5_5_14_10 branchGraph_5_5_14_11
    branchGraph_5_5_14_12 branchGraph_5_5_14_13 branchGraph_5_5_14_14 branchGraph_5_5_14_15

private theorem branchGraph_5_5_15 :
    blocks 66 graphPath 1 [27030, 23130, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_5 :
    blocks 66 graphPath 2 [23130, 23130] = true :=
  merge graphPath 1 [23130, 23130]
    branchGraph_5_5_0 branchGraph_5_5_1 branchGraph_5_5_2 branchGraph_5_5_3
    branchGraph_5_5_4 branchGraph_5_5_5 branchGraph_5_5_6 branchGraph_5_5_7
    branchGraph_5_5_8 branchGraph_5_5_9 branchGraph_5_5_10 branchGraph_5_5_11
    branchGraph_5_5_12 branchGraph_5_5_13 branchGraph_5_5_14 branchGraph_5_5_15

private theorem branchGraph_5_6_0 :
    blocks 66 graphPath 1 [0, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_1 :
    blocks 66 graphPath 1 [43690, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_2 :
    blocks 66 graphPath 1 [52428, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_3 :
    blocks 66 graphPath 1 [26214, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_4 :
    blocks 66 graphPath 1 [61680, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_5 :
    blocks 66 graphPath 1 [23130, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_6 :
    blocks 66 graphPath 1 [15420, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_7 :
    blocks 66 graphPath 1 [38550, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_8 :
    blocks 66 graphPath 1 [65280, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_9 :
    blocks 66 graphPath 1 [21930, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_10_0 :
    blocks 66 graphPath 0 [0, 13260, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_10_1 :
    blocks 66 graphPath 0 [43690, 13260, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_10_2 :
    blocks 66 graphPath 0 [52428, 13260, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_10_3 :
    blocks 66 graphPath 0 [26214, 13260, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_10_4 :
    blocks 66 graphPath 0 [61680, 13260, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_10_5 :
    blocks 66 graphPath 0 [23130, 13260, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_10_6 :
    blocks 66 graphPath 0 [15420, 13260, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_10_7 :
    blocks 66 graphPath 0 [38550, 13260, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_10_8 :
    blocks 66 graphPath 0 [65280, 13260, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_10_9 :
    blocks 66 graphPath 0 [21930, 13260, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_10_10 :
    blocks 66 graphPath 0 [13260, 13260, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_10_11 :
    blocks 66 graphPath 0 [39270, 13260, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_10_12 :
    blocks 66 graphPath 0 [4080, 13260, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_10_13 :
    blocks 66 graphPath 0 [42330, 13260, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_10_14 :
    blocks 66 graphPath 0 [49980, 13260, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_10_15 :
    blocks 66 graphPath 0 [27030, 13260, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_10 :
    blocks 66 graphPath 1 [13260, 15420, 23130] = true :=
  merge graphPath 0 [13260, 15420, 23130]
    branchGraph_5_6_10_0 branchGraph_5_6_10_1 branchGraph_5_6_10_2 branchGraph_5_6_10_3
    branchGraph_5_6_10_4 branchGraph_5_6_10_5 branchGraph_5_6_10_6 branchGraph_5_6_10_7
    branchGraph_5_6_10_8 branchGraph_5_6_10_9 branchGraph_5_6_10_10 branchGraph_5_6_10_11
    branchGraph_5_6_10_12 branchGraph_5_6_10_13 branchGraph_5_6_10_14 branchGraph_5_6_10_15

private theorem branchGraph_5_6_11 :
    blocks 66 graphPath 1 [39270, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_12 :
    blocks 66 graphPath 1 [4080, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_13 :
    blocks 66 graphPath 1 [42330, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_14 :
    blocks 66 graphPath 1 [49980, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6_15 :
    blocks 66 graphPath 1 [27030, 15420, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_6 :
    blocks 66 graphPath 2 [15420, 23130] = true :=
  merge graphPath 1 [15420, 23130]
    branchGraph_5_6_0 branchGraph_5_6_1 branchGraph_5_6_2 branchGraph_5_6_3
    branchGraph_5_6_4 branchGraph_5_6_5 branchGraph_5_6_6 branchGraph_5_6_7
    branchGraph_5_6_8 branchGraph_5_6_9 branchGraph_5_6_10 branchGraph_5_6_11
    branchGraph_5_6_12 branchGraph_5_6_13 branchGraph_5_6_14 branchGraph_5_6_15

private theorem branchGraph_5_7 :
    blocks 66 graphPath 2 [38550, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_8 :
    blocks 66 graphPath 2 [65280, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_0 :
    blocks 66 graphPath 1 [0, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_1 :
    blocks 66 graphPath 1 [43690, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_2 :
    blocks 66 graphPath 1 [52428, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_3 :
    blocks 66 graphPath 1 [26214, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_4 :
    blocks 66 graphPath 1 [61680, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_5 :
    blocks 66 graphPath 1 [23130, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_6 :
    blocks 66 graphPath 1 [15420, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_7 :
    blocks 66 graphPath 1 [38550, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_8 :
    blocks 66 graphPath 1 [65280, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_9 :
    blocks 66 graphPath 1 [21930, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_10_0 :
    blocks 66 graphPath 0 [0, 13260, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_10_1 :
    blocks 66 graphPath 0 [43690, 13260, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_10_2 :
    blocks 66 graphPath 0 [52428, 13260, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_10_3 :
    blocks 66 graphPath 0 [26214, 13260, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_10_4 :
    blocks 66 graphPath 0 [61680, 13260, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_10_5 :
    blocks 66 graphPath 0 [23130, 13260, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_10_6 :
    blocks 66 graphPath 0 [15420, 13260, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_10_7 :
    blocks 66 graphPath 0 [38550, 13260, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_10_8 :
    blocks 66 graphPath 0 [65280, 13260, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_10_9 :
    blocks 66 graphPath 0 [21930, 13260, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_10_10 :
    blocks 66 graphPath 0 [13260, 13260, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_10_11 :
    blocks 66 graphPath 0 [39270, 13260, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_10_12 :
    blocks 66 graphPath 0 [4080, 13260, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_10_13 :
    blocks 66 graphPath 0 [42330, 13260, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_10_14 :
    blocks 66 graphPath 0 [49980, 13260, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_10_15 :
    blocks 66 graphPath 0 [27030, 13260, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_10 :
    blocks 66 graphPath 1 [13260, 21930, 23130] = true :=
  merge graphPath 0 [13260, 21930, 23130]
    branchGraph_5_9_10_0 branchGraph_5_9_10_1 branchGraph_5_9_10_2 branchGraph_5_9_10_3
    branchGraph_5_9_10_4 branchGraph_5_9_10_5 branchGraph_5_9_10_6 branchGraph_5_9_10_7
    branchGraph_5_9_10_8 branchGraph_5_9_10_9 branchGraph_5_9_10_10 branchGraph_5_9_10_11
    branchGraph_5_9_10_12 branchGraph_5_9_10_13 branchGraph_5_9_10_14 branchGraph_5_9_10_15

private theorem branchGraph_5_9_11 :
    blocks 66 graphPath 1 [39270, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_12 :
    blocks 66 graphPath 1 [4080, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_13 :
    blocks 66 graphPath 1 [42330, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_14 :
    blocks 66 graphPath 1 [49980, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9_15 :
    blocks 66 graphPath 1 [27030, 21930, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_9 :
    blocks 66 graphPath 2 [21930, 23130] = true :=
  merge graphPath 1 [21930, 23130]
    branchGraph_5_9_0 branchGraph_5_9_1 branchGraph_5_9_2 branchGraph_5_9_3
    branchGraph_5_9_4 branchGraph_5_9_5 branchGraph_5_9_6 branchGraph_5_9_7
    branchGraph_5_9_8 branchGraph_5_9_9 branchGraph_5_9_10 branchGraph_5_9_11
    branchGraph_5_9_12 branchGraph_5_9_13 branchGraph_5_9_14 branchGraph_5_9_15

private theorem branchGraph_5_10_0 :
    blocks 66 graphPath 1 [0, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_1 :
    blocks 66 graphPath 1 [43690, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_2 :
    blocks 66 graphPath 1 [52428, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_3 :
    blocks 66 graphPath 1 [26214, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_4 :
    blocks 66 graphPath 1 [61680, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_5 :
    blocks 66 graphPath 1 [23130, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_6_0 :
    blocks 66 graphPath 0 [0, 15420, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_6_1 :
    blocks 66 graphPath 0 [43690, 15420, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_6_2 :
    blocks 66 graphPath 0 [52428, 15420, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_6_3 :
    blocks 66 graphPath 0 [26214, 15420, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_6_4 :
    blocks 66 graphPath 0 [61680, 15420, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_6_5 :
    blocks 66 graphPath 0 [23130, 15420, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_6_6 :
    blocks 66 graphPath 0 [15420, 15420, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_6_7 :
    blocks 66 graphPath 0 [38550, 15420, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_6_8 :
    blocks 66 graphPath 0 [65280, 15420, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_6_9 :
    blocks 66 graphPath 0 [21930, 15420, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_6_10 :
    blocks 66 graphPath 0 [13260, 15420, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_6_11 :
    blocks 66 graphPath 0 [39270, 15420, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_6_12 :
    blocks 66 graphPath 0 [4080, 15420, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_6_13 :
    blocks 66 graphPath 0 [42330, 15420, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_6_14 :
    blocks 66 graphPath 0 [49980, 15420, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_6_15 :
    blocks 66 graphPath 0 [27030, 15420, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_6 :
    blocks 66 graphPath 1 [15420, 13260, 23130] = true :=
  merge graphPath 0 [15420, 13260, 23130]
    branchGraph_5_10_6_0 branchGraph_5_10_6_1 branchGraph_5_10_6_2 branchGraph_5_10_6_3
    branchGraph_5_10_6_4 branchGraph_5_10_6_5 branchGraph_5_10_6_6 branchGraph_5_10_6_7
    branchGraph_5_10_6_8 branchGraph_5_10_6_9 branchGraph_5_10_6_10 branchGraph_5_10_6_11
    branchGraph_5_10_6_12 branchGraph_5_10_6_13 branchGraph_5_10_6_14 branchGraph_5_10_6_15

private theorem branchGraph_5_10_7 :
    blocks 66 graphPath 1 [38550, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_8 :
    blocks 66 graphPath 1 [65280, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_9_0 :
    blocks 66 graphPath 0 [0, 21930, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_9_1 :
    blocks 66 graphPath 0 [43690, 21930, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_9_2 :
    blocks 66 graphPath 0 [52428, 21930, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_9_3 :
    blocks 66 graphPath 0 [26214, 21930, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_9_4 :
    blocks 66 graphPath 0 [61680, 21930, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_9_5 :
    blocks 66 graphPath 0 [23130, 21930, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_9_6 :
    blocks 66 graphPath 0 [15420, 21930, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_9_7 :
    blocks 66 graphPath 0 [38550, 21930, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_9_8 :
    blocks 66 graphPath 0 [65280, 21930, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_9_9 :
    blocks 66 graphPath 0 [21930, 21930, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_9_10 :
    blocks 66 graphPath 0 [13260, 21930, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_9_11 :
    blocks 66 graphPath 0 [39270, 21930, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_9_12 :
    blocks 66 graphPath 0 [4080, 21930, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_9_13 :
    blocks 66 graphPath 0 [42330, 21930, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_9_14 :
    blocks 66 graphPath 0 [49980, 21930, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_9_15 :
    blocks 66 graphPath 0 [27030, 21930, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_9 :
    blocks 66 graphPath 1 [21930, 13260, 23130] = true :=
  merge graphPath 0 [21930, 13260, 23130]
    branchGraph_5_10_9_0 branchGraph_5_10_9_1 branchGraph_5_10_9_2 branchGraph_5_10_9_3
    branchGraph_5_10_9_4 branchGraph_5_10_9_5 branchGraph_5_10_9_6 branchGraph_5_10_9_7
    branchGraph_5_10_9_8 branchGraph_5_10_9_9 branchGraph_5_10_9_10 branchGraph_5_10_9_11
    branchGraph_5_10_9_12 branchGraph_5_10_9_13 branchGraph_5_10_9_14 branchGraph_5_10_9_15

private theorem branchGraph_5_10_10 :
    blocks 66 graphPath 1 [13260, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_11 :
    blocks 66 graphPath 1 [39270, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_12 :
    blocks 66 graphPath 1 [4080, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_13 :
    blocks 66 graphPath 1 [42330, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_14 :
    blocks 66 graphPath 1 [49980, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10_15 :
    blocks 66 graphPath 1 [27030, 13260, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_10 :
    blocks 66 graphPath 2 [13260, 23130] = true :=
  merge graphPath 1 [13260, 23130]
    branchGraph_5_10_0 branchGraph_5_10_1 branchGraph_5_10_2 branchGraph_5_10_3
    branchGraph_5_10_4 branchGraph_5_10_5 branchGraph_5_10_6 branchGraph_5_10_7
    branchGraph_5_10_8 branchGraph_5_10_9 branchGraph_5_10_10 branchGraph_5_10_11
    branchGraph_5_10_12 branchGraph_5_10_13 branchGraph_5_10_14 branchGraph_5_10_15

private theorem branchGraph_5_11_0 :
    blocks 66 graphPath 1 [0, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_1 :
    blocks 66 graphPath 1 [43690, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_2 :
    blocks 66 graphPath 1 [52428, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_3 :
    blocks 66 graphPath 1 [26214, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_4_0 :
    blocks 66 graphPath 0 [0, 61680, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_4_1 :
    blocks 66 graphPath 0 [43690, 61680, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_4_2 :
    blocks 66 graphPath 0 [52428, 61680, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_4_3 :
    blocks 66 graphPath 0 [26214, 61680, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_4_4 :
    blocks 66 graphPath 0 [61680, 61680, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_4_5 :
    blocks 66 graphPath 0 [23130, 61680, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_4_6 :
    blocks 66 graphPath 0 [15420, 61680, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_4_7 :
    blocks 66 graphPath 0 [38550, 61680, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_4_8 :
    blocks 66 graphPath 0 [65280, 61680, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_4_9 :
    blocks 66 graphPath 0 [21930, 61680, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_4_10 :
    blocks 66 graphPath 0 [13260, 61680, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_4_11 :
    blocks 66 graphPath 0 [39270, 61680, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_4_12 :
    blocks 66 graphPath 0 [4080, 61680, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_4_13 :
    blocks 66 graphPath 0 [42330, 61680, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_4_14 :
    blocks 66 graphPath 0 [49980, 61680, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_4_15 :
    blocks 66 graphPath 0 [27030, 61680, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_4 :
    blocks 66 graphPath 1 [61680, 39270, 23130] = true :=
  merge graphPath 0 [61680, 39270, 23130]
    branchGraph_5_11_4_0 branchGraph_5_11_4_1 branchGraph_5_11_4_2 branchGraph_5_11_4_3
    branchGraph_5_11_4_4 branchGraph_5_11_4_5 branchGraph_5_11_4_6 branchGraph_5_11_4_7
    branchGraph_5_11_4_8 branchGraph_5_11_4_9 branchGraph_5_11_4_10 branchGraph_5_11_4_11
    branchGraph_5_11_4_12 branchGraph_5_11_4_13 branchGraph_5_11_4_14 branchGraph_5_11_4_15

private theorem branchGraph_5_11_5 :
    blocks 66 graphPath 1 [23130, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_6 :
    blocks 66 graphPath 1 [15420, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_7 :
    blocks 66 graphPath 1 [38550, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_8 :
    blocks 66 graphPath 1 [65280, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_9 :
    blocks 66 graphPath 1 [21930, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_10 :
    blocks 66 graphPath 1 [13260, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_11 :
    blocks 66 graphPath 1 [39270, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_12 :
    blocks 66 graphPath 1 [4080, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_13 :
    blocks 66 graphPath 1 [42330, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_14 :
    blocks 66 graphPath 1 [49980, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_15_0 :
    blocks 66 graphPath 0 [0, 27030, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_15_1 :
    blocks 66 graphPath 0 [43690, 27030, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_15_2 :
    blocks 66 graphPath 0 [52428, 27030, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_15_3 :
    blocks 66 graphPath 0 [26214, 27030, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_15_4 :
    blocks 66 graphPath 0 [61680, 27030, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_15_5 :
    blocks 66 graphPath 0 [23130, 27030, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_15_6 :
    blocks 66 graphPath 0 [15420, 27030, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_15_7 :
    blocks 66 graphPath 0 [38550, 27030, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_15_8 :
    blocks 66 graphPath 0 [65280, 27030, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_15_9 :
    blocks 66 graphPath 0 [21930, 27030, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_15_10 :
    blocks 66 graphPath 0 [13260, 27030, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_15_11 :
    blocks 66 graphPath 0 [39270, 27030, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_15_12 :
    blocks 66 graphPath 0 [4080, 27030, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_15_13 :
    blocks 66 graphPath 0 [42330, 27030, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_15_14 :
    blocks 66 graphPath 0 [49980, 27030, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_15_15 :
    blocks 66 graphPath 0 [27030, 27030, 39270, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_11_15 :
    blocks 66 graphPath 1 [27030, 39270, 23130] = true :=
  merge graphPath 0 [27030, 39270, 23130]
    branchGraph_5_11_15_0 branchGraph_5_11_15_1 branchGraph_5_11_15_2 branchGraph_5_11_15_3
    branchGraph_5_11_15_4 branchGraph_5_11_15_5 branchGraph_5_11_15_6 branchGraph_5_11_15_7
    branchGraph_5_11_15_8 branchGraph_5_11_15_9 branchGraph_5_11_15_10 branchGraph_5_11_15_11
    branchGraph_5_11_15_12 branchGraph_5_11_15_13 branchGraph_5_11_15_14 branchGraph_5_11_15_15

private theorem branchGraph_5_11 :
    blocks 66 graphPath 2 [39270, 23130] = true :=
  merge graphPath 1 [39270, 23130]
    branchGraph_5_11_0 branchGraph_5_11_1 branchGraph_5_11_2 branchGraph_5_11_3
    branchGraph_5_11_4 branchGraph_5_11_5 branchGraph_5_11_6 branchGraph_5_11_7
    branchGraph_5_11_8 branchGraph_5_11_9 branchGraph_5_11_10 branchGraph_5_11_11
    branchGraph_5_11_12 branchGraph_5_11_13 branchGraph_5_11_14 branchGraph_5_11_15

private theorem branchGraph_5_12_0 :
    blocks 66 graphPath 1 [0, 4080, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_12_1 :
    blocks 66 graphPath 1 [43690, 4080, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_12_2 :
    blocks 66 graphPath 1 [52428, 4080, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_12_3 :
    blocks 66 graphPath 1 [26214, 4080, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_12_4 :
    blocks 66 graphPath 1 [61680, 4080, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_12_5 :
    blocks 66 graphPath 1 [23130, 4080, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_12_6 :
    blocks 66 graphPath 1 [15420, 4080, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_12_7 :
    blocks 66 graphPath 1 [38550, 4080, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_12_8 :
    blocks 66 graphPath 1 [65280, 4080, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_12_9 :
    blocks 66 graphPath 1 [21930, 4080, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_12_10 :
    blocks 66 graphPath 1 [13260, 4080, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_12_11 :
    blocks 66 graphPath 1 [39270, 4080, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_12_12 :
    blocks 66 graphPath 1 [4080, 4080, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_12_13 :
    blocks 66 graphPath 1 [42330, 4080, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_12_14 :
    blocks 66 graphPath 1 [49980, 4080, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_12_15 :
    blocks 66 graphPath 1 [27030, 4080, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_12 :
    blocks 66 graphPath 2 [4080, 23130] = true :=
  merge graphPath 1 [4080, 23130]
    branchGraph_5_12_0 branchGraph_5_12_1 branchGraph_5_12_2 branchGraph_5_12_3
    branchGraph_5_12_4 branchGraph_5_12_5 branchGraph_5_12_6 branchGraph_5_12_7
    branchGraph_5_12_8 branchGraph_5_12_9 branchGraph_5_12_10 branchGraph_5_12_11
    branchGraph_5_12_12 branchGraph_5_12_13 branchGraph_5_12_14 branchGraph_5_12_15

private theorem branchGraph_5_13_0 :
    blocks 66 graphPath 1 [0, 42330, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_13_1 :
    blocks 66 graphPath 1 [43690, 42330, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_13_2 :
    blocks 66 graphPath 1 [52428, 42330, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_13_3 :
    blocks 66 graphPath 1 [26214, 42330, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_13_4 :
    blocks 66 graphPath 1 [61680, 42330, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_13_5 :
    blocks 66 graphPath 1 [23130, 42330, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_13_6 :
    blocks 66 graphPath 1 [15420, 42330, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_13_7 :
    blocks 66 graphPath 1 [38550, 42330, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_13_8 :
    blocks 66 graphPath 1 [65280, 42330, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_13_9 :
    blocks 66 graphPath 1 [21930, 42330, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_13_10 :
    blocks 66 graphPath 1 [13260, 42330, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_13_11 :
    blocks 66 graphPath 1 [39270, 42330, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_13_12 :
    blocks 66 graphPath 1 [4080, 42330, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_13_13 :
    blocks 66 graphPath 1 [42330, 42330, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_13_14 :
    blocks 66 graphPath 1 [49980, 42330, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_13_15 :
    blocks 66 graphPath 1 [27030, 42330, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_13 :
    blocks 66 graphPath 2 [42330, 23130] = true :=
  merge graphPath 1 [42330, 23130]
    branchGraph_5_13_0 branchGraph_5_13_1 branchGraph_5_13_2 branchGraph_5_13_3
    branchGraph_5_13_4 branchGraph_5_13_5 branchGraph_5_13_6 branchGraph_5_13_7
    branchGraph_5_13_8 branchGraph_5_13_9 branchGraph_5_13_10 branchGraph_5_13_11
    branchGraph_5_13_12 branchGraph_5_13_13 branchGraph_5_13_14 branchGraph_5_13_15

private theorem branchGraph_5_14_0 :
    blocks 66 graphPath 1 [0, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_1 :
    blocks 66 graphPath 1 [43690, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_2 :
    blocks 66 graphPath 1 [52428, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_3 :
    blocks 66 graphPath 1 [26214, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_4 :
    blocks 66 graphPath 1 [61680, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_5_0 :
    blocks 66 graphPath 0 [0, 23130, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_5_1 :
    blocks 66 graphPath 0 [43690, 23130, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_5_2 :
    blocks 66 graphPath 0 [52428, 23130, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_5_3 :
    blocks 66 graphPath 0 [26214, 23130, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_5_4 :
    blocks 66 graphPath 0 [61680, 23130, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_5_5 :
    blocks 66 graphPath 0 [23130, 23130, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_5_6 :
    blocks 66 graphPath 0 [15420, 23130, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_5_7 :
    blocks 66 graphPath 0 [38550, 23130, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_5_8 :
    blocks 66 graphPath 0 [65280, 23130, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_5_9 :
    blocks 66 graphPath 0 [21930, 23130, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_5_10 :
    blocks 66 graphPath 0 [13260, 23130, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_5_11 :
    blocks 66 graphPath 0 [39270, 23130, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_5_12 :
    blocks 66 graphPath 0 [4080, 23130, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_5_13 :
    blocks 66 graphPath 0 [42330, 23130, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_5_14 :
    blocks 66 graphPath 0 [49980, 23130, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_5_15 :
    blocks 66 graphPath 0 [27030, 23130, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_5 :
    blocks 66 graphPath 1 [23130, 49980, 23130] = true :=
  merge graphPath 0 [23130, 49980, 23130]
    branchGraph_5_14_5_0 branchGraph_5_14_5_1 branchGraph_5_14_5_2 branchGraph_5_14_5_3
    branchGraph_5_14_5_4 branchGraph_5_14_5_5 branchGraph_5_14_5_6 branchGraph_5_14_5_7
    branchGraph_5_14_5_8 branchGraph_5_14_5_9 branchGraph_5_14_5_10 branchGraph_5_14_5_11
    branchGraph_5_14_5_12 branchGraph_5_14_5_13 branchGraph_5_14_5_14 branchGraph_5_14_5_15

private theorem branchGraph_5_14_6 :
    blocks 66 graphPath 1 [15420, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_7 :
    blocks 66 graphPath 1 [38550, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_8 :
    blocks 66 graphPath 1 [65280, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_9 :
    blocks 66 graphPath 1 [21930, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_10_0 :
    blocks 66 graphPath 0 [0, 13260, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_10_1 :
    blocks 66 graphPath 0 [43690, 13260, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_10_2 :
    blocks 66 graphPath 0 [52428, 13260, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_10_3 :
    blocks 66 graphPath 0 [26214, 13260, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_10_4 :
    blocks 66 graphPath 0 [61680, 13260, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_10_5 :
    blocks 66 graphPath 0 [23130, 13260, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_10_6 :
    blocks 66 graphPath 0 [15420, 13260, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_10_7 :
    blocks 66 graphPath 0 [38550, 13260, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_10_8 :
    blocks 66 graphPath 0 [65280, 13260, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_10_9 :
    blocks 66 graphPath 0 [21930, 13260, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_10_10 :
    blocks 66 graphPath 0 [13260, 13260, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_10_11 :
    blocks 66 graphPath 0 [39270, 13260, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_10_12 :
    blocks 66 graphPath 0 [4080, 13260, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_10_13 :
    blocks 66 graphPath 0 [42330, 13260, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_10_14 :
    blocks 66 graphPath 0 [49980, 13260, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_10_15 :
    blocks 66 graphPath 0 [27030, 13260, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_10 :
    blocks 66 graphPath 1 [13260, 49980, 23130] = true :=
  merge graphPath 0 [13260, 49980, 23130]
    branchGraph_5_14_10_0 branchGraph_5_14_10_1 branchGraph_5_14_10_2 branchGraph_5_14_10_3
    branchGraph_5_14_10_4 branchGraph_5_14_10_5 branchGraph_5_14_10_6 branchGraph_5_14_10_7
    branchGraph_5_14_10_8 branchGraph_5_14_10_9 branchGraph_5_14_10_10 branchGraph_5_14_10_11
    branchGraph_5_14_10_12 branchGraph_5_14_10_13 branchGraph_5_14_10_14 branchGraph_5_14_10_15

private theorem branchGraph_5_14_11 :
    blocks 66 graphPath 1 [39270, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_12 :
    blocks 66 graphPath 1 [4080, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_13 :
    blocks 66 graphPath 1 [42330, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_14 :
    blocks 66 graphPath 1 [49980, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_15_0 :
    blocks 66 graphPath 0 [0, 27030, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_15_1 :
    blocks 66 graphPath 0 [43690, 27030, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_15_2 :
    blocks 66 graphPath 0 [52428, 27030, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_15_3 :
    blocks 66 graphPath 0 [26214, 27030, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_15_4 :
    blocks 66 graphPath 0 [61680, 27030, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_15_5 :
    blocks 66 graphPath 0 [23130, 27030, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_15_6 :
    blocks 66 graphPath 0 [15420, 27030, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_15_7 :
    blocks 66 graphPath 0 [38550, 27030, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_15_8 :
    blocks 66 graphPath 0 [65280, 27030, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_15_9 :
    blocks 66 graphPath 0 [21930, 27030, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_15_10 :
    blocks 66 graphPath 0 [13260, 27030, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_15_11 :
    blocks 66 graphPath 0 [39270, 27030, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_15_12 :
    blocks 66 graphPath 0 [4080, 27030, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_15_13 :
    blocks 66 graphPath 0 [42330, 27030, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_15_14 :
    blocks 66 graphPath 0 [49980, 27030, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_15_15 :
    blocks 66 graphPath 0 [27030, 27030, 49980, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_14_15 :
    blocks 66 graphPath 1 [27030, 49980, 23130] = true :=
  merge graphPath 0 [27030, 49980, 23130]
    branchGraph_5_14_15_0 branchGraph_5_14_15_1 branchGraph_5_14_15_2 branchGraph_5_14_15_3
    branchGraph_5_14_15_4 branchGraph_5_14_15_5 branchGraph_5_14_15_6 branchGraph_5_14_15_7
    branchGraph_5_14_15_8 branchGraph_5_14_15_9 branchGraph_5_14_15_10 branchGraph_5_14_15_11
    branchGraph_5_14_15_12 branchGraph_5_14_15_13 branchGraph_5_14_15_14 branchGraph_5_14_15_15

private theorem branchGraph_5_14 :
    blocks 66 graphPath 2 [49980, 23130] = true :=
  merge graphPath 1 [49980, 23130]
    branchGraph_5_14_0 branchGraph_5_14_1 branchGraph_5_14_2 branchGraph_5_14_3
    branchGraph_5_14_4 branchGraph_5_14_5 branchGraph_5_14_6 branchGraph_5_14_7
    branchGraph_5_14_8 branchGraph_5_14_9 branchGraph_5_14_10 branchGraph_5_14_11
    branchGraph_5_14_12 branchGraph_5_14_13 branchGraph_5_14_14 branchGraph_5_14_15

private theorem branchGraph_5_15_0 :
    blocks 66 graphPath 1 [0, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_1 :
    blocks 66 graphPath 1 [43690, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_2 :
    blocks 66 graphPath 1 [52428, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_3 :
    blocks 66 graphPath 1 [26214, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_4_0 :
    blocks 66 graphPath 0 [0, 61680, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_4_1 :
    blocks 66 graphPath 0 [43690, 61680, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_4_2 :
    blocks 66 graphPath 0 [52428, 61680, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_4_3 :
    blocks 66 graphPath 0 [26214, 61680, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_4_4 :
    blocks 66 graphPath 0 [61680, 61680, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_4_5 :
    blocks 66 graphPath 0 [23130, 61680, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_4_6 :
    blocks 66 graphPath 0 [15420, 61680, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_4_7 :
    blocks 66 graphPath 0 [38550, 61680, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_4_8 :
    blocks 66 graphPath 0 [65280, 61680, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_4_9 :
    blocks 66 graphPath 0 [21930, 61680, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_4_10 :
    blocks 66 graphPath 0 [13260, 61680, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_4_11 :
    blocks 66 graphPath 0 [39270, 61680, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_4_12 :
    blocks 66 graphPath 0 [4080, 61680, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_4_13 :
    blocks 66 graphPath 0 [42330, 61680, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_4_14 :
    blocks 66 graphPath 0 [49980, 61680, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_4_15 :
    blocks 66 graphPath 0 [27030, 61680, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_4 :
    blocks 66 graphPath 1 [61680, 27030, 23130] = true :=
  merge graphPath 0 [61680, 27030, 23130]
    branchGraph_5_15_4_0 branchGraph_5_15_4_1 branchGraph_5_15_4_2 branchGraph_5_15_4_3
    branchGraph_5_15_4_4 branchGraph_5_15_4_5 branchGraph_5_15_4_6 branchGraph_5_15_4_7
    branchGraph_5_15_4_8 branchGraph_5_15_4_9 branchGraph_5_15_4_10 branchGraph_5_15_4_11
    branchGraph_5_15_4_12 branchGraph_5_15_4_13 branchGraph_5_15_4_14 branchGraph_5_15_4_15

private theorem branchGraph_5_15_5 :
    blocks 66 graphPath 1 [23130, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_6 :
    blocks 66 graphPath 1 [15420, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_7 :
    blocks 66 graphPath 1 [38550, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_8 :
    blocks 66 graphPath 1 [65280, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_9 :
    blocks 66 graphPath 1 [21930, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_10 :
    blocks 66 graphPath 1 [13260, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_11_0 :
    blocks 66 graphPath 0 [0, 39270, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_11_1 :
    blocks 66 graphPath 0 [43690, 39270, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_11_2 :
    blocks 66 graphPath 0 [52428, 39270, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_11_3 :
    blocks 66 graphPath 0 [26214, 39270, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_11_4 :
    blocks 66 graphPath 0 [61680, 39270, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_11_5 :
    blocks 66 graphPath 0 [23130, 39270, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_11_6 :
    blocks 66 graphPath 0 [15420, 39270, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_11_7 :
    blocks 66 graphPath 0 [38550, 39270, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_11_8 :
    blocks 66 graphPath 0 [65280, 39270, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_11_9 :
    blocks 66 graphPath 0 [21930, 39270, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_11_10 :
    blocks 66 graphPath 0 [13260, 39270, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_11_11 :
    blocks 66 graphPath 0 [39270, 39270, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_11_12 :
    blocks 66 graphPath 0 [4080, 39270, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_11_13 :
    blocks 66 graphPath 0 [42330, 39270, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_11_14 :
    blocks 66 graphPath 0 [49980, 39270, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_11_15 :
    blocks 66 graphPath 0 [27030, 39270, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_11 :
    blocks 66 graphPath 1 [39270, 27030, 23130] = true :=
  merge graphPath 0 [39270, 27030, 23130]
    branchGraph_5_15_11_0 branchGraph_5_15_11_1 branchGraph_5_15_11_2 branchGraph_5_15_11_3
    branchGraph_5_15_11_4 branchGraph_5_15_11_5 branchGraph_5_15_11_6 branchGraph_5_15_11_7
    branchGraph_5_15_11_8 branchGraph_5_15_11_9 branchGraph_5_15_11_10 branchGraph_5_15_11_11
    branchGraph_5_15_11_12 branchGraph_5_15_11_13 branchGraph_5_15_11_14 branchGraph_5_15_11_15

private theorem branchGraph_5_15_12 :
    blocks 66 graphPath 1 [4080, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_13 :
    blocks 66 graphPath 1 [42330, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_14 :
    blocks 66 graphPath 1 [49980, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15_15 :
    blocks 66 graphPath 1 [27030, 27030, 23130] = true :=
  by kernel_check_true

private theorem branchGraph_5_15 :
    blocks 66 graphPath 2 [27030, 23130] = true :=
  merge graphPath 1 [27030, 23130]
    branchGraph_5_15_0 branchGraph_5_15_1 branchGraph_5_15_2 branchGraph_5_15_3
    branchGraph_5_15_4 branchGraph_5_15_5 branchGraph_5_15_6 branchGraph_5_15_7
    branchGraph_5_15_8 branchGraph_5_15_9 branchGraph_5_15_10 branchGraph_5_15_11
    branchGraph_5_15_12 branchGraph_5_15_13 branchGraph_5_15_14 branchGraph_5_15_15

theorem branchGraph_5 :
    blocks 66 graphPath 3 [23130] = true :=
  merge graphPath 2 [23130]
    branchGraph_5_0 branchGraph_5_1 branchGraph_5_2 branchGraph_5_3
    branchGraph_5_4 branchGraph_5_5 branchGraph_5_6 branchGraph_5_7
    branchGraph_5_8 branchGraph_5_9 branchGraph_5_10 branchGraph_5_11
    branchGraph_5_12 branchGraph_5_13 branchGraph_5_14 branchGraph_5_15

end Levine.RankSeven.Two.Full
