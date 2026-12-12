import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchScore_14_0 :
    blocks 66 pricePath 2 [0, 49980] = true :=
  by kernel_check_true

private theorem branchScore_14_1 :
    blocks 66 pricePath 2 [43690, 49980] = true :=
  by kernel_check_true

private theorem branchScore_14_2 :
    blocks 66 pricePath 2 [52428, 49980] = true :=
  by kernel_check_true

private theorem branchScore_14_3 :
    blocks 66 pricePath 2 [26214, 49980] = true :=
  by kernel_check_true

private theorem branchScore_14_4 :
    blocks 66 pricePath 2 [61680, 49980] = true :=
  by kernel_check_true

private theorem branchScore_14_5 :
    blocks 66 pricePath 2 [23130, 49980] = true :=
  by kernel_check_true

private theorem branchScore_14_6 :
    blocks 66 pricePath 2 [15420, 49980] = true :=
  by kernel_check_true

private theorem branchScore_14_7 :
    blocks 66 pricePath 2 [38550, 49980] = true :=
  by kernel_check_true

private theorem branchScore_14_8 :
    blocks 66 pricePath 2 [65280, 49980] = true :=
  by kernel_check_true

private theorem branchScore_14_9 :
    blocks 66 pricePath 2 [21930, 49980] = true :=
  by kernel_check_true

private theorem branchScore_14_10 :
    blocks 66 pricePath 2 [13260, 49980] = true :=
  by kernel_check_true

private theorem branchScore_14_11 :
    blocks 66 pricePath 2 [39270, 49980] = true :=
  by kernel_check_true

private theorem branchScore_14_12 :
    blocks 66 pricePath 2 [4080, 49980] = true :=
  by kernel_check_true

private theorem branchScore_14_13 :
    blocks 66 pricePath 2 [42330, 49980] = true :=
  by kernel_check_true

private theorem branchScore_14_14 :
    blocks 66 pricePath 2 [49980, 49980] = true :=
  by kernel_check_true

private theorem branchScore_14_15 :
    blocks 66 pricePath 2 [27030, 49980] = true :=
  by kernel_check_true

theorem branchScore_14 :
    blocks 66 pricePath 3 [49980] = true :=
  merge pricePath 2 [49980]
    branchScore_14_0 branchScore_14_1 branchScore_14_2 branchScore_14_3
    branchScore_14_4 branchScore_14_5 branchScore_14_6 branchScore_14_7
    branchScore_14_8 branchScore_14_9 branchScore_14_10 branchScore_14_11
    branchScore_14_12 branchScore_14_13 branchScore_14_14 branchScore_14_15

end Levine.RankSeven.Two.Full
