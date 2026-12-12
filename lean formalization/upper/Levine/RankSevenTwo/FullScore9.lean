import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchScore_9_0 :
    blocks 66 pricePath 2 [0, 21930] = true :=
  by kernel_check_true

private theorem branchScore_9_1 :
    blocks 66 pricePath 2 [43690, 21930] = true :=
  by kernel_check_true

private theorem branchScore_9_2 :
    blocks 66 pricePath 2 [52428, 21930] = true :=
  by kernel_check_true

private theorem branchScore_9_3 :
    blocks 66 pricePath 2 [26214, 21930] = true :=
  by kernel_check_true

private theorem branchScore_9_4 :
    blocks 66 pricePath 2 [61680, 21930] = true :=
  by kernel_check_true

private theorem branchScore_9_5 :
    blocks 66 pricePath 2 [23130, 21930] = true :=
  by kernel_check_true

private theorem branchScore_9_6 :
    blocks 66 pricePath 2 [15420, 21930] = true :=
  by kernel_check_true

private theorem branchScore_9_7 :
    blocks 66 pricePath 2 [38550, 21930] = true :=
  by kernel_check_true

private theorem branchScore_9_8 :
    blocks 66 pricePath 2 [65280, 21930] = true :=
  by kernel_check_true

private theorem branchScore_9_9 :
    blocks 66 pricePath 2 [21930, 21930] = true :=
  by kernel_check_true

private theorem branchScore_9_10 :
    blocks 66 pricePath 2 [13260, 21930] = true :=
  by kernel_check_true

private theorem branchScore_9_11 :
    blocks 66 pricePath 2 [39270, 21930] = true :=
  by kernel_check_true

private theorem branchScore_9_12 :
    blocks 66 pricePath 2 [4080, 21930] = true :=
  by kernel_check_true

private theorem branchScore_9_13 :
    blocks 66 pricePath 2 [42330, 21930] = true :=
  by kernel_check_true

private theorem branchScore_9_14 :
    blocks 66 pricePath 2 [49980, 21930] = true :=
  by kernel_check_true

private theorem branchScore_9_15 :
    blocks 66 pricePath 2 [27030, 21930] = true :=
  by kernel_check_true

theorem branchScore_9 :
    blocks 66 pricePath 3 [21930] = true :=
  merge pricePath 2 [21930]
    branchScore_9_0 branchScore_9_1 branchScore_9_2 branchScore_9_3
    branchScore_9_4 branchScore_9_5 branchScore_9_6 branchScore_9_7
    branchScore_9_8 branchScore_9_9 branchScore_9_10 branchScore_9_11
    branchScore_9_12 branchScore_9_13 branchScore_9_14 branchScore_9_15

end Levine.RankSeven.Two.Full
