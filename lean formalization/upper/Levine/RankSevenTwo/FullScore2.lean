import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchScore_2_0 :
    blocks 66 pricePath 2 [0, 52428] = true :=
  by kernel_check_true

private theorem branchScore_2_1 :
    blocks 66 pricePath 2 [43690, 52428] = true :=
  by kernel_check_true

private theorem branchScore_2_2 :
    blocks 66 pricePath 2 [52428, 52428] = true :=
  by kernel_check_true

private theorem branchScore_2_3 :
    blocks 66 pricePath 2 [26214, 52428] = true :=
  by kernel_check_true

private theorem branchScore_2_4 :
    blocks 66 pricePath 2 [61680, 52428] = true :=
  by kernel_check_true

private theorem branchScore_2_5 :
    blocks 66 pricePath 2 [23130, 52428] = true :=
  by kernel_check_true

private theorem branchScore_2_6 :
    blocks 66 pricePath 2 [15420, 52428] = true :=
  by kernel_check_true

private theorem branchScore_2_7 :
    blocks 66 pricePath 2 [38550, 52428] = true :=
  by kernel_check_true

private theorem branchScore_2_8 :
    blocks 66 pricePath 2 [65280, 52428] = true :=
  by kernel_check_true

private theorem branchScore_2_9 :
    blocks 66 pricePath 2 [21930, 52428] = true :=
  by kernel_check_true

private theorem branchScore_2_10 :
    blocks 66 pricePath 2 [13260, 52428] = true :=
  by kernel_check_true

private theorem branchScore_2_11 :
    blocks 66 pricePath 2 [39270, 52428] = true :=
  by kernel_check_true

private theorem branchScore_2_12 :
    blocks 66 pricePath 2 [4080, 52428] = true :=
  by kernel_check_true

private theorem branchScore_2_13 :
    blocks 66 pricePath 2 [42330, 52428] = true :=
  by kernel_check_true

private theorem branchScore_2_14 :
    blocks 66 pricePath 2 [49980, 52428] = true :=
  by kernel_check_true

private theorem branchScore_2_15 :
    blocks 66 pricePath 2 [27030, 52428] = true :=
  by kernel_check_true

theorem branchScore_2 :
    blocks 66 pricePath 3 [52428] = true :=
  merge pricePath 2 [52428]
    branchScore_2_0 branchScore_2_1 branchScore_2_2 branchScore_2_3
    branchScore_2_4 branchScore_2_5 branchScore_2_6 branchScore_2_7
    branchScore_2_8 branchScore_2_9 branchScore_2_10 branchScore_2_11
    branchScore_2_12 branchScore_2_13 branchScore_2_14 branchScore_2_15

end Levine.RankSeven.Two.Full
