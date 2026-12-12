import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchGraph_10_0 :
    blocks 66 graphPath 2 [0, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_1_0 :
    blocks 66 graphPath 1 [0, 43690, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_1_1 :
    blocks 66 graphPath 1 [43690, 43690, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_1_2 :
    blocks 66 graphPath 1 [52428, 43690, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_1_3 :
    blocks 66 graphPath 1 [26214, 43690, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_1_4 :
    blocks 66 graphPath 1 [61680, 43690, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_1_5 :
    blocks 66 graphPath 1 [23130, 43690, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_1_6 :
    blocks 66 graphPath 1 [15420, 43690, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_1_7 :
    blocks 66 graphPath 1 [38550, 43690, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_1_8 :
    blocks 66 graphPath 1 [65280, 43690, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_1_9 :
    blocks 66 graphPath 1 [21930, 43690, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_1_10 :
    blocks 66 graphPath 1 [13260, 43690, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_1_11 :
    blocks 66 graphPath 1 [39270, 43690, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_1_12 :
    blocks 66 graphPath 1 [4080, 43690, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_1_13 :
    blocks 66 graphPath 1 [42330, 43690, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_1_14 :
    blocks 66 graphPath 1 [49980, 43690, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_1_15 :
    blocks 66 graphPath 1 [27030, 43690, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_1 :
    blocks 66 graphPath 2 [43690, 13260] = true :=
  merge graphPath 1 [43690, 13260]
    branchGraph_10_1_0 branchGraph_10_1_1 branchGraph_10_1_2 branchGraph_10_1_3
    branchGraph_10_1_4 branchGraph_10_1_5 branchGraph_10_1_6 branchGraph_10_1_7
    branchGraph_10_1_8 branchGraph_10_1_9 branchGraph_10_1_10 branchGraph_10_1_11
    branchGraph_10_1_12 branchGraph_10_1_13 branchGraph_10_1_14 branchGraph_10_1_15

private theorem branchGraph_10_2_0 :
    blocks 66 graphPath 1 [0, 52428, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_2_1 :
    blocks 66 graphPath 1 [43690, 52428, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_2_2 :
    blocks 66 graphPath 1 [52428, 52428, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_2_3 :
    blocks 66 graphPath 1 [26214, 52428, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_2_4 :
    blocks 66 graphPath 1 [61680, 52428, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_2_5 :
    blocks 66 graphPath 1 [23130, 52428, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_2_6 :
    blocks 66 graphPath 1 [15420, 52428, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_2_7 :
    blocks 66 graphPath 1 [38550, 52428, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_2_8 :
    blocks 66 graphPath 1 [65280, 52428, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_2_9 :
    blocks 66 graphPath 1 [21930, 52428, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_2_10 :
    blocks 66 graphPath 1 [13260, 52428, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_2_11 :
    blocks 66 graphPath 1 [39270, 52428, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_2_12 :
    blocks 66 graphPath 1 [4080, 52428, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_2_13 :
    blocks 66 graphPath 1 [42330, 52428, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_2_14 :
    blocks 66 graphPath 1 [49980, 52428, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_2_15 :
    blocks 66 graphPath 1 [27030, 52428, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_2 :
    blocks 66 graphPath 2 [52428, 13260] = true :=
  merge graphPath 1 [52428, 13260]
    branchGraph_10_2_0 branchGraph_10_2_1 branchGraph_10_2_2 branchGraph_10_2_3
    branchGraph_10_2_4 branchGraph_10_2_5 branchGraph_10_2_6 branchGraph_10_2_7
    branchGraph_10_2_8 branchGraph_10_2_9 branchGraph_10_2_10 branchGraph_10_2_11
    branchGraph_10_2_12 branchGraph_10_2_13 branchGraph_10_2_14 branchGraph_10_2_15

private theorem branchGraph_10_3 :
    blocks 66 graphPath 2 [26214, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_0 :
    blocks 66 graphPath 1 [0, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_1 :
    blocks 66 graphPath 1 [43690, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_2 :
    blocks 66 graphPath 1 [52428, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_3 :
    blocks 66 graphPath 1 [26214, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_4 :
    blocks 66 graphPath 1 [61680, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_5 :
    blocks 66 graphPath 1 [23130, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_6 :
    blocks 66 graphPath 1 [15420, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_7 :
    blocks 66 graphPath 1 [38550, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_8 :
    blocks 66 graphPath 1 [65280, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_9 :
    blocks 66 graphPath 1 [21930, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_10 :
    blocks 66 graphPath 1 [13260, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_11_0 :
    blocks 66 graphPath 0 [0, 39270, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_11_1 :
    blocks 66 graphPath 0 [43690, 39270, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_11_2 :
    blocks 66 graphPath 0 [52428, 39270, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_11_3 :
    blocks 66 graphPath 0 [26214, 39270, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_11_4 :
    blocks 66 graphPath 0 [61680, 39270, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_11_5 :
    blocks 66 graphPath 0 [23130, 39270, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_11_6 :
    blocks 66 graphPath 0 [15420, 39270, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_11_7 :
    blocks 66 graphPath 0 [38550, 39270, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_11_8 :
    blocks 66 graphPath 0 [65280, 39270, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_11_9 :
    blocks 66 graphPath 0 [21930, 39270, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_11_10 :
    blocks 66 graphPath 0 [13260, 39270, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_11_11 :
    blocks 66 graphPath 0 [39270, 39270, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_11_12 :
    blocks 66 graphPath 0 [4080, 39270, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_11_13 :
    blocks 66 graphPath 0 [42330, 39270, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_11_14 :
    blocks 66 graphPath 0 [49980, 39270, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_11_15 :
    blocks 66 graphPath 0 [27030, 39270, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_11 :
    blocks 66 graphPath 1 [39270, 61680, 13260] = true :=
  merge graphPath 0 [39270, 61680, 13260]
    branchGraph_10_4_11_0 branchGraph_10_4_11_1 branchGraph_10_4_11_2 branchGraph_10_4_11_3
    branchGraph_10_4_11_4 branchGraph_10_4_11_5 branchGraph_10_4_11_6 branchGraph_10_4_11_7
    branchGraph_10_4_11_8 branchGraph_10_4_11_9 branchGraph_10_4_11_10 branchGraph_10_4_11_11
    branchGraph_10_4_11_12 branchGraph_10_4_11_13 branchGraph_10_4_11_14 branchGraph_10_4_11_15

private theorem branchGraph_10_4_12 :
    blocks 66 graphPath 1 [4080, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_13 :
    blocks 66 graphPath 1 [42330, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_14 :
    blocks 66 graphPath 1 [49980, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_15_0 :
    blocks 66 graphPath 0 [0, 27030, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_15_1 :
    blocks 66 graphPath 0 [43690, 27030, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_15_2 :
    blocks 66 graphPath 0 [52428, 27030, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_15_3 :
    blocks 66 graphPath 0 [26214, 27030, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_15_4 :
    blocks 66 graphPath 0 [61680, 27030, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_15_5 :
    blocks 66 graphPath 0 [23130, 27030, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_15_6 :
    blocks 66 graphPath 0 [15420, 27030, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_15_7 :
    blocks 66 graphPath 0 [38550, 27030, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_15_8 :
    blocks 66 graphPath 0 [65280, 27030, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_15_9 :
    blocks 66 graphPath 0 [21930, 27030, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_15_10 :
    blocks 66 graphPath 0 [13260, 27030, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_15_11 :
    blocks 66 graphPath 0 [39270, 27030, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_15_12 :
    blocks 66 graphPath 0 [4080, 27030, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_15_13 :
    blocks 66 graphPath 0 [42330, 27030, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_15_14 :
    blocks 66 graphPath 0 [49980, 27030, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_15_15 :
    blocks 66 graphPath 0 [27030, 27030, 61680, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_4_15 :
    blocks 66 graphPath 1 [27030, 61680, 13260] = true :=
  merge graphPath 0 [27030, 61680, 13260]
    branchGraph_10_4_15_0 branchGraph_10_4_15_1 branchGraph_10_4_15_2 branchGraph_10_4_15_3
    branchGraph_10_4_15_4 branchGraph_10_4_15_5 branchGraph_10_4_15_6 branchGraph_10_4_15_7
    branchGraph_10_4_15_8 branchGraph_10_4_15_9 branchGraph_10_4_15_10 branchGraph_10_4_15_11
    branchGraph_10_4_15_12 branchGraph_10_4_15_13 branchGraph_10_4_15_14 branchGraph_10_4_15_15

private theorem branchGraph_10_4 :
    blocks 66 graphPath 2 [61680, 13260] = true :=
  merge graphPath 1 [61680, 13260]
    branchGraph_10_4_0 branchGraph_10_4_1 branchGraph_10_4_2 branchGraph_10_4_3
    branchGraph_10_4_4 branchGraph_10_4_5 branchGraph_10_4_6 branchGraph_10_4_7
    branchGraph_10_4_8 branchGraph_10_4_9 branchGraph_10_4_10 branchGraph_10_4_11
    branchGraph_10_4_12 branchGraph_10_4_13 branchGraph_10_4_14 branchGraph_10_4_15

private theorem branchGraph_10_5_0 :
    blocks 66 graphPath 1 [0, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_1 :
    blocks 66 graphPath 1 [43690, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_2 :
    blocks 66 graphPath 1 [52428, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_3 :
    blocks 66 graphPath 1 [26214, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_4 :
    blocks 66 graphPath 1 [61680, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_5 :
    blocks 66 graphPath 1 [23130, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_6_0 :
    blocks 66 graphPath 0 [0, 15420, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_6_1 :
    blocks 66 graphPath 0 [43690, 15420, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_6_2 :
    blocks 66 graphPath 0 [52428, 15420, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_6_3 :
    blocks 66 graphPath 0 [26214, 15420, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_6_4 :
    blocks 66 graphPath 0 [61680, 15420, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_6_5 :
    blocks 66 graphPath 0 [23130, 15420, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_6_6 :
    blocks 66 graphPath 0 [15420, 15420, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_6_7 :
    blocks 66 graphPath 0 [38550, 15420, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_6_8 :
    blocks 66 graphPath 0 [65280, 15420, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_6_9 :
    blocks 66 graphPath 0 [21930, 15420, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_6_10 :
    blocks 66 graphPath 0 [13260, 15420, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_6_11 :
    blocks 66 graphPath 0 [39270, 15420, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_6_12 :
    blocks 66 graphPath 0 [4080, 15420, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_6_13 :
    blocks 66 graphPath 0 [42330, 15420, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_6_14 :
    blocks 66 graphPath 0 [49980, 15420, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_6_15 :
    blocks 66 graphPath 0 [27030, 15420, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_6 :
    blocks 66 graphPath 1 [15420, 23130, 13260] = true :=
  merge graphPath 0 [15420, 23130, 13260]
    branchGraph_10_5_6_0 branchGraph_10_5_6_1 branchGraph_10_5_6_2 branchGraph_10_5_6_3
    branchGraph_10_5_6_4 branchGraph_10_5_6_5 branchGraph_10_5_6_6 branchGraph_10_5_6_7
    branchGraph_10_5_6_8 branchGraph_10_5_6_9 branchGraph_10_5_6_10 branchGraph_10_5_6_11
    branchGraph_10_5_6_12 branchGraph_10_5_6_13 branchGraph_10_5_6_14 branchGraph_10_5_6_15

private theorem branchGraph_10_5_7 :
    blocks 66 graphPath 1 [38550, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_8 :
    blocks 66 graphPath 1 [65280, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_9_0 :
    blocks 66 graphPath 0 [0, 21930, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_9_1 :
    blocks 66 graphPath 0 [43690, 21930, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_9_2 :
    blocks 66 graphPath 0 [52428, 21930, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_9_3 :
    blocks 66 graphPath 0 [26214, 21930, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_9_4 :
    blocks 66 graphPath 0 [61680, 21930, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_9_5 :
    blocks 66 graphPath 0 [23130, 21930, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_9_6 :
    blocks 66 graphPath 0 [15420, 21930, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_9_7 :
    blocks 66 graphPath 0 [38550, 21930, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_9_8 :
    blocks 66 graphPath 0 [65280, 21930, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_9_9 :
    blocks 66 graphPath 0 [21930, 21930, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_9_10 :
    blocks 66 graphPath 0 [13260, 21930, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_9_11 :
    blocks 66 graphPath 0 [39270, 21930, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_9_12 :
    blocks 66 graphPath 0 [4080, 21930, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_9_13 :
    blocks 66 graphPath 0 [42330, 21930, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_9_14 :
    blocks 66 graphPath 0 [49980, 21930, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_9_15 :
    blocks 66 graphPath 0 [27030, 21930, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_9 :
    blocks 66 graphPath 1 [21930, 23130, 13260] = true :=
  merge graphPath 0 [21930, 23130, 13260]
    branchGraph_10_5_9_0 branchGraph_10_5_9_1 branchGraph_10_5_9_2 branchGraph_10_5_9_3
    branchGraph_10_5_9_4 branchGraph_10_5_9_5 branchGraph_10_5_9_6 branchGraph_10_5_9_7
    branchGraph_10_5_9_8 branchGraph_10_5_9_9 branchGraph_10_5_9_10 branchGraph_10_5_9_11
    branchGraph_10_5_9_12 branchGraph_10_5_9_13 branchGraph_10_5_9_14 branchGraph_10_5_9_15

private theorem branchGraph_10_5_10 :
    blocks 66 graphPath 1 [13260, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_11 :
    blocks 66 graphPath 1 [39270, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_12 :
    blocks 66 graphPath 1 [4080, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_13 :
    blocks 66 graphPath 1 [42330, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_14_0 :
    blocks 66 graphPath 0 [0, 49980, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_14_1 :
    blocks 66 graphPath 0 [43690, 49980, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_14_2 :
    blocks 66 graphPath 0 [52428, 49980, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_14_3 :
    blocks 66 graphPath 0 [26214, 49980, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_14_4 :
    blocks 66 graphPath 0 [61680, 49980, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_14_5 :
    blocks 66 graphPath 0 [23130, 49980, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_14_6 :
    blocks 66 graphPath 0 [15420, 49980, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_14_7 :
    blocks 66 graphPath 0 [38550, 49980, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_14_8 :
    blocks 66 graphPath 0 [65280, 49980, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_14_9 :
    blocks 66 graphPath 0 [21930, 49980, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_14_10 :
    blocks 66 graphPath 0 [13260, 49980, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_14_11 :
    blocks 66 graphPath 0 [39270, 49980, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_14_12 :
    blocks 66 graphPath 0 [4080, 49980, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_14_13 :
    blocks 66 graphPath 0 [42330, 49980, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_14_14 :
    blocks 66 graphPath 0 [49980, 49980, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_14_15 :
    blocks 66 graphPath 0 [27030, 49980, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5_14 :
    blocks 66 graphPath 1 [49980, 23130, 13260] = true :=
  merge graphPath 0 [49980, 23130, 13260]
    branchGraph_10_5_14_0 branchGraph_10_5_14_1 branchGraph_10_5_14_2 branchGraph_10_5_14_3
    branchGraph_10_5_14_4 branchGraph_10_5_14_5 branchGraph_10_5_14_6 branchGraph_10_5_14_7
    branchGraph_10_5_14_8 branchGraph_10_5_14_9 branchGraph_10_5_14_10 branchGraph_10_5_14_11
    branchGraph_10_5_14_12 branchGraph_10_5_14_13 branchGraph_10_5_14_14 branchGraph_10_5_14_15

private theorem branchGraph_10_5_15 :
    blocks 66 graphPath 1 [27030, 23130, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_5 :
    blocks 66 graphPath 2 [23130, 13260] = true :=
  merge graphPath 1 [23130, 13260]
    branchGraph_10_5_0 branchGraph_10_5_1 branchGraph_10_5_2 branchGraph_10_5_3
    branchGraph_10_5_4 branchGraph_10_5_5 branchGraph_10_5_6 branchGraph_10_5_7
    branchGraph_10_5_8 branchGraph_10_5_9 branchGraph_10_5_10 branchGraph_10_5_11
    branchGraph_10_5_12 branchGraph_10_5_13 branchGraph_10_5_14 branchGraph_10_5_15

private theorem branchGraph_10_6_0 :
    blocks 66 graphPath 1 [0, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_1 :
    blocks 66 graphPath 1 [43690, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_2 :
    blocks 66 graphPath 1 [52428, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_3 :
    blocks 66 graphPath 1 [26214, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_4 :
    blocks 66 graphPath 1 [61680, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_5_0 :
    blocks 66 graphPath 0 [0, 23130, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_5_1 :
    blocks 66 graphPath 0 [43690, 23130, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_5_2 :
    blocks 66 graphPath 0 [52428, 23130, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_5_3 :
    blocks 66 graphPath 0 [26214, 23130, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_5_4 :
    blocks 66 graphPath 0 [61680, 23130, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_5_5 :
    blocks 66 graphPath 0 [23130, 23130, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_5_6 :
    blocks 66 graphPath 0 [15420, 23130, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_5_7 :
    blocks 66 graphPath 0 [38550, 23130, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_5_8 :
    blocks 66 graphPath 0 [65280, 23130, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_5_9 :
    blocks 66 graphPath 0 [21930, 23130, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_5_10 :
    blocks 66 graphPath 0 [13260, 23130, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_5_11 :
    blocks 66 graphPath 0 [39270, 23130, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_5_12 :
    blocks 66 graphPath 0 [4080, 23130, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_5_13 :
    blocks 66 graphPath 0 [42330, 23130, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_5_14 :
    blocks 66 graphPath 0 [49980, 23130, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_5_15 :
    blocks 66 graphPath 0 [27030, 23130, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_5 :
    blocks 66 graphPath 1 [23130, 15420, 13260] = true :=
  merge graphPath 0 [23130, 15420, 13260]
    branchGraph_10_6_5_0 branchGraph_10_6_5_1 branchGraph_10_6_5_2 branchGraph_10_6_5_3
    branchGraph_10_6_5_4 branchGraph_10_6_5_5 branchGraph_10_6_5_6 branchGraph_10_6_5_7
    branchGraph_10_6_5_8 branchGraph_10_6_5_9 branchGraph_10_6_5_10 branchGraph_10_6_5_11
    branchGraph_10_6_5_12 branchGraph_10_6_5_13 branchGraph_10_6_5_14 branchGraph_10_6_5_15

private theorem branchGraph_10_6_6 :
    blocks 66 graphPath 1 [15420, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_7 :
    blocks 66 graphPath 1 [38550, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_8 :
    blocks 66 graphPath 1 [65280, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_9 :
    blocks 66 graphPath 1 [21930, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_10 :
    blocks 66 graphPath 1 [13260, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_11 :
    blocks 66 graphPath 1 [39270, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_12 :
    blocks 66 graphPath 1 [4080, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_13 :
    blocks 66 graphPath 1 [42330, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_14 :
    blocks 66 graphPath 1 [49980, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6_15 :
    blocks 66 graphPath 1 [27030, 15420, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_6 :
    blocks 66 graphPath 2 [15420, 13260] = true :=
  merge graphPath 1 [15420, 13260]
    branchGraph_10_6_0 branchGraph_10_6_1 branchGraph_10_6_2 branchGraph_10_6_3
    branchGraph_10_6_4 branchGraph_10_6_5 branchGraph_10_6_6 branchGraph_10_6_7
    branchGraph_10_6_8 branchGraph_10_6_9 branchGraph_10_6_10 branchGraph_10_6_11
    branchGraph_10_6_12 branchGraph_10_6_13 branchGraph_10_6_14 branchGraph_10_6_15

private theorem branchGraph_10_7 :
    blocks 66 graphPath 2 [38550, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_8 :
    blocks 66 graphPath 2 [65280, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_0 :
    blocks 66 graphPath 1 [0, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_1 :
    blocks 66 graphPath 1 [43690, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_2 :
    blocks 66 graphPath 1 [52428, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_3 :
    blocks 66 graphPath 1 [26214, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_4 :
    blocks 66 graphPath 1 [61680, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_5_0 :
    blocks 66 graphPath 0 [0, 23130, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_5_1 :
    blocks 66 graphPath 0 [43690, 23130, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_5_2 :
    blocks 66 graphPath 0 [52428, 23130, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_5_3 :
    blocks 66 graphPath 0 [26214, 23130, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_5_4 :
    blocks 66 graphPath 0 [61680, 23130, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_5_5 :
    blocks 66 graphPath 0 [23130, 23130, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_5_6 :
    blocks 66 graphPath 0 [15420, 23130, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_5_7 :
    blocks 66 graphPath 0 [38550, 23130, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_5_8 :
    blocks 66 graphPath 0 [65280, 23130, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_5_9 :
    blocks 66 graphPath 0 [21930, 23130, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_5_10 :
    blocks 66 graphPath 0 [13260, 23130, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_5_11 :
    blocks 66 graphPath 0 [39270, 23130, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_5_12 :
    blocks 66 graphPath 0 [4080, 23130, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_5_13 :
    blocks 66 graphPath 0 [42330, 23130, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_5_14 :
    blocks 66 graphPath 0 [49980, 23130, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_5_15 :
    blocks 66 graphPath 0 [27030, 23130, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_5 :
    blocks 66 graphPath 1 [23130, 21930, 13260] = true :=
  merge graphPath 0 [23130, 21930, 13260]
    branchGraph_10_9_5_0 branchGraph_10_9_5_1 branchGraph_10_9_5_2 branchGraph_10_9_5_3
    branchGraph_10_9_5_4 branchGraph_10_9_5_5 branchGraph_10_9_5_6 branchGraph_10_9_5_7
    branchGraph_10_9_5_8 branchGraph_10_9_5_9 branchGraph_10_9_5_10 branchGraph_10_9_5_11
    branchGraph_10_9_5_12 branchGraph_10_9_5_13 branchGraph_10_9_5_14 branchGraph_10_9_5_15

private theorem branchGraph_10_9_6 :
    blocks 66 graphPath 1 [15420, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_7 :
    blocks 66 graphPath 1 [38550, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_8 :
    blocks 66 graphPath 1 [65280, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_9 :
    blocks 66 graphPath 1 [21930, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_10 :
    blocks 66 graphPath 1 [13260, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_11 :
    blocks 66 graphPath 1 [39270, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_12 :
    blocks 66 graphPath 1 [4080, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_13 :
    blocks 66 graphPath 1 [42330, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_14 :
    blocks 66 graphPath 1 [49980, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9_15 :
    blocks 66 graphPath 1 [27030, 21930, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_9 :
    blocks 66 graphPath 2 [21930, 13260] = true :=
  merge graphPath 1 [21930, 13260]
    branchGraph_10_9_0 branchGraph_10_9_1 branchGraph_10_9_2 branchGraph_10_9_3
    branchGraph_10_9_4 branchGraph_10_9_5 branchGraph_10_9_6 branchGraph_10_9_7
    branchGraph_10_9_8 branchGraph_10_9_9 branchGraph_10_9_10 branchGraph_10_9_11
    branchGraph_10_9_12 branchGraph_10_9_13 branchGraph_10_9_14 branchGraph_10_9_15

private theorem branchGraph_10_10_0 :
    blocks 66 graphPath 1 [0, 13260, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_10_1 :
    blocks 66 graphPath 1 [43690, 13260, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_10_2 :
    blocks 66 graphPath 1 [52428, 13260, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_10_3 :
    blocks 66 graphPath 1 [26214, 13260, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_10_4 :
    blocks 66 graphPath 1 [61680, 13260, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_10_5 :
    blocks 66 graphPath 1 [23130, 13260, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_10_6 :
    blocks 66 graphPath 1 [15420, 13260, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_10_7 :
    blocks 66 graphPath 1 [38550, 13260, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_10_8 :
    blocks 66 graphPath 1 [65280, 13260, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_10_9 :
    blocks 66 graphPath 1 [21930, 13260, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_10_10 :
    blocks 66 graphPath 1 [13260, 13260, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_10_11 :
    blocks 66 graphPath 1 [39270, 13260, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_10_12 :
    blocks 66 graphPath 1 [4080, 13260, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_10_13 :
    blocks 66 graphPath 1 [42330, 13260, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_10_14 :
    blocks 66 graphPath 1 [49980, 13260, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_10_15 :
    blocks 66 graphPath 1 [27030, 13260, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_10 :
    blocks 66 graphPath 2 [13260, 13260] = true :=
  merge graphPath 1 [13260, 13260]
    branchGraph_10_10_0 branchGraph_10_10_1 branchGraph_10_10_2 branchGraph_10_10_3
    branchGraph_10_10_4 branchGraph_10_10_5 branchGraph_10_10_6 branchGraph_10_10_7
    branchGraph_10_10_8 branchGraph_10_10_9 branchGraph_10_10_10 branchGraph_10_10_11
    branchGraph_10_10_12 branchGraph_10_10_13 branchGraph_10_10_14 branchGraph_10_10_15

private theorem branchGraph_10_11_0 :
    blocks 66 graphPath 1 [0, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_1 :
    blocks 66 graphPath 1 [43690, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_2 :
    blocks 66 graphPath 1 [52428, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_3 :
    blocks 66 graphPath 1 [26214, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_4_0 :
    blocks 66 graphPath 0 [0, 61680, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_4_1 :
    blocks 66 graphPath 0 [43690, 61680, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_4_2 :
    blocks 66 graphPath 0 [52428, 61680, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_4_3 :
    blocks 66 graphPath 0 [26214, 61680, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_4_4 :
    blocks 66 graphPath 0 [61680, 61680, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_4_5 :
    blocks 66 graphPath 0 [23130, 61680, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_4_6 :
    blocks 66 graphPath 0 [15420, 61680, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_4_7 :
    blocks 66 graphPath 0 [38550, 61680, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_4_8 :
    blocks 66 graphPath 0 [65280, 61680, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_4_9 :
    blocks 66 graphPath 0 [21930, 61680, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_4_10 :
    blocks 66 graphPath 0 [13260, 61680, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_4_11 :
    blocks 66 graphPath 0 [39270, 61680, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_4_12 :
    blocks 66 graphPath 0 [4080, 61680, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_4_13 :
    blocks 66 graphPath 0 [42330, 61680, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_4_14 :
    blocks 66 graphPath 0 [49980, 61680, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_4_15 :
    blocks 66 graphPath 0 [27030, 61680, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_4 :
    blocks 66 graphPath 1 [61680, 39270, 13260] = true :=
  merge graphPath 0 [61680, 39270, 13260]
    branchGraph_10_11_4_0 branchGraph_10_11_4_1 branchGraph_10_11_4_2 branchGraph_10_11_4_3
    branchGraph_10_11_4_4 branchGraph_10_11_4_5 branchGraph_10_11_4_6 branchGraph_10_11_4_7
    branchGraph_10_11_4_8 branchGraph_10_11_4_9 branchGraph_10_11_4_10 branchGraph_10_11_4_11
    branchGraph_10_11_4_12 branchGraph_10_11_4_13 branchGraph_10_11_4_14 branchGraph_10_11_4_15

private theorem branchGraph_10_11_5 :
    blocks 66 graphPath 1 [23130, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_6 :
    blocks 66 graphPath 1 [15420, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_7 :
    blocks 66 graphPath 1 [38550, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_8 :
    blocks 66 graphPath 1 [65280, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_9 :
    blocks 66 graphPath 1 [21930, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_10 :
    blocks 66 graphPath 1 [13260, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_11_0 :
    blocks 66 graphPath 0 [0, 39270, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_11_1 :
    blocks 66 graphPath 0 [43690, 39270, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_11_2 :
    blocks 66 graphPath 0 [52428, 39270, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_11_3 :
    blocks 66 graphPath 0 [26214, 39270, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_11_4 :
    blocks 66 graphPath 0 [61680, 39270, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_11_5 :
    blocks 66 graphPath 0 [23130, 39270, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_11_6 :
    blocks 66 graphPath 0 [15420, 39270, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_11_7 :
    blocks 66 graphPath 0 [38550, 39270, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_11_8 :
    blocks 66 graphPath 0 [65280, 39270, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_11_9 :
    blocks 66 graphPath 0 [21930, 39270, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_11_10 :
    blocks 66 graphPath 0 [13260, 39270, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_11_11 :
    blocks 66 graphPath 0 [39270, 39270, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_11_12 :
    blocks 66 graphPath 0 [4080, 39270, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_11_13 :
    blocks 66 graphPath 0 [42330, 39270, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_11_14 :
    blocks 66 graphPath 0 [49980, 39270, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_11_15 :
    blocks 66 graphPath 0 [27030, 39270, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_11 :
    blocks 66 graphPath 1 [39270, 39270, 13260] = true :=
  merge graphPath 0 [39270, 39270, 13260]
    branchGraph_10_11_11_0 branchGraph_10_11_11_1 branchGraph_10_11_11_2 branchGraph_10_11_11_3
    branchGraph_10_11_11_4 branchGraph_10_11_11_5 branchGraph_10_11_11_6 branchGraph_10_11_11_7
    branchGraph_10_11_11_8 branchGraph_10_11_11_9 branchGraph_10_11_11_10 branchGraph_10_11_11_11
    branchGraph_10_11_11_12 branchGraph_10_11_11_13 branchGraph_10_11_11_14 branchGraph_10_11_11_15

private theorem branchGraph_10_11_12 :
    blocks 66 graphPath 1 [4080, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_13 :
    blocks 66 graphPath 1 [42330, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_14 :
    blocks 66 graphPath 1 [49980, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_15_0 :
    blocks 66 graphPath 0 [0, 27030, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_15_1 :
    blocks 66 graphPath 0 [43690, 27030, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_15_2 :
    blocks 66 graphPath 0 [52428, 27030, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_15_3 :
    blocks 66 graphPath 0 [26214, 27030, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_15_4 :
    blocks 66 graphPath 0 [61680, 27030, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_15_5 :
    blocks 66 graphPath 0 [23130, 27030, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_15_6 :
    blocks 66 graphPath 0 [15420, 27030, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_15_7 :
    blocks 66 graphPath 0 [38550, 27030, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_15_8 :
    blocks 66 graphPath 0 [65280, 27030, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_15_9 :
    blocks 66 graphPath 0 [21930, 27030, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_15_10 :
    blocks 66 graphPath 0 [13260, 27030, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_15_11 :
    blocks 66 graphPath 0 [39270, 27030, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_15_12 :
    blocks 66 graphPath 0 [4080, 27030, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_15_13 :
    blocks 66 graphPath 0 [42330, 27030, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_15_14 :
    blocks 66 graphPath 0 [49980, 27030, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_15_15 :
    blocks 66 graphPath 0 [27030, 27030, 39270, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_11_15 :
    blocks 66 graphPath 1 [27030, 39270, 13260] = true :=
  merge graphPath 0 [27030, 39270, 13260]
    branchGraph_10_11_15_0 branchGraph_10_11_15_1 branchGraph_10_11_15_2 branchGraph_10_11_15_3
    branchGraph_10_11_15_4 branchGraph_10_11_15_5 branchGraph_10_11_15_6 branchGraph_10_11_15_7
    branchGraph_10_11_15_8 branchGraph_10_11_15_9 branchGraph_10_11_15_10 branchGraph_10_11_15_11
    branchGraph_10_11_15_12 branchGraph_10_11_15_13 branchGraph_10_11_15_14 branchGraph_10_11_15_15

private theorem branchGraph_10_11 :
    blocks 66 graphPath 2 [39270, 13260] = true :=
  merge graphPath 1 [39270, 13260]
    branchGraph_10_11_0 branchGraph_10_11_1 branchGraph_10_11_2 branchGraph_10_11_3
    branchGraph_10_11_4 branchGraph_10_11_5 branchGraph_10_11_6 branchGraph_10_11_7
    branchGraph_10_11_8 branchGraph_10_11_9 branchGraph_10_11_10 branchGraph_10_11_11
    branchGraph_10_11_12 branchGraph_10_11_13 branchGraph_10_11_14 branchGraph_10_11_15

private theorem branchGraph_10_12 :
    blocks 66 graphPath 2 [4080, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_13_0 :
    blocks 66 graphPath 1 [0, 42330, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_13_1 :
    blocks 66 graphPath 1 [43690, 42330, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_13_2 :
    blocks 66 graphPath 1 [52428, 42330, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_13_3 :
    blocks 66 graphPath 1 [26214, 42330, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_13_4 :
    blocks 66 graphPath 1 [61680, 42330, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_13_5 :
    blocks 66 graphPath 1 [23130, 42330, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_13_6 :
    blocks 66 graphPath 1 [15420, 42330, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_13_7 :
    blocks 66 graphPath 1 [38550, 42330, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_13_8 :
    blocks 66 graphPath 1 [65280, 42330, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_13_9 :
    blocks 66 graphPath 1 [21930, 42330, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_13_10 :
    blocks 66 graphPath 1 [13260, 42330, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_13_11 :
    blocks 66 graphPath 1 [39270, 42330, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_13_12 :
    blocks 66 graphPath 1 [4080, 42330, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_13_13 :
    blocks 66 graphPath 1 [42330, 42330, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_13_14 :
    blocks 66 graphPath 1 [49980, 42330, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_13_15 :
    blocks 66 graphPath 1 [27030, 42330, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_13 :
    blocks 66 graphPath 2 [42330, 13260] = true :=
  merge graphPath 1 [42330, 13260]
    branchGraph_10_13_0 branchGraph_10_13_1 branchGraph_10_13_2 branchGraph_10_13_3
    branchGraph_10_13_4 branchGraph_10_13_5 branchGraph_10_13_6 branchGraph_10_13_7
    branchGraph_10_13_8 branchGraph_10_13_9 branchGraph_10_13_10 branchGraph_10_13_11
    branchGraph_10_13_12 branchGraph_10_13_13 branchGraph_10_13_14 branchGraph_10_13_15

private theorem branchGraph_10_14_0 :
    blocks 66 graphPath 1 [0, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_1 :
    blocks 66 graphPath 1 [43690, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_2 :
    blocks 66 graphPath 1 [52428, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_3 :
    blocks 66 graphPath 1 [26214, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_4 :
    blocks 66 graphPath 1 [61680, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_5_0 :
    blocks 66 graphPath 0 [0, 23130, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_5_1 :
    blocks 66 graphPath 0 [43690, 23130, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_5_2 :
    blocks 66 graphPath 0 [52428, 23130, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_5_3 :
    blocks 66 graphPath 0 [26214, 23130, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_5_4 :
    blocks 66 graphPath 0 [61680, 23130, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_5_5 :
    blocks 66 graphPath 0 [23130, 23130, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_5_6 :
    blocks 66 graphPath 0 [15420, 23130, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_5_7 :
    blocks 66 graphPath 0 [38550, 23130, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_5_8 :
    blocks 66 graphPath 0 [65280, 23130, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_5_9 :
    blocks 66 graphPath 0 [21930, 23130, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_5_10 :
    blocks 66 graphPath 0 [13260, 23130, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_5_11 :
    blocks 66 graphPath 0 [39270, 23130, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_5_12 :
    blocks 66 graphPath 0 [4080, 23130, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_5_13 :
    blocks 66 graphPath 0 [42330, 23130, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_5_14 :
    blocks 66 graphPath 0 [49980, 23130, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_5_15 :
    blocks 66 graphPath 0 [27030, 23130, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_5 :
    blocks 66 graphPath 1 [23130, 49980, 13260] = true :=
  merge graphPath 0 [23130, 49980, 13260]
    branchGraph_10_14_5_0 branchGraph_10_14_5_1 branchGraph_10_14_5_2 branchGraph_10_14_5_3
    branchGraph_10_14_5_4 branchGraph_10_14_5_5 branchGraph_10_14_5_6 branchGraph_10_14_5_7
    branchGraph_10_14_5_8 branchGraph_10_14_5_9 branchGraph_10_14_5_10 branchGraph_10_14_5_11
    branchGraph_10_14_5_12 branchGraph_10_14_5_13 branchGraph_10_14_5_14 branchGraph_10_14_5_15

private theorem branchGraph_10_14_6 :
    blocks 66 graphPath 1 [15420, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_7 :
    blocks 66 graphPath 1 [38550, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_8 :
    blocks 66 graphPath 1 [65280, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_9 :
    blocks 66 graphPath 1 [21930, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_10 :
    blocks 66 graphPath 1 [13260, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_11 :
    blocks 66 graphPath 1 [39270, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_12 :
    blocks 66 graphPath 1 [4080, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_13 :
    blocks 66 graphPath 1 [42330, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_14 :
    blocks 66 graphPath 1 [49980, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14_15 :
    blocks 66 graphPath 1 [27030, 49980, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_14 :
    blocks 66 graphPath 2 [49980, 13260] = true :=
  merge graphPath 1 [49980, 13260]
    branchGraph_10_14_0 branchGraph_10_14_1 branchGraph_10_14_2 branchGraph_10_14_3
    branchGraph_10_14_4 branchGraph_10_14_5 branchGraph_10_14_6 branchGraph_10_14_7
    branchGraph_10_14_8 branchGraph_10_14_9 branchGraph_10_14_10 branchGraph_10_14_11
    branchGraph_10_14_12 branchGraph_10_14_13 branchGraph_10_14_14 branchGraph_10_14_15

private theorem branchGraph_10_15_0 :
    blocks 66 graphPath 1 [0, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_1 :
    blocks 66 graphPath 1 [43690, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_2 :
    blocks 66 graphPath 1 [52428, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_3 :
    blocks 66 graphPath 1 [26214, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_4_0 :
    blocks 66 graphPath 0 [0, 61680, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_4_1 :
    blocks 66 graphPath 0 [43690, 61680, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_4_2 :
    blocks 66 graphPath 0 [52428, 61680, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_4_3 :
    blocks 66 graphPath 0 [26214, 61680, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_4_4 :
    blocks 66 graphPath 0 [61680, 61680, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_4_5 :
    blocks 66 graphPath 0 [23130, 61680, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_4_6 :
    blocks 66 graphPath 0 [15420, 61680, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_4_7 :
    blocks 66 graphPath 0 [38550, 61680, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_4_8 :
    blocks 66 graphPath 0 [65280, 61680, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_4_9 :
    blocks 66 graphPath 0 [21930, 61680, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_4_10 :
    blocks 66 graphPath 0 [13260, 61680, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_4_11 :
    blocks 66 graphPath 0 [39270, 61680, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_4_12 :
    blocks 66 graphPath 0 [4080, 61680, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_4_13 :
    blocks 66 graphPath 0 [42330, 61680, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_4_14 :
    blocks 66 graphPath 0 [49980, 61680, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_4_15 :
    blocks 66 graphPath 0 [27030, 61680, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_4 :
    blocks 66 graphPath 1 [61680, 27030, 13260] = true :=
  merge graphPath 0 [61680, 27030, 13260]
    branchGraph_10_15_4_0 branchGraph_10_15_4_1 branchGraph_10_15_4_2 branchGraph_10_15_4_3
    branchGraph_10_15_4_4 branchGraph_10_15_4_5 branchGraph_10_15_4_6 branchGraph_10_15_4_7
    branchGraph_10_15_4_8 branchGraph_10_15_4_9 branchGraph_10_15_4_10 branchGraph_10_15_4_11
    branchGraph_10_15_4_12 branchGraph_10_15_4_13 branchGraph_10_15_4_14 branchGraph_10_15_4_15

private theorem branchGraph_10_15_5 :
    blocks 66 graphPath 1 [23130, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_6 :
    blocks 66 graphPath 1 [15420, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_7 :
    blocks 66 graphPath 1 [38550, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_8 :
    blocks 66 graphPath 1 [65280, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_9 :
    blocks 66 graphPath 1 [21930, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_10 :
    blocks 66 graphPath 1 [13260, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_11_0 :
    blocks 66 graphPath 0 [0, 39270, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_11_1 :
    blocks 66 graphPath 0 [43690, 39270, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_11_2 :
    blocks 66 graphPath 0 [52428, 39270, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_11_3 :
    blocks 66 graphPath 0 [26214, 39270, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_11_4 :
    blocks 66 graphPath 0 [61680, 39270, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_11_5 :
    blocks 66 graphPath 0 [23130, 39270, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_11_6 :
    blocks 66 graphPath 0 [15420, 39270, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_11_7 :
    blocks 66 graphPath 0 [38550, 39270, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_11_8 :
    blocks 66 graphPath 0 [65280, 39270, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_11_9 :
    blocks 66 graphPath 0 [21930, 39270, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_11_10 :
    blocks 66 graphPath 0 [13260, 39270, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_11_11 :
    blocks 66 graphPath 0 [39270, 39270, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_11_12 :
    blocks 66 graphPath 0 [4080, 39270, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_11_13 :
    blocks 66 graphPath 0 [42330, 39270, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_11_14 :
    blocks 66 graphPath 0 [49980, 39270, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_11_15 :
    blocks 66 graphPath 0 [27030, 39270, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_11 :
    blocks 66 graphPath 1 [39270, 27030, 13260] = true :=
  merge graphPath 0 [39270, 27030, 13260]
    branchGraph_10_15_11_0 branchGraph_10_15_11_1 branchGraph_10_15_11_2 branchGraph_10_15_11_3
    branchGraph_10_15_11_4 branchGraph_10_15_11_5 branchGraph_10_15_11_6 branchGraph_10_15_11_7
    branchGraph_10_15_11_8 branchGraph_10_15_11_9 branchGraph_10_15_11_10 branchGraph_10_15_11_11
    branchGraph_10_15_11_12 branchGraph_10_15_11_13 branchGraph_10_15_11_14 branchGraph_10_15_11_15

private theorem branchGraph_10_15_12 :
    blocks 66 graphPath 1 [4080, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_13 :
    blocks 66 graphPath 1 [42330, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_14 :
    blocks 66 graphPath 1 [49980, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_15_0 :
    blocks 66 graphPath 0 [0, 27030, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_15_1 :
    blocks 66 graphPath 0 [43690, 27030, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_15_2 :
    blocks 66 graphPath 0 [52428, 27030, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_15_3 :
    blocks 66 graphPath 0 [26214, 27030, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_15_4 :
    blocks 66 graphPath 0 [61680, 27030, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_15_5 :
    blocks 66 graphPath 0 [23130, 27030, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_15_6 :
    blocks 66 graphPath 0 [15420, 27030, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_15_7 :
    blocks 66 graphPath 0 [38550, 27030, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_15_8 :
    blocks 66 graphPath 0 [65280, 27030, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_15_9 :
    blocks 66 graphPath 0 [21930, 27030, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_15_10 :
    blocks 66 graphPath 0 [13260, 27030, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_15_11 :
    blocks 66 graphPath 0 [39270, 27030, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_15_12 :
    blocks 66 graphPath 0 [4080, 27030, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_15_13 :
    blocks 66 graphPath 0 [42330, 27030, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_15_14 :
    blocks 66 graphPath 0 [49980, 27030, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_15_15 :
    blocks 66 graphPath 0 [27030, 27030, 27030, 13260] = true :=
  by kernel_check_true

private theorem branchGraph_10_15_15 :
    blocks 66 graphPath 1 [27030, 27030, 13260] = true :=
  merge graphPath 0 [27030, 27030, 13260]
    branchGraph_10_15_15_0 branchGraph_10_15_15_1 branchGraph_10_15_15_2 branchGraph_10_15_15_3
    branchGraph_10_15_15_4 branchGraph_10_15_15_5 branchGraph_10_15_15_6 branchGraph_10_15_15_7
    branchGraph_10_15_15_8 branchGraph_10_15_15_9 branchGraph_10_15_15_10 branchGraph_10_15_15_11
    branchGraph_10_15_15_12 branchGraph_10_15_15_13 branchGraph_10_15_15_14 branchGraph_10_15_15_15

private theorem branchGraph_10_15 :
    blocks 66 graphPath 2 [27030, 13260] = true :=
  merge graphPath 1 [27030, 13260]
    branchGraph_10_15_0 branchGraph_10_15_1 branchGraph_10_15_2 branchGraph_10_15_3
    branchGraph_10_15_4 branchGraph_10_15_5 branchGraph_10_15_6 branchGraph_10_15_7
    branchGraph_10_15_8 branchGraph_10_15_9 branchGraph_10_15_10 branchGraph_10_15_11
    branchGraph_10_15_12 branchGraph_10_15_13 branchGraph_10_15_14 branchGraph_10_15_15

theorem branchGraph_10 :
    blocks 66 graphPath 3 [13260] = true :=
  merge graphPath 2 [13260]
    branchGraph_10_0 branchGraph_10_1 branchGraph_10_2 branchGraph_10_3
    branchGraph_10_4 branchGraph_10_5 branchGraph_10_6 branchGraph_10_7
    branchGraph_10_8 branchGraph_10_9 branchGraph_10_10 branchGraph_10_11
    branchGraph_10_12 branchGraph_10_13 branchGraph_10_14 branchGraph_10_15

end Levine.RankSeven.Two.Full
