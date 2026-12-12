import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchScore_10_0 :
    blocks 66 pricePath 2 [0, 13260] = true :=
  by kernel_check_true

private theorem branchScore_10_1 :
    blocks 66 pricePath 2 [43690, 13260] = true :=
  by kernel_check_true

private theorem branchScore_10_2 :
    blocks 66 pricePath 2 [52428, 13260] = true :=
  by kernel_check_true

private theorem branchScore_10_3 :
    blocks 66 pricePath 2 [26214, 13260] = true :=
  by kernel_check_true

private theorem branchScore_10_4 :
    blocks 66 pricePath 2 [61680, 13260] = true :=
  by kernel_check_true

private theorem branchScore_10_5 :
    blocks 66 pricePath 2 [23130, 13260] = true :=
  by kernel_check_true

private theorem branchScore_10_6 :
    blocks 66 pricePath 2 [15420, 13260] = true :=
  by kernel_check_true

private theorem branchScore_10_7 :
    blocks 66 pricePath 2 [38550, 13260] = true :=
  by kernel_check_true

private theorem branchScore_10_8 :
    blocks 66 pricePath 2 [65280, 13260] = true :=
  by kernel_check_true

private theorem branchScore_10_9 :
    blocks 66 pricePath 2 [21930, 13260] = true :=
  by kernel_check_true

private theorem branchScore_10_10 :
    blocks 66 pricePath 2 [13260, 13260] = true :=
  by kernel_check_true

private theorem branchScore_10_11 :
    blocks 66 pricePath 2 [39270, 13260] = true :=
  by kernel_check_true

private theorem branchScore_10_12 :
    blocks 66 pricePath 2 [4080, 13260] = true :=
  by kernel_check_true

private theorem branchScore_10_13 :
    blocks 66 pricePath 2 [42330, 13260] = true :=
  by kernel_check_true

private theorem branchScore_10_14 :
    blocks 66 pricePath 2 [49980, 13260] = true :=
  by kernel_check_true

private theorem branchScore_10_15 :
    blocks 66 pricePath 2 [27030, 13260] = true :=
  by kernel_check_true

theorem branchScore_10 :
    blocks 66 pricePath 3 [13260] = true :=
  merge pricePath 2 [13260]
    branchScore_10_0 branchScore_10_1 branchScore_10_2 branchScore_10_3
    branchScore_10_4 branchScore_10_5 branchScore_10_6 branchScore_10_7
    branchScore_10_8 branchScore_10_9 branchScore_10_10 branchScore_10_11
    branchScore_10_12 branchScore_10_13 branchScore_10_14 branchScore_10_15

end Levine.RankSeven.Two.Full
