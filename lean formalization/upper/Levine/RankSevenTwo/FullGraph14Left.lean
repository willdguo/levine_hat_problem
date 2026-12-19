import Levine.RankSevenTwo.QuickColumns

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchGraph_14_0_0 :
    blocks 66 quickPath 1 [0, 0, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_0_1 :
    blocks 66 quickPath 1 [43690, 0, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_0_2 :
    blocks 66 quickPath 1 [52428, 0, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_0_3 :
    blocks 66 quickPath 1 [26214, 0, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_0_4 :
    blocks 66 quickPath 1 [61680, 0, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_0_5 :
    blocks 66 quickPath 1 [23130, 0, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_0_6 :
    blocks 66 quickPath 1 [15420, 0, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_0_7 :
    blocks 66 quickPath 1 [38550, 0, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_0_8 :
    blocks 66 quickPath 1 [65280, 0, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_0_9 :
    blocks 66 quickPath 1 [21930, 0, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_0_10 :
    blocks 66 quickPath 1 [13260, 0, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_0_11 :
    blocks 66 quickPath 1 [39270, 0, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_0_12 :
    blocks 66 quickPath 1 [4080, 0, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_0_13 :
    blocks 66 quickPath 1 [42330, 0, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_0_14 :
    blocks 66 quickPath 1 [49980, 0, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_0_15 :
    blocks 66 quickPath 1 [27030, 0, 49980] = true :=
  by kernel_check_true

theorem branchGraph_14_0 :
    blocks 66 quickPath 2 [0, 49980] = true :=
  merge quickPath 1 [0, 49980]
    branchGraph_14_0_0 branchGraph_14_0_1 branchGraph_14_0_2 branchGraph_14_0_3
    branchGraph_14_0_4 branchGraph_14_0_5 branchGraph_14_0_6 branchGraph_14_0_7
    branchGraph_14_0_8 branchGraph_14_0_9 branchGraph_14_0_10 branchGraph_14_0_11
    branchGraph_14_0_12 branchGraph_14_0_13 branchGraph_14_0_14 branchGraph_14_0_15

private theorem branchGraph_14_1_0 :
    blocks 66 quickPath 1 [0, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_1 :
    blocks 66 quickPath 1 [43690, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_2_0 :
    blocks 66 quickPath 0 [0, 52428, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_2_1 :
    blocks 66 quickPath 0 [43690, 52428, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_2_2 :
    blocks 66 quickPath 0 [52428, 52428, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_2_3 :
    blocks 66 quickPath 0 [26214, 52428, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_2_4 :
    blocks 66 quickPath 0 [61680, 52428, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_2_5 :
    blocks 66 quickPath 0 [23130, 52428, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_2_6 :
    blocks 66 quickPath 0 [15420, 52428, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_2_7 :
    blocks 66 quickPath 0 [38550, 52428, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_2_8 :
    blocks 66 quickPath 0 [65280, 52428, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_2_9 :
    blocks 66 quickPath 0 [21930, 52428, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_2_10 :
    blocks 66 quickPath 0 [13260, 52428, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_2_11 :
    blocks 66 quickPath 0 [39270, 52428, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_2_12 :
    blocks 66 quickPath 0 [4080, 52428, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_2_13 :
    blocks 66 quickPath 0 [42330, 52428, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_2_14 :
    blocks 66 quickPath 0 [49980, 52428, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_2_15 :
    blocks 66 quickPath 0 [27030, 52428, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_2 :
    blocks 66 quickPath 1 [52428, 43690, 49980] = true :=
  merge quickPath 0 [52428, 43690, 49980]
    branchGraph_14_1_2_0 branchGraph_14_1_2_1 branchGraph_14_1_2_2 branchGraph_14_1_2_3
    branchGraph_14_1_2_4 branchGraph_14_1_2_5 branchGraph_14_1_2_6 branchGraph_14_1_2_7
    branchGraph_14_1_2_8 branchGraph_14_1_2_9 branchGraph_14_1_2_10 branchGraph_14_1_2_11
    branchGraph_14_1_2_12 branchGraph_14_1_2_13 branchGraph_14_1_2_14 branchGraph_14_1_2_15

private theorem branchGraph_14_1_3 :
    blocks 66 quickPath 1 [26214, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_4 :
    blocks 66 quickPath 1 [61680, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_5_0 :
    blocks 66 quickPath 0 [0, 23130, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_5_1 :
    blocks 66 quickPath 0 [43690, 23130, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_5_2 :
    blocks 66 quickPath 0 [52428, 23130, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_5_3 :
    blocks 66 quickPath 0 [26214, 23130, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_5_4 :
    blocks 66 quickPath 0 [61680, 23130, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_5_5 :
    blocks 66 quickPath 0 [23130, 23130, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_5_6 :
    blocks 66 quickPath 0 [15420, 23130, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_5_7 :
    blocks 66 quickPath 0 [38550, 23130, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_5_8 :
    blocks 66 quickPath 0 [65280, 23130, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_5_9 :
    blocks 66 quickPath 0 [21930, 23130, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_5_10 :
    blocks 66 quickPath 0 [13260, 23130, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_5_11 :
    blocks 66 quickPath 0 [39270, 23130, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_5_12 :
    blocks 66 quickPath 0 [4080, 23130, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_5_13 :
    blocks 66 quickPath 0 [42330, 23130, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_5_14 :
    blocks 66 quickPath 0 [49980, 23130, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_5_15 :
    blocks 66 quickPath 0 [27030, 23130, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_5 :
    blocks 66 quickPath 1 [23130, 43690, 49980] = true :=
  merge quickPath 0 [23130, 43690, 49980]
    branchGraph_14_1_5_0 branchGraph_14_1_5_1 branchGraph_14_1_5_2 branchGraph_14_1_5_3
    branchGraph_14_1_5_4 branchGraph_14_1_5_5 branchGraph_14_1_5_6 branchGraph_14_1_5_7
    branchGraph_14_1_5_8 branchGraph_14_1_5_9 branchGraph_14_1_5_10 branchGraph_14_1_5_11
    branchGraph_14_1_5_12 branchGraph_14_1_5_13 branchGraph_14_1_5_14 branchGraph_14_1_5_15

private theorem branchGraph_14_1_6 :
    blocks 66 quickPath 1 [15420, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_7 :
    blocks 66 quickPath 1 [38550, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_8 :
    blocks 66 quickPath 1 [65280, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_9 :
    blocks 66 quickPath 1 [21930, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_10_0 :
    blocks 66 quickPath 0 [0, 13260, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_10_1 :
    blocks 66 quickPath 0 [43690, 13260, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_10_2 :
    blocks 66 quickPath 0 [52428, 13260, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_10_3 :
    blocks 66 quickPath 0 [26214, 13260, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_10_4 :
    blocks 66 quickPath 0 [61680, 13260, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_10_5 :
    blocks 66 quickPath 0 [23130, 13260, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_10_6 :
    blocks 66 quickPath 0 [15420, 13260, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_10_7 :
    blocks 66 quickPath 0 [38550, 13260, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_10_8 :
    blocks 66 quickPath 0 [65280, 13260, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_10_9 :
    blocks 66 quickPath 0 [21930, 13260, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_10_10 :
    blocks 66 quickPath 0 [13260, 13260, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_10_11 :
    blocks 66 quickPath 0 [39270, 13260, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_10_12 :
    blocks 66 quickPath 0 [4080, 13260, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_10_13 :
    blocks 66 quickPath 0 [42330, 13260, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_10_14 :
    blocks 66 quickPath 0 [49980, 13260, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_10_15 :
    blocks 66 quickPath 0 [27030, 13260, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_10 :
    blocks 66 quickPath 1 [13260, 43690, 49980] = true :=
  merge quickPath 0 [13260, 43690, 49980]
    branchGraph_14_1_10_0 branchGraph_14_1_10_1 branchGraph_14_1_10_2 branchGraph_14_1_10_3
    branchGraph_14_1_10_4 branchGraph_14_1_10_5 branchGraph_14_1_10_6 branchGraph_14_1_10_7
    branchGraph_14_1_10_8 branchGraph_14_1_10_9 branchGraph_14_1_10_10 branchGraph_14_1_10_11
    branchGraph_14_1_10_12 branchGraph_14_1_10_13 branchGraph_14_1_10_14 branchGraph_14_1_10_15

private theorem branchGraph_14_1_11 :
    blocks 66 quickPath 1 [39270, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_12 :
    blocks 66 quickPath 1 [4080, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_13_0 :
    blocks 66 quickPath 0 [0, 42330, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_13_1 :
    blocks 66 quickPath 0 [43690, 42330, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_13_2 :
    blocks 66 quickPath 0 [52428, 42330, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_13_3 :
    blocks 66 quickPath 0 [26214, 42330, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_13_4 :
    blocks 66 quickPath 0 [61680, 42330, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_13_5 :
    blocks 66 quickPath 0 [23130, 42330, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_13_6 :
    blocks 66 quickPath 0 [15420, 42330, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_13_7 :
    blocks 66 quickPath 0 [38550, 42330, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_13_8 :
    blocks 66 quickPath 0 [65280, 42330, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_13_9 :
    blocks 66 quickPath 0 [21930, 42330, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_13_10 :
    blocks 66 quickPath 0 [13260, 42330, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_13_11 :
    blocks 66 quickPath 0 [39270, 42330, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_13_12 :
    blocks 66 quickPath 0 [4080, 42330, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_13_13 :
    blocks 66 quickPath 0 [42330, 42330, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_13_14 :
    blocks 66 quickPath 0 [49980, 42330, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_13_15 :
    blocks 66 quickPath 0 [27030, 42330, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_13 :
    blocks 66 quickPath 1 [42330, 43690, 49980] = true :=
  merge quickPath 0 [42330, 43690, 49980]
    branchGraph_14_1_13_0 branchGraph_14_1_13_1 branchGraph_14_1_13_2 branchGraph_14_1_13_3
    branchGraph_14_1_13_4 branchGraph_14_1_13_5 branchGraph_14_1_13_6 branchGraph_14_1_13_7
    branchGraph_14_1_13_8 branchGraph_14_1_13_9 branchGraph_14_1_13_10 branchGraph_14_1_13_11
    branchGraph_14_1_13_12 branchGraph_14_1_13_13 branchGraph_14_1_13_14 branchGraph_14_1_13_15

private theorem branchGraph_14_1_14 :
    blocks 66 quickPath 1 [49980, 43690, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_1_15 :
    blocks 66 quickPath 1 [27030, 43690, 49980] = true :=
  by kernel_check_true

theorem branchGraph_14_1 :
    blocks 66 quickPath 2 [43690, 49980] = true :=
  merge quickPath 1 [43690, 49980]
    branchGraph_14_1_0 branchGraph_14_1_1 branchGraph_14_1_2 branchGraph_14_1_3
    branchGraph_14_1_4 branchGraph_14_1_5 branchGraph_14_1_6 branchGraph_14_1_7
    branchGraph_14_1_8 branchGraph_14_1_9 branchGraph_14_1_10 branchGraph_14_1_11
    branchGraph_14_1_12 branchGraph_14_1_13 branchGraph_14_1_14 branchGraph_14_1_15

private theorem branchGraph_14_2_0 :
    blocks 66 quickPath 1 [0, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_1_0 :
    blocks 66 quickPath 0 [0, 43690, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_1_1 :
    blocks 66 quickPath 0 [43690, 43690, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_1_2 :
    blocks 66 quickPath 0 [52428, 43690, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_1_3 :
    blocks 66 quickPath 0 [26214, 43690, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_1_4 :
    blocks 66 quickPath 0 [61680, 43690, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_1_5 :
    blocks 66 quickPath 0 [23130, 43690, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_1_6 :
    blocks 66 quickPath 0 [15420, 43690, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_1_7 :
    blocks 66 quickPath 0 [38550, 43690, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_1_8 :
    blocks 66 quickPath 0 [65280, 43690, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_1_9 :
    blocks 66 quickPath 0 [21930, 43690, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_1_10 :
    blocks 66 quickPath 0 [13260, 43690, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_1_11 :
    blocks 66 quickPath 0 [39270, 43690, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_1_12 :
    blocks 66 quickPath 0 [4080, 43690, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_1_13 :
    blocks 66 quickPath 0 [42330, 43690, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_1_14 :
    blocks 66 quickPath 0 [49980, 43690, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_1_15 :
    blocks 66 quickPath 0 [27030, 43690, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_1 :
    blocks 66 quickPath 1 [43690, 52428, 49980] = true :=
  merge quickPath 0 [43690, 52428, 49980]
    branchGraph_14_2_1_0 branchGraph_14_2_1_1 branchGraph_14_2_1_2 branchGraph_14_2_1_3
    branchGraph_14_2_1_4 branchGraph_14_2_1_5 branchGraph_14_2_1_6 branchGraph_14_2_1_7
    branchGraph_14_2_1_8 branchGraph_14_2_1_9 branchGraph_14_2_1_10 branchGraph_14_2_1_11
    branchGraph_14_2_1_12 branchGraph_14_2_1_13 branchGraph_14_2_1_14 branchGraph_14_2_1_15

private theorem branchGraph_14_2_2 :
    blocks 66 quickPath 1 [52428, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_3 :
    blocks 66 quickPath 1 [26214, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_4 :
    blocks 66 quickPath 1 [61680, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_5 :
    blocks 66 quickPath 1 [23130, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_6 :
    blocks 66 quickPath 1 [15420, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_7 :
    blocks 66 quickPath 1 [38550, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_8 :
    blocks 66 quickPath 1 [65280, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_9 :
    blocks 66 quickPath 1 [21930, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_10_0 :
    blocks 66 quickPath 0 [0, 13260, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_10_1 :
    blocks 66 quickPath 0 [43690, 13260, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_10_2 :
    blocks 66 quickPath 0 [52428, 13260, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_10_3 :
    blocks 66 quickPath 0 [26214, 13260, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_10_4 :
    blocks 66 quickPath 0 [61680, 13260, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_10_5 :
    blocks 66 quickPath 0 [23130, 13260, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_10_6 :
    blocks 66 quickPath 0 [15420, 13260, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_10_7 :
    blocks 66 quickPath 0 [38550, 13260, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_10_8 :
    blocks 66 quickPath 0 [65280, 13260, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_10_9 :
    blocks 66 quickPath 0 [21930, 13260, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_10_10 :
    blocks 66 quickPath 0 [13260, 13260, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_10_11 :
    blocks 66 quickPath 0 [39270, 13260, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_10_12 :
    blocks 66 quickPath 0 [4080, 13260, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_10_13 :
    blocks 66 quickPath 0 [42330, 13260, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_10_14 :
    blocks 66 quickPath 0 [49980, 13260, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_10_15 :
    blocks 66 quickPath 0 [27030, 13260, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_10 :
    blocks 66 quickPath 1 [13260, 52428, 49980] = true :=
  merge quickPath 0 [13260, 52428, 49980]
    branchGraph_14_2_10_0 branchGraph_14_2_10_1 branchGraph_14_2_10_2 branchGraph_14_2_10_3
    branchGraph_14_2_10_4 branchGraph_14_2_10_5 branchGraph_14_2_10_6 branchGraph_14_2_10_7
    branchGraph_14_2_10_8 branchGraph_14_2_10_9 branchGraph_14_2_10_10 branchGraph_14_2_10_11
    branchGraph_14_2_10_12 branchGraph_14_2_10_13 branchGraph_14_2_10_14 branchGraph_14_2_10_15

private theorem branchGraph_14_2_11 :
    blocks 66 quickPath 1 [39270, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_12 :
    blocks 66 quickPath 1 [4080, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_13 :
    blocks 66 quickPath 1 [42330, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_14 :
    blocks 66 quickPath 1 [49980, 52428, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_2_15 :
    blocks 66 quickPath 1 [27030, 52428, 49980] = true :=
  by kernel_check_true

theorem branchGraph_14_2 :
    blocks 66 quickPath 2 [52428, 49980] = true :=
  merge quickPath 1 [52428, 49980]
    branchGraph_14_2_0 branchGraph_14_2_1 branchGraph_14_2_2 branchGraph_14_2_3
    branchGraph_14_2_4 branchGraph_14_2_5 branchGraph_14_2_6 branchGraph_14_2_7
    branchGraph_14_2_8 branchGraph_14_2_9 branchGraph_14_2_10 branchGraph_14_2_11
    branchGraph_14_2_12 branchGraph_14_2_13 branchGraph_14_2_14 branchGraph_14_2_15

theorem branchGraph_14_3 :
    blocks 66 quickPath 2 [26214, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_0 :
    blocks 66 quickPath 1 [0, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_1 :
    blocks 66 quickPath 1 [43690, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_2 :
    blocks 66 quickPath 1 [52428, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_3 :
    blocks 66 quickPath 1 [26214, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_4 :
    blocks 66 quickPath 1 [61680, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_5 :
    blocks 66 quickPath 1 [23130, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_6 :
    blocks 66 quickPath 1 [15420, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_7 :
    blocks 66 quickPath 1 [38550, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_8 :
    blocks 66 quickPath 1 [65280, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_9 :
    blocks 66 quickPath 1 [21930, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_10 :
    blocks 66 quickPath 1 [13260, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_11_0 :
    blocks 66 quickPath 0 [0, 39270, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_11_1 :
    blocks 66 quickPath 0 [43690, 39270, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_11_2 :
    blocks 66 quickPath 0 [52428, 39270, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_11_3 :
    blocks 66 quickPath 0 [26214, 39270, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_11_4 :
    blocks 66 quickPath 0 [61680, 39270, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_11_5 :
    blocks 66 quickPath 0 [23130, 39270, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_11_6 :
    blocks 66 quickPath 0 [15420, 39270, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_11_7 :
    blocks 66 quickPath 0 [38550, 39270, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_11_8 :
    blocks 66 quickPath 0 [65280, 39270, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_11_9 :
    blocks 66 quickPath 0 [21930, 39270, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_11_10 :
    blocks 66 quickPath 0 [13260, 39270, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_11_11 :
    blocks 66 quickPath 0 [39270, 39270, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_11_12 :
    blocks 66 quickPath 0 [4080, 39270, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_11_13 :
    blocks 66 quickPath 0 [42330, 39270, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_11_14 :
    blocks 66 quickPath 0 [49980, 39270, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_11_15 :
    blocks 66 quickPath 0 [27030, 39270, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_11 :
    blocks 66 quickPath 1 [39270, 61680, 49980] = true :=
  merge quickPath 0 [39270, 61680, 49980]
    branchGraph_14_4_11_0 branchGraph_14_4_11_1 branchGraph_14_4_11_2 branchGraph_14_4_11_3
    branchGraph_14_4_11_4 branchGraph_14_4_11_5 branchGraph_14_4_11_6 branchGraph_14_4_11_7
    branchGraph_14_4_11_8 branchGraph_14_4_11_9 branchGraph_14_4_11_10 branchGraph_14_4_11_11
    branchGraph_14_4_11_12 branchGraph_14_4_11_13 branchGraph_14_4_11_14 branchGraph_14_4_11_15

private theorem branchGraph_14_4_12 :
    blocks 66 quickPath 1 [4080, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_13 :
    blocks 66 quickPath 1 [42330, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_14 :
    blocks 66 quickPath 1 [49980, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_15_0 :
    blocks 66 quickPath 0 [0, 27030, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_15_1 :
    blocks 66 quickPath 0 [43690, 27030, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_15_2 :
    blocks 66 quickPath 0 [52428, 27030, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_15_3 :
    blocks 66 quickPath 0 [26214, 27030, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_15_4 :
    blocks 66 quickPath 0 [61680, 27030, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_15_5 :
    blocks 66 quickPath 0 [23130, 27030, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_15_6 :
    blocks 66 quickPath 0 [15420, 27030, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_15_7 :
    blocks 66 quickPath 0 [38550, 27030, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_15_8 :
    blocks 66 quickPath 0 [65280, 27030, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_15_9 :
    blocks 66 quickPath 0 [21930, 27030, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_15_10 :
    blocks 66 quickPath 0 [13260, 27030, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_15_11 :
    blocks 66 quickPath 0 [39270, 27030, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_15_12 :
    blocks 66 quickPath 0 [4080, 27030, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_15_13 :
    blocks 66 quickPath 0 [42330, 27030, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_15_14 :
    blocks 66 quickPath 0 [49980, 27030, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_15_15 :
    blocks 66 quickPath 0 [27030, 27030, 61680, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_4_15 :
    blocks 66 quickPath 1 [27030, 61680, 49980] = true :=
  merge quickPath 0 [27030, 61680, 49980]
    branchGraph_14_4_15_0 branchGraph_14_4_15_1 branchGraph_14_4_15_2 branchGraph_14_4_15_3
    branchGraph_14_4_15_4 branchGraph_14_4_15_5 branchGraph_14_4_15_6 branchGraph_14_4_15_7
    branchGraph_14_4_15_8 branchGraph_14_4_15_9 branchGraph_14_4_15_10 branchGraph_14_4_15_11
    branchGraph_14_4_15_12 branchGraph_14_4_15_13 branchGraph_14_4_15_14 branchGraph_14_4_15_15

theorem branchGraph_14_4 :
    blocks 66 quickPath 2 [61680, 49980] = true :=
  merge quickPath 1 [61680, 49980]
    branchGraph_14_4_0 branchGraph_14_4_1 branchGraph_14_4_2 branchGraph_14_4_3
    branchGraph_14_4_4 branchGraph_14_4_5 branchGraph_14_4_6 branchGraph_14_4_7
    branchGraph_14_4_8 branchGraph_14_4_9 branchGraph_14_4_10 branchGraph_14_4_11
    branchGraph_14_4_12 branchGraph_14_4_13 branchGraph_14_4_14 branchGraph_14_4_15

private theorem branchGraph_14_5_0 :
    blocks 66 quickPath 1 [0, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_1 :
    blocks 66 quickPath 1 [43690, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_2 :
    blocks 66 quickPath 1 [52428, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_3 :
    blocks 66 quickPath 1 [26214, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_4 :
    blocks 66 quickPath 1 [61680, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_5 :
    blocks 66 quickPath 1 [23130, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_6 :
    blocks 66 quickPath 1 [15420, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_7 :
    blocks 66 quickPath 1 [38550, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_8 :
    blocks 66 quickPath 1 [65280, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_9 :
    blocks 66 quickPath 1 [21930, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_10 :
    blocks 66 quickPath 1 [13260, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_11 :
    blocks 66 quickPath 1 [39270, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_12 :
    blocks 66 quickPath 1 [4080, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_13 :
    blocks 66 quickPath 1 [42330, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_14_0 :
    blocks 66 quickPath 0 [0, 49980, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_14_1 :
    blocks 66 quickPath 0 [43690, 49980, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_14_2 :
    blocks 66 quickPath 0 [52428, 49980, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_14_3 :
    blocks 66 quickPath 0 [26214, 49980, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_14_4 :
    blocks 66 quickPath 0 [61680, 49980, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_14_5 :
    blocks 66 quickPath 0 [23130, 49980, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_14_6 :
    blocks 66 quickPath 0 [15420, 49980, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_14_7 :
    blocks 66 quickPath 0 [38550, 49980, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_14_8 :
    blocks 66 quickPath 0 [65280, 49980, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_14_9 :
    blocks 66 quickPath 0 [21930, 49980, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_14_10 :
    blocks 66 quickPath 0 [13260, 49980, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_14_11 :
    blocks 66 quickPath 0 [39270, 49980, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_14_12 :
    blocks 66 quickPath 0 [4080, 49980, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_14_13 :
    blocks 66 quickPath 0 [42330, 49980, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_14_14 :
    blocks 66 quickPath 0 [49980, 49980, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_14_15 :
    blocks 66 quickPath 0 [27030, 49980, 23130, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_5_14 :
    blocks 66 quickPath 1 [49980, 23130, 49980] = true :=
  merge quickPath 0 [49980, 23130, 49980]
    branchGraph_14_5_14_0 branchGraph_14_5_14_1 branchGraph_14_5_14_2 branchGraph_14_5_14_3
    branchGraph_14_5_14_4 branchGraph_14_5_14_5 branchGraph_14_5_14_6 branchGraph_14_5_14_7
    branchGraph_14_5_14_8 branchGraph_14_5_14_9 branchGraph_14_5_14_10 branchGraph_14_5_14_11
    branchGraph_14_5_14_12 branchGraph_14_5_14_13 branchGraph_14_5_14_14 branchGraph_14_5_14_15

private theorem branchGraph_14_5_15 :
    blocks 66 quickPath 1 [27030, 23130, 49980] = true :=
  by kernel_check_true

theorem branchGraph_14_5 :
    blocks 66 quickPath 2 [23130, 49980] = true :=
  merge quickPath 1 [23130, 49980]
    branchGraph_14_5_0 branchGraph_14_5_1 branchGraph_14_5_2 branchGraph_14_5_3
    branchGraph_14_5_4 branchGraph_14_5_5 branchGraph_14_5_6 branchGraph_14_5_7
    branchGraph_14_5_8 branchGraph_14_5_9 branchGraph_14_5_10 branchGraph_14_5_11
    branchGraph_14_5_12 branchGraph_14_5_13 branchGraph_14_5_14 branchGraph_14_5_15

private theorem branchGraph_14_6_0 :
    blocks 66 quickPath 1 [0, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_1 :
    blocks 66 quickPath 1 [43690, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_2 :
    blocks 66 quickPath 1 [52428, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_3 :
    blocks 66 quickPath 1 [26214, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_4 :
    blocks 66 quickPath 1 [61680, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_5 :
    blocks 66 quickPath 1 [23130, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_6 :
    blocks 66 quickPath 1 [15420, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_7 :
    blocks 66 quickPath 1 [38550, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_8 :
    blocks 66 quickPath 1 [65280, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_9 :
    blocks 66 quickPath 1 [21930, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_10_0 :
    blocks 66 quickPath 0 [0, 13260, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_10_1 :
    blocks 66 quickPath 0 [43690, 13260, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_10_2 :
    blocks 66 quickPath 0 [52428, 13260, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_10_3 :
    blocks 66 quickPath 0 [26214, 13260, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_10_4 :
    blocks 66 quickPath 0 [61680, 13260, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_10_5 :
    blocks 66 quickPath 0 [23130, 13260, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_10_6 :
    blocks 66 quickPath 0 [15420, 13260, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_10_7 :
    blocks 66 quickPath 0 [38550, 13260, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_10_8 :
    blocks 66 quickPath 0 [65280, 13260, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_10_9 :
    blocks 66 quickPath 0 [21930, 13260, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_10_10 :
    blocks 66 quickPath 0 [13260, 13260, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_10_11 :
    blocks 66 quickPath 0 [39270, 13260, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_10_12 :
    blocks 66 quickPath 0 [4080, 13260, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_10_13 :
    blocks 66 quickPath 0 [42330, 13260, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_10_14 :
    blocks 66 quickPath 0 [49980, 13260, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_10_15 :
    blocks 66 quickPath 0 [27030, 13260, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_10 :
    blocks 66 quickPath 1 [13260, 15420, 49980] = true :=
  merge quickPath 0 [13260, 15420, 49980]
    branchGraph_14_6_10_0 branchGraph_14_6_10_1 branchGraph_14_6_10_2 branchGraph_14_6_10_3
    branchGraph_14_6_10_4 branchGraph_14_6_10_5 branchGraph_14_6_10_6 branchGraph_14_6_10_7
    branchGraph_14_6_10_8 branchGraph_14_6_10_9 branchGraph_14_6_10_10 branchGraph_14_6_10_11
    branchGraph_14_6_10_12 branchGraph_14_6_10_13 branchGraph_14_6_10_14 branchGraph_14_6_10_15

private theorem branchGraph_14_6_11 :
    blocks 66 quickPath 1 [39270, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_12 :
    blocks 66 quickPath 1 [4080, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_13 :
    blocks 66 quickPath 1 [42330, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_14 :
    blocks 66 quickPath 1 [49980, 15420, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_6_15 :
    blocks 66 quickPath 1 [27030, 15420, 49980] = true :=
  by kernel_check_true

theorem branchGraph_14_6 :
    blocks 66 quickPath 2 [15420, 49980] = true :=
  merge quickPath 1 [15420, 49980]
    branchGraph_14_6_0 branchGraph_14_6_1 branchGraph_14_6_2 branchGraph_14_6_3
    branchGraph_14_6_4 branchGraph_14_6_5 branchGraph_14_6_6 branchGraph_14_6_7
    branchGraph_14_6_8 branchGraph_14_6_9 branchGraph_14_6_10 branchGraph_14_6_11
    branchGraph_14_6_12 branchGraph_14_6_13 branchGraph_14_6_14 branchGraph_14_6_15

private theorem branchGraph_14_7_0 :
    blocks 66 quickPath 1 [0, 38550, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_7_1 :
    blocks 66 quickPath 1 [43690, 38550, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_7_2 :
    blocks 66 quickPath 1 [52428, 38550, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_7_3 :
    blocks 66 quickPath 1 [26214, 38550, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_7_4 :
    blocks 66 quickPath 1 [61680, 38550, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_7_5 :
    blocks 66 quickPath 1 [23130, 38550, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_7_6 :
    blocks 66 quickPath 1 [15420, 38550, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_7_7 :
    blocks 66 quickPath 1 [38550, 38550, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_7_8 :
    blocks 66 quickPath 1 [65280, 38550, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_7_9 :
    blocks 66 quickPath 1 [21930, 38550, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_7_10 :
    blocks 66 quickPath 1 [13260, 38550, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_7_11 :
    blocks 66 quickPath 1 [39270, 38550, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_7_12 :
    blocks 66 quickPath 1 [4080, 38550, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_7_13 :
    blocks 66 quickPath 1 [42330, 38550, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_7_14 :
    blocks 66 quickPath 1 [49980, 38550, 49980] = true :=
  by kernel_check_true

private theorem branchGraph_14_7_15 :
    blocks 66 quickPath 1 [27030, 38550, 49980] = true :=
  by kernel_check_true

theorem branchGraph_14_7 :
    blocks 66 quickPath 2 [38550, 49980] = true :=
  merge quickPath 1 [38550, 49980]
    branchGraph_14_7_0 branchGraph_14_7_1 branchGraph_14_7_2 branchGraph_14_7_3
    branchGraph_14_7_4 branchGraph_14_7_5 branchGraph_14_7_6 branchGraph_14_7_7
    branchGraph_14_7_8 branchGraph_14_7_9 branchGraph_14_7_10 branchGraph_14_7_11
    branchGraph_14_7_12 branchGraph_14_7_13 branchGraph_14_7_14 branchGraph_14_7_15

end Levine.RankSeven.Two.Full
