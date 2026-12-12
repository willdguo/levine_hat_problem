import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchGraph_4_0 :
    blocks 66 graphPath 2 [0, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_1_0 :
    blocks 66 graphPath 1 [0, 43690, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_1_1 :
    blocks 66 graphPath 1 [43690, 43690, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_1_2 :
    blocks 66 graphPath 1 [52428, 43690, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_1_3 :
    blocks 66 graphPath 1 [26214, 43690, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_1_4 :
    blocks 66 graphPath 1 [61680, 43690, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_1_5 :
    blocks 66 graphPath 1 [23130, 43690, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_1_6 :
    blocks 66 graphPath 1 [15420, 43690, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_1_7 :
    blocks 66 graphPath 1 [38550, 43690, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_1_8 :
    blocks 66 graphPath 1 [65280, 43690, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_1_9 :
    blocks 66 graphPath 1 [21930, 43690, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_1_10 :
    blocks 66 graphPath 1 [13260, 43690, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_1_11 :
    blocks 66 graphPath 1 [39270, 43690, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_1_12 :
    blocks 66 graphPath 1 [4080, 43690, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_1_13 :
    blocks 66 graphPath 1 [42330, 43690, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_1_14 :
    blocks 66 graphPath 1 [49980, 43690, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_1_15 :
    blocks 66 graphPath 1 [27030, 43690, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_1 :
    blocks 66 graphPath 2 [43690, 61680] = true :=
  merge graphPath 1 [43690, 61680]
    branchGraph_4_1_0 branchGraph_4_1_1 branchGraph_4_1_2 branchGraph_4_1_3
    branchGraph_4_1_4 branchGraph_4_1_5 branchGraph_4_1_6 branchGraph_4_1_7
    branchGraph_4_1_8 branchGraph_4_1_9 branchGraph_4_1_10 branchGraph_4_1_11
    branchGraph_4_1_12 branchGraph_4_1_13 branchGraph_4_1_14 branchGraph_4_1_15

private theorem branchGraph_4_2 :
    blocks 66 graphPath 2 [52428, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_3 :
    blocks 66 graphPath 2 [26214, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_4 :
    blocks 66 graphPath 2 [61680, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_0 :
    blocks 66 graphPath 1 [0, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_1 :
    blocks 66 graphPath 1 [43690, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_2 :
    blocks 66 graphPath 1 [52428, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_3 :
    blocks 66 graphPath 1 [26214, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_4 :
    blocks 66 graphPath 1 [61680, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_5 :
    blocks 66 graphPath 1 [23130, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_6 :
    blocks 66 graphPath 1 [15420, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_7 :
    blocks 66 graphPath 1 [38550, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_8 :
    blocks 66 graphPath 1 [65280, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_9 :
    blocks 66 graphPath 1 [21930, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_10 :
    blocks 66 graphPath 1 [13260, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_11 :
    blocks 66 graphPath 1 [39270, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_12 :
    blocks 66 graphPath 1 [4080, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_13 :
    blocks 66 graphPath 1 [42330, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_14_0 :
    blocks 66 graphPath 0 [0, 49980, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_14_1 :
    blocks 66 graphPath 0 [43690, 49980, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_14_2 :
    blocks 66 graphPath 0 [52428, 49980, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_14_3 :
    blocks 66 graphPath 0 [26214, 49980, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_14_4 :
    blocks 66 graphPath 0 [61680, 49980, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_14_5 :
    blocks 66 graphPath 0 [23130, 49980, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_14_6 :
    blocks 66 graphPath 0 [15420, 49980, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_14_7 :
    blocks 66 graphPath 0 [38550, 49980, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_14_8 :
    blocks 66 graphPath 0 [65280, 49980, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_14_9 :
    blocks 66 graphPath 0 [21930, 49980, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_14_10 :
    blocks 66 graphPath 0 [13260, 49980, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_14_11 :
    blocks 66 graphPath 0 [39270, 49980, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_14_12 :
    blocks 66 graphPath 0 [4080, 49980, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_14_13 :
    blocks 66 graphPath 0 [42330, 49980, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_14_14 :
    blocks 66 graphPath 0 [49980, 49980, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_14_15 :
    blocks 66 graphPath 0 [27030, 49980, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5_14 :
    blocks 66 graphPath 1 [49980, 23130, 61680] = true :=
  merge graphPath 0 [49980, 23130, 61680]
    branchGraph_4_5_14_0 branchGraph_4_5_14_1 branchGraph_4_5_14_2 branchGraph_4_5_14_3
    branchGraph_4_5_14_4 branchGraph_4_5_14_5 branchGraph_4_5_14_6 branchGraph_4_5_14_7
    branchGraph_4_5_14_8 branchGraph_4_5_14_9 branchGraph_4_5_14_10 branchGraph_4_5_14_11
    branchGraph_4_5_14_12 branchGraph_4_5_14_13 branchGraph_4_5_14_14 branchGraph_4_5_14_15

private theorem branchGraph_4_5_15 :
    blocks 66 graphPath 1 [27030, 23130, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_5 :
    blocks 66 graphPath 2 [23130, 61680] = true :=
  merge graphPath 1 [23130, 61680]
    branchGraph_4_5_0 branchGraph_4_5_1 branchGraph_4_5_2 branchGraph_4_5_3
    branchGraph_4_5_4 branchGraph_4_5_5 branchGraph_4_5_6 branchGraph_4_5_7
    branchGraph_4_5_8 branchGraph_4_5_9 branchGraph_4_5_10 branchGraph_4_5_11
    branchGraph_4_5_12 branchGraph_4_5_13 branchGraph_4_5_14 branchGraph_4_5_15

private theorem branchGraph_4_6 :
    blocks 66 graphPath 2 [15420, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_7 :
    blocks 66 graphPath 2 [38550, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_8 :
    blocks 66 graphPath 2 [65280, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_9 :
    blocks 66 graphPath 2 [21930, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_10_0 :
    blocks 66 graphPath 1 [0, 13260, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_10_1 :
    blocks 66 graphPath 1 [43690, 13260, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_10_2 :
    blocks 66 graphPath 1 [52428, 13260, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_10_3 :
    blocks 66 graphPath 1 [26214, 13260, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_10_4 :
    blocks 66 graphPath 1 [61680, 13260, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_10_5 :
    blocks 66 graphPath 1 [23130, 13260, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_10_6 :
    blocks 66 graphPath 1 [15420, 13260, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_10_7 :
    blocks 66 graphPath 1 [38550, 13260, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_10_8 :
    blocks 66 graphPath 1 [65280, 13260, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_10_9 :
    blocks 66 graphPath 1 [21930, 13260, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_10_10 :
    blocks 66 graphPath 1 [13260, 13260, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_10_11 :
    blocks 66 graphPath 1 [39270, 13260, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_10_12 :
    blocks 66 graphPath 1 [4080, 13260, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_10_13 :
    blocks 66 graphPath 1 [42330, 13260, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_10_14 :
    blocks 66 graphPath 1 [49980, 13260, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_10_15 :
    blocks 66 graphPath 1 [27030, 13260, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_10 :
    blocks 66 graphPath 2 [13260, 61680] = true :=
  merge graphPath 1 [13260, 61680]
    branchGraph_4_10_0 branchGraph_4_10_1 branchGraph_4_10_2 branchGraph_4_10_3
    branchGraph_4_10_4 branchGraph_4_10_5 branchGraph_4_10_6 branchGraph_4_10_7
    branchGraph_4_10_8 branchGraph_4_10_9 branchGraph_4_10_10 branchGraph_4_10_11
    branchGraph_4_10_12 branchGraph_4_10_13 branchGraph_4_10_14 branchGraph_4_10_15

private theorem branchGraph_4_11 :
    blocks 66 graphPath 2 [39270, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_12 :
    blocks 66 graphPath 2 [4080, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_13 :
    blocks 66 graphPath 2 [42330, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_14_0 :
    blocks 66 graphPath 1 [0, 49980, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_14_1 :
    blocks 66 graphPath 1 [43690, 49980, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_14_2 :
    blocks 66 graphPath 1 [52428, 49980, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_14_3 :
    blocks 66 graphPath 1 [26214, 49980, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_14_4 :
    blocks 66 graphPath 1 [61680, 49980, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_14_5 :
    blocks 66 graphPath 1 [23130, 49980, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_14_6 :
    blocks 66 graphPath 1 [15420, 49980, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_14_7 :
    blocks 66 graphPath 1 [38550, 49980, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_14_8 :
    blocks 66 graphPath 1 [65280, 49980, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_14_9 :
    blocks 66 graphPath 1 [21930, 49980, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_14_10 :
    blocks 66 graphPath 1 [13260, 49980, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_14_11 :
    blocks 66 graphPath 1 [39270, 49980, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_14_12 :
    blocks 66 graphPath 1 [4080, 49980, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_14_13 :
    blocks 66 graphPath 1 [42330, 49980, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_14_14 :
    blocks 66 graphPath 1 [49980, 49980, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_14_15 :
    blocks 66 graphPath 1 [27030, 49980, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_14 :
    blocks 66 graphPath 2 [49980, 61680] = true :=
  merge graphPath 1 [49980, 61680]
    branchGraph_4_14_0 branchGraph_4_14_1 branchGraph_4_14_2 branchGraph_4_14_3
    branchGraph_4_14_4 branchGraph_4_14_5 branchGraph_4_14_6 branchGraph_4_14_7
    branchGraph_4_14_8 branchGraph_4_14_9 branchGraph_4_14_10 branchGraph_4_14_11
    branchGraph_4_14_12 branchGraph_4_14_13 branchGraph_4_14_14 branchGraph_4_14_15

private theorem branchGraph_4_15_0 :
    blocks 66 graphPath 1 [0, 27030, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_15_1 :
    blocks 66 graphPath 1 [43690, 27030, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_15_2 :
    blocks 66 graphPath 1 [52428, 27030, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_15_3 :
    blocks 66 graphPath 1 [26214, 27030, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_15_4 :
    blocks 66 graphPath 1 [61680, 27030, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_15_5 :
    blocks 66 graphPath 1 [23130, 27030, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_15_6 :
    blocks 66 graphPath 1 [15420, 27030, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_15_7 :
    blocks 66 graphPath 1 [38550, 27030, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_15_8 :
    blocks 66 graphPath 1 [65280, 27030, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_15_9 :
    blocks 66 graphPath 1 [21930, 27030, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_15_10 :
    blocks 66 graphPath 1 [13260, 27030, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_15_11 :
    blocks 66 graphPath 1 [39270, 27030, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_15_12 :
    blocks 66 graphPath 1 [4080, 27030, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_15_13 :
    blocks 66 graphPath 1 [42330, 27030, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_15_14 :
    blocks 66 graphPath 1 [49980, 27030, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_15_15 :
    blocks 66 graphPath 1 [27030, 27030, 61680] = true :=
  by kernel_check_true

private theorem branchGraph_4_15 :
    blocks 66 graphPath 2 [27030, 61680] = true :=
  merge graphPath 1 [27030, 61680]
    branchGraph_4_15_0 branchGraph_4_15_1 branchGraph_4_15_2 branchGraph_4_15_3
    branchGraph_4_15_4 branchGraph_4_15_5 branchGraph_4_15_6 branchGraph_4_15_7
    branchGraph_4_15_8 branchGraph_4_15_9 branchGraph_4_15_10 branchGraph_4_15_11
    branchGraph_4_15_12 branchGraph_4_15_13 branchGraph_4_15_14 branchGraph_4_15_15

theorem branchGraph_4 :
    blocks 66 graphPath 3 [61680] = true :=
  merge graphPath 2 [61680]
    branchGraph_4_0 branchGraph_4_1 branchGraph_4_2 branchGraph_4_3
    branchGraph_4_4 branchGraph_4_5 branchGraph_4_6 branchGraph_4_7
    branchGraph_4_8 branchGraph_4_9 branchGraph_4_10 branchGraph_4_11
    branchGraph_4_12 branchGraph_4_13 branchGraph_4_14 branchGraph_4_15

end Levine.RankSeven.Two.Full
