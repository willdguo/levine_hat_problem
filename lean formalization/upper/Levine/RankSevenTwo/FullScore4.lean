import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchScore_4_0 :
    blocks 66 pricePath 2 [0, 61680] = true :=
  by kernel_check_true

private theorem branchScore_4_1 :
    blocks 66 pricePath 2 [43690, 61680] = true :=
  by kernel_check_true

private theorem branchScore_4_2 :
    blocks 66 pricePath 2 [52428, 61680] = true :=
  by kernel_check_true

private theorem branchScore_4_3 :
    blocks 66 pricePath 2 [26214, 61680] = true :=
  by kernel_check_true

private theorem branchScore_4_4 :
    blocks 66 pricePath 2 [61680, 61680] = true :=
  by kernel_check_true

private theorem branchScore_4_5 :
    blocks 66 pricePath 2 [23130, 61680] = true :=
  by kernel_check_true

private theorem branchScore_4_6 :
    blocks 66 pricePath 2 [15420, 61680] = true :=
  by kernel_check_true

private theorem branchScore_4_7 :
    blocks 66 pricePath 2 [38550, 61680] = true :=
  by kernel_check_true

private theorem branchScore_4_8 :
    blocks 66 pricePath 2 [65280, 61680] = true :=
  by kernel_check_true

private theorem branchScore_4_9 :
    blocks 66 pricePath 2 [21930, 61680] = true :=
  by kernel_check_true

private theorem branchScore_4_10 :
    blocks 66 pricePath 2 [13260, 61680] = true :=
  by kernel_check_true

private theorem branchScore_4_11 :
    blocks 66 pricePath 2 [39270, 61680] = true :=
  by kernel_check_true

private theorem branchScore_4_12 :
    blocks 66 pricePath 2 [4080, 61680] = true :=
  by kernel_check_true

private theorem branchScore_4_13 :
    blocks 66 pricePath 2 [42330, 61680] = true :=
  by kernel_check_true

private theorem branchScore_4_14 :
    blocks 66 pricePath 2 [49980, 61680] = true :=
  by kernel_check_true

private theorem branchScore_4_15 :
    blocks 66 pricePath 2 [27030, 61680] = true :=
  by kernel_check_true

theorem branchScore_4 :
    blocks 66 pricePath 3 [61680] = true :=
  merge pricePath 2 [61680]
    branchScore_4_0 branchScore_4_1 branchScore_4_2 branchScore_4_3
    branchScore_4_4 branchScore_4_5 branchScore_4_6 branchScore_4_7
    branchScore_4_8 branchScore_4_9 branchScore_4_10 branchScore_4_11
    branchScore_4_12 branchScore_4_13 branchScore_4_14 branchScore_4_15

end Levine.RankSeven.Two.Full
