import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchGraph_9_0 :
    blocks 66 graphPath 2 [0, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_1_0 :
    blocks 66 graphPath 1 [0, 43690, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_1_1 :
    blocks 66 graphPath 1 [43690, 43690, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_1_2 :
    blocks 66 graphPath 1 [52428, 43690, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_1_3 :
    blocks 66 graphPath 1 [26214, 43690, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_1_4 :
    blocks 66 graphPath 1 [61680, 43690, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_1_5 :
    blocks 66 graphPath 1 [23130, 43690, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_1_6 :
    blocks 66 graphPath 1 [15420, 43690, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_1_7 :
    blocks 66 graphPath 1 [38550, 43690, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_1_8 :
    blocks 66 graphPath 1 [65280, 43690, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_1_9 :
    blocks 66 graphPath 1 [21930, 43690, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_1_10 :
    blocks 66 graphPath 1 [13260, 43690, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_1_11 :
    blocks 66 graphPath 1 [39270, 43690, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_1_12 :
    blocks 66 graphPath 1 [4080, 43690, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_1_13 :
    blocks 66 graphPath 1 [42330, 43690, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_1_14 :
    blocks 66 graphPath 1 [49980, 43690, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_1_15 :
    blocks 66 graphPath 1 [27030, 43690, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_1 :
    blocks 66 graphPath 2 [43690, 21930] = true :=
  merge graphPath 1 [43690, 21930]
    branchGraph_9_1_0 branchGraph_9_1_1 branchGraph_9_1_2 branchGraph_9_1_3
    branchGraph_9_1_4 branchGraph_9_1_5 branchGraph_9_1_6 branchGraph_9_1_7
    branchGraph_9_1_8 branchGraph_9_1_9 branchGraph_9_1_10 branchGraph_9_1_11
    branchGraph_9_1_12 branchGraph_9_1_13 branchGraph_9_1_14 branchGraph_9_1_15

private theorem branchGraph_9_2_0 :
    blocks 66 graphPath 1 [0, 52428, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_2_1 :
    blocks 66 graphPath 1 [43690, 52428, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_2_2 :
    blocks 66 graphPath 1 [52428, 52428, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_2_3 :
    blocks 66 graphPath 1 [26214, 52428, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_2_4 :
    blocks 66 graphPath 1 [61680, 52428, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_2_5 :
    blocks 66 graphPath 1 [23130, 52428, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_2_6 :
    blocks 66 graphPath 1 [15420, 52428, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_2_7 :
    blocks 66 graphPath 1 [38550, 52428, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_2_8 :
    blocks 66 graphPath 1 [65280, 52428, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_2_9 :
    blocks 66 graphPath 1 [21930, 52428, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_2_10 :
    blocks 66 graphPath 1 [13260, 52428, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_2_11 :
    blocks 66 graphPath 1 [39270, 52428, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_2_12 :
    blocks 66 graphPath 1 [4080, 52428, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_2_13 :
    blocks 66 graphPath 1 [42330, 52428, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_2_14 :
    blocks 66 graphPath 1 [49980, 52428, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_2_15 :
    blocks 66 graphPath 1 [27030, 52428, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_2 :
    blocks 66 graphPath 2 [52428, 21930] = true :=
  merge graphPath 1 [52428, 21930]
    branchGraph_9_2_0 branchGraph_9_2_1 branchGraph_9_2_2 branchGraph_9_2_3
    branchGraph_9_2_4 branchGraph_9_2_5 branchGraph_9_2_6 branchGraph_9_2_7
    branchGraph_9_2_8 branchGraph_9_2_9 branchGraph_9_2_10 branchGraph_9_2_11
    branchGraph_9_2_12 branchGraph_9_2_13 branchGraph_9_2_14 branchGraph_9_2_15

private theorem branchGraph_9_3 :
    blocks 66 graphPath 2 [26214, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_4 :
    blocks 66 graphPath 2 [61680, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_5_0 :
    blocks 66 graphPath 1 [0, 23130, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_5_1 :
    blocks 66 graphPath 1 [43690, 23130, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_5_2 :
    blocks 66 graphPath 1 [52428, 23130, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_5_3 :
    blocks 66 graphPath 1 [26214, 23130, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_5_4 :
    blocks 66 graphPath 1 [61680, 23130, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_5_5 :
    blocks 66 graphPath 1 [23130, 23130, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_5_6 :
    blocks 66 graphPath 1 [15420, 23130, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_5_7 :
    blocks 66 graphPath 1 [38550, 23130, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_5_8 :
    blocks 66 graphPath 1 [65280, 23130, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_5_9 :
    blocks 66 graphPath 1 [21930, 23130, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_5_10 :
    blocks 66 graphPath 1 [13260, 23130, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_5_11 :
    blocks 66 graphPath 1 [39270, 23130, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_5_12 :
    blocks 66 graphPath 1 [4080, 23130, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_5_13 :
    blocks 66 graphPath 1 [42330, 23130, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_5_14 :
    blocks 66 graphPath 1 [49980, 23130, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_5_15 :
    blocks 66 graphPath 1 [27030, 23130, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_5 :
    blocks 66 graphPath 2 [23130, 21930] = true :=
  merge graphPath 1 [23130, 21930]
    branchGraph_9_5_0 branchGraph_9_5_1 branchGraph_9_5_2 branchGraph_9_5_3
    branchGraph_9_5_4 branchGraph_9_5_5 branchGraph_9_5_6 branchGraph_9_5_7
    branchGraph_9_5_8 branchGraph_9_5_9 branchGraph_9_5_10 branchGraph_9_5_11
    branchGraph_9_5_12 branchGraph_9_5_13 branchGraph_9_5_14 branchGraph_9_5_15

private theorem branchGraph_9_6_0 :
    blocks 66 graphPath 1 [0, 15420, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_6_1 :
    blocks 66 graphPath 1 [43690, 15420, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_6_2 :
    blocks 66 graphPath 1 [52428, 15420, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_6_3 :
    blocks 66 graphPath 1 [26214, 15420, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_6_4 :
    blocks 66 graphPath 1 [61680, 15420, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_6_5 :
    blocks 66 graphPath 1 [23130, 15420, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_6_6 :
    blocks 66 graphPath 1 [15420, 15420, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_6_7 :
    blocks 66 graphPath 1 [38550, 15420, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_6_8 :
    blocks 66 graphPath 1 [65280, 15420, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_6_9 :
    blocks 66 graphPath 1 [21930, 15420, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_6_10 :
    blocks 66 graphPath 1 [13260, 15420, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_6_11 :
    blocks 66 graphPath 1 [39270, 15420, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_6_12 :
    blocks 66 graphPath 1 [4080, 15420, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_6_13 :
    blocks 66 graphPath 1 [42330, 15420, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_6_14 :
    blocks 66 graphPath 1 [49980, 15420, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_6_15 :
    blocks 66 graphPath 1 [27030, 15420, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_6 :
    blocks 66 graphPath 2 [15420, 21930] = true :=
  merge graphPath 1 [15420, 21930]
    branchGraph_9_6_0 branchGraph_9_6_1 branchGraph_9_6_2 branchGraph_9_6_3
    branchGraph_9_6_4 branchGraph_9_6_5 branchGraph_9_6_6 branchGraph_9_6_7
    branchGraph_9_6_8 branchGraph_9_6_9 branchGraph_9_6_10 branchGraph_9_6_11
    branchGraph_9_6_12 branchGraph_9_6_13 branchGraph_9_6_14 branchGraph_9_6_15

private theorem branchGraph_9_7 :
    blocks 66 graphPath 2 [38550, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_8 :
    blocks 66 graphPath 2 [65280, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_9 :
    blocks 66 graphPath 2 [21930, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_10_0 :
    blocks 66 graphPath 1 [0, 13260, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_10_1 :
    blocks 66 graphPath 1 [43690, 13260, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_10_2 :
    blocks 66 graphPath 1 [52428, 13260, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_10_3 :
    blocks 66 graphPath 1 [26214, 13260, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_10_4 :
    blocks 66 graphPath 1 [61680, 13260, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_10_5 :
    blocks 66 graphPath 1 [23130, 13260, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_10_6 :
    blocks 66 graphPath 1 [15420, 13260, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_10_7 :
    blocks 66 graphPath 1 [38550, 13260, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_10_8 :
    blocks 66 graphPath 1 [65280, 13260, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_10_9 :
    blocks 66 graphPath 1 [21930, 13260, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_10_10 :
    blocks 66 graphPath 1 [13260, 13260, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_10_11 :
    blocks 66 graphPath 1 [39270, 13260, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_10_12 :
    blocks 66 graphPath 1 [4080, 13260, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_10_13 :
    blocks 66 graphPath 1 [42330, 13260, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_10_14 :
    blocks 66 graphPath 1 [49980, 13260, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_10_15 :
    blocks 66 graphPath 1 [27030, 13260, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_10 :
    blocks 66 graphPath 2 [13260, 21930] = true :=
  merge graphPath 1 [13260, 21930]
    branchGraph_9_10_0 branchGraph_9_10_1 branchGraph_9_10_2 branchGraph_9_10_3
    branchGraph_9_10_4 branchGraph_9_10_5 branchGraph_9_10_6 branchGraph_9_10_7
    branchGraph_9_10_8 branchGraph_9_10_9 branchGraph_9_10_10 branchGraph_9_10_11
    branchGraph_9_10_12 branchGraph_9_10_13 branchGraph_9_10_14 branchGraph_9_10_15

private theorem branchGraph_9_11 :
    blocks 66 graphPath 2 [39270, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_12 :
    blocks 66 graphPath 2 [4080, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_13_0 :
    blocks 66 graphPath 1 [0, 42330, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_13_1 :
    blocks 66 graphPath 1 [43690, 42330, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_13_2 :
    blocks 66 graphPath 1 [52428, 42330, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_13_3 :
    blocks 66 graphPath 1 [26214, 42330, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_13_4 :
    blocks 66 graphPath 1 [61680, 42330, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_13_5 :
    blocks 66 graphPath 1 [23130, 42330, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_13_6 :
    blocks 66 graphPath 1 [15420, 42330, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_13_7 :
    blocks 66 graphPath 1 [38550, 42330, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_13_8 :
    blocks 66 graphPath 1 [65280, 42330, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_13_9 :
    blocks 66 graphPath 1 [21930, 42330, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_13_10 :
    blocks 66 graphPath 1 [13260, 42330, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_13_11 :
    blocks 66 graphPath 1 [39270, 42330, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_13_12 :
    blocks 66 graphPath 1 [4080, 42330, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_13_13 :
    blocks 66 graphPath 1 [42330, 42330, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_13_14 :
    blocks 66 graphPath 1 [49980, 42330, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_13_15 :
    blocks 66 graphPath 1 [27030, 42330, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_13 :
    blocks 66 graphPath 2 [42330, 21930] = true :=
  merge graphPath 1 [42330, 21930]
    branchGraph_9_13_0 branchGraph_9_13_1 branchGraph_9_13_2 branchGraph_9_13_3
    branchGraph_9_13_4 branchGraph_9_13_5 branchGraph_9_13_6 branchGraph_9_13_7
    branchGraph_9_13_8 branchGraph_9_13_9 branchGraph_9_13_10 branchGraph_9_13_11
    branchGraph_9_13_12 branchGraph_9_13_13 branchGraph_9_13_14 branchGraph_9_13_15

private theorem branchGraph_9_14_0 :
    blocks 66 graphPath 1 [0, 49980, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_14_1 :
    blocks 66 graphPath 1 [43690, 49980, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_14_2 :
    blocks 66 graphPath 1 [52428, 49980, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_14_3 :
    blocks 66 graphPath 1 [26214, 49980, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_14_4 :
    blocks 66 graphPath 1 [61680, 49980, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_14_5 :
    blocks 66 graphPath 1 [23130, 49980, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_14_6 :
    blocks 66 graphPath 1 [15420, 49980, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_14_7 :
    blocks 66 graphPath 1 [38550, 49980, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_14_8 :
    blocks 66 graphPath 1 [65280, 49980, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_14_9 :
    blocks 66 graphPath 1 [21930, 49980, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_14_10 :
    blocks 66 graphPath 1 [13260, 49980, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_14_11 :
    blocks 66 graphPath 1 [39270, 49980, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_14_12 :
    blocks 66 graphPath 1 [4080, 49980, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_14_13 :
    blocks 66 graphPath 1 [42330, 49980, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_14_14 :
    blocks 66 graphPath 1 [49980, 49980, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_14_15 :
    blocks 66 graphPath 1 [27030, 49980, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_14 :
    blocks 66 graphPath 2 [49980, 21930] = true :=
  merge graphPath 1 [49980, 21930]
    branchGraph_9_14_0 branchGraph_9_14_1 branchGraph_9_14_2 branchGraph_9_14_3
    branchGraph_9_14_4 branchGraph_9_14_5 branchGraph_9_14_6 branchGraph_9_14_7
    branchGraph_9_14_8 branchGraph_9_14_9 branchGraph_9_14_10 branchGraph_9_14_11
    branchGraph_9_14_12 branchGraph_9_14_13 branchGraph_9_14_14 branchGraph_9_14_15

private theorem branchGraph_9_15_0 :
    blocks 66 graphPath 1 [0, 27030, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_15_1 :
    blocks 66 graphPath 1 [43690, 27030, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_15_2 :
    blocks 66 graphPath 1 [52428, 27030, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_15_3 :
    blocks 66 graphPath 1 [26214, 27030, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_15_4 :
    blocks 66 graphPath 1 [61680, 27030, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_15_5 :
    blocks 66 graphPath 1 [23130, 27030, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_15_6 :
    blocks 66 graphPath 1 [15420, 27030, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_15_7 :
    blocks 66 graphPath 1 [38550, 27030, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_15_8 :
    blocks 66 graphPath 1 [65280, 27030, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_15_9 :
    blocks 66 graphPath 1 [21930, 27030, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_15_10 :
    blocks 66 graphPath 1 [13260, 27030, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_15_11 :
    blocks 66 graphPath 1 [39270, 27030, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_15_12 :
    blocks 66 graphPath 1 [4080, 27030, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_15_13 :
    blocks 66 graphPath 1 [42330, 27030, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_15_14 :
    blocks 66 graphPath 1 [49980, 27030, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_15_15 :
    blocks 66 graphPath 1 [27030, 27030, 21930] = true :=
  by kernel_check_true

private theorem branchGraph_9_15 :
    blocks 66 graphPath 2 [27030, 21930] = true :=
  merge graphPath 1 [27030, 21930]
    branchGraph_9_15_0 branchGraph_9_15_1 branchGraph_9_15_2 branchGraph_9_15_3
    branchGraph_9_15_4 branchGraph_9_15_5 branchGraph_9_15_6 branchGraph_9_15_7
    branchGraph_9_15_8 branchGraph_9_15_9 branchGraph_9_15_10 branchGraph_9_15_11
    branchGraph_9_15_12 branchGraph_9_15_13 branchGraph_9_15_14 branchGraph_9_15_15

theorem branchGraph_9 :
    blocks 66 graphPath 3 [21930] = true :=
  merge graphPath 2 [21930]
    branchGraph_9_0 branchGraph_9_1 branchGraph_9_2 branchGraph_9_3
    branchGraph_9_4 branchGraph_9_5 branchGraph_9_6 branchGraph_9_7
    branchGraph_9_8 branchGraph_9_9 branchGraph_9_10 branchGraph_9_11
    branchGraph_9_12 branchGraph_9_13 branchGraph_9_14 branchGraph_9_15

end Levine.RankSeven.Two.Full
