import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchScore_0_0 :
    blocks 66 pricePath 2 [0, 0] = true :=
  by kernel_check_true

private theorem branchScore_0_1 :
    blocks 66 pricePath 2 [43690, 0] = true :=
  by kernel_check_true

private theorem branchScore_0_2 :
    blocks 66 pricePath 2 [52428, 0] = true :=
  by kernel_check_true

private theorem branchScore_0_3 :
    blocks 66 pricePath 2 [26214, 0] = true :=
  by kernel_check_true

private theorem branchScore_0_4 :
    blocks 66 pricePath 2 [61680, 0] = true :=
  by kernel_check_true

private theorem branchScore_0_5 :
    blocks 66 pricePath 2 [23130, 0] = true :=
  by kernel_check_true

private theorem branchScore_0_6 :
    blocks 66 pricePath 2 [15420, 0] = true :=
  by kernel_check_true

private theorem branchScore_0_7 :
    blocks 66 pricePath 2 [38550, 0] = true :=
  by kernel_check_true

private theorem branchScore_0_8 :
    blocks 66 pricePath 2 [65280, 0] = true :=
  by kernel_check_true

private theorem branchScore_0_9 :
    blocks 66 pricePath 2 [21930, 0] = true :=
  by kernel_check_true

private theorem branchScore_0_10 :
    blocks 66 pricePath 2 [13260, 0] = true :=
  by kernel_check_true

private theorem branchScore_0_11 :
    blocks 66 pricePath 2 [39270, 0] = true :=
  by kernel_check_true

private theorem branchScore_0_12 :
    blocks 66 pricePath 2 [4080, 0] = true :=
  by kernel_check_true

private theorem branchScore_0_13 :
    blocks 66 pricePath 2 [42330, 0] = true :=
  by kernel_check_true

private theorem branchScore_0_14 :
    blocks 66 pricePath 2 [49980, 0] = true :=
  by kernel_check_true

private theorem branchScore_0_15 :
    blocks 66 pricePath 2 [27030, 0] = true :=
  by kernel_check_true

theorem branchScore_0 :
    blocks 66 pricePath 3 [0] = true :=
  merge pricePath 2 [0]
    branchScore_0_0 branchScore_0_1 branchScore_0_2 branchScore_0_3
    branchScore_0_4 branchScore_0_5 branchScore_0_6 branchScore_0_7
    branchScore_0_8 branchScore_0_9 branchScore_0_10 branchScore_0_11
    branchScore_0_12 branchScore_0_13 branchScore_0_14 branchScore_0_15

end Levine.RankSeven.Two.Full
