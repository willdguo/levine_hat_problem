import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchScore_3_0 :
    blocks 66 pricePath 2 [0, 26214] = true :=
  by kernel_check_true

private theorem branchScore_3_1 :
    blocks 66 pricePath 2 [43690, 26214] = true :=
  by kernel_check_true

private theorem branchScore_3_2 :
    blocks 66 pricePath 2 [52428, 26214] = true :=
  by kernel_check_true

private theorem branchScore_3_3 :
    blocks 66 pricePath 2 [26214, 26214] = true :=
  by kernel_check_true

private theorem branchScore_3_4 :
    blocks 66 pricePath 2 [61680, 26214] = true :=
  by kernel_check_true

private theorem branchScore_3_5 :
    blocks 66 pricePath 2 [23130, 26214] = true :=
  by kernel_check_true

private theorem branchScore_3_6 :
    blocks 66 pricePath 2 [15420, 26214] = true :=
  by kernel_check_true

private theorem branchScore_3_7 :
    blocks 66 pricePath 2 [38550, 26214] = true :=
  by kernel_check_true

private theorem branchScore_3_8 :
    blocks 66 pricePath 2 [65280, 26214] = true :=
  by kernel_check_true

private theorem branchScore_3_9 :
    blocks 66 pricePath 2 [21930, 26214] = true :=
  by kernel_check_true

private theorem branchScore_3_10 :
    blocks 66 pricePath 2 [13260, 26214] = true :=
  by kernel_check_true

private theorem branchScore_3_11 :
    blocks 66 pricePath 2 [39270, 26214] = true :=
  by kernel_check_true

private theorem branchScore_3_12 :
    blocks 66 pricePath 2 [4080, 26214] = true :=
  by kernel_check_true

private theorem branchScore_3_13 :
    blocks 66 pricePath 2 [42330, 26214] = true :=
  by kernel_check_true

private theorem branchScore_3_14 :
    blocks 66 pricePath 2 [49980, 26214] = true :=
  by kernel_check_true

private theorem branchScore_3_15 :
    blocks 66 pricePath 2 [27030, 26214] = true :=
  by kernel_check_true

theorem branchScore_3 :
    blocks 66 pricePath 3 [26214] = true :=
  merge pricePath 2 [26214]
    branchScore_3_0 branchScore_3_1 branchScore_3_2 branchScore_3_3
    branchScore_3_4 branchScore_3_5 branchScore_3_6 branchScore_3_7
    branchScore_3_8 branchScore_3_9 branchScore_3_10 branchScore_3_11
    branchScore_3_12 branchScore_3_13 branchScore_3_14 branchScore_3_15

end Levine.RankSeven.Two.Full
