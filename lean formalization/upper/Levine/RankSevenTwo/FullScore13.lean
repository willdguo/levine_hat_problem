import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchScore_13_0 :
    blocks 66 pricePath 2 [0, 42330] = true :=
  by kernel_check_true

private theorem branchScore_13_1 :
    blocks 66 pricePath 2 [43690, 42330] = true :=
  by kernel_check_true

private theorem branchScore_13_2 :
    blocks 66 pricePath 2 [52428, 42330] = true :=
  by kernel_check_true

private theorem branchScore_13_3 :
    blocks 66 pricePath 2 [26214, 42330] = true :=
  by kernel_check_true

private theorem branchScore_13_4 :
    blocks 66 pricePath 2 [61680, 42330] = true :=
  by kernel_check_true

private theorem branchScore_13_5 :
    blocks 66 pricePath 2 [23130, 42330] = true :=
  by kernel_check_true

private theorem branchScore_13_6 :
    blocks 66 pricePath 2 [15420, 42330] = true :=
  by kernel_check_true

private theorem branchScore_13_7 :
    blocks 66 pricePath 2 [38550, 42330] = true :=
  by kernel_check_true

private theorem branchScore_13_8 :
    blocks 66 pricePath 2 [65280, 42330] = true :=
  by kernel_check_true

private theorem branchScore_13_9 :
    blocks 66 pricePath 2 [21930, 42330] = true :=
  by kernel_check_true

private theorem branchScore_13_10 :
    blocks 66 pricePath 2 [13260, 42330] = true :=
  by kernel_check_true

private theorem branchScore_13_11 :
    blocks 66 pricePath 2 [39270, 42330] = true :=
  by kernel_check_true

private theorem branchScore_13_12 :
    blocks 66 pricePath 2 [4080, 42330] = true :=
  by kernel_check_true

private theorem branchScore_13_13 :
    blocks 66 pricePath 2 [42330, 42330] = true :=
  by kernel_check_true

private theorem branchScore_13_14 :
    blocks 66 pricePath 2 [49980, 42330] = true :=
  by kernel_check_true

private theorem branchScore_13_15 :
    blocks 66 pricePath 2 [27030, 42330] = true :=
  by kernel_check_true

theorem branchScore_13 :
    blocks 66 pricePath 3 [42330] = true :=
  merge pricePath 2 [42330]
    branchScore_13_0 branchScore_13_1 branchScore_13_2 branchScore_13_3
    branchScore_13_4 branchScore_13_5 branchScore_13_6 branchScore_13_7
    branchScore_13_8 branchScore_13_9 branchScore_13_10 branchScore_13_11
    branchScore_13_12 branchScore_13_13 branchScore_13_14 branchScore_13_15

end Levine.RankSeven.Two.Full
