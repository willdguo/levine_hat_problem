import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchScore_15_0 :
    blocks 66 pricePath 2 [0, 27030] = true :=
  by kernel_check_true

private theorem branchScore_15_1 :
    blocks 66 pricePath 2 [43690, 27030] = true :=
  by kernel_check_true

private theorem branchScore_15_2 :
    blocks 66 pricePath 2 [52428, 27030] = true :=
  by kernel_check_true

private theorem branchScore_15_3 :
    blocks 66 pricePath 2 [26214, 27030] = true :=
  by kernel_check_true

private theorem branchScore_15_4 :
    blocks 66 pricePath 2 [61680, 27030] = true :=
  by kernel_check_true

private theorem branchScore_15_5 :
    blocks 66 pricePath 2 [23130, 27030] = true :=
  by kernel_check_true

private theorem branchScore_15_6 :
    blocks 66 pricePath 2 [15420, 27030] = true :=
  by kernel_check_true

private theorem branchScore_15_7 :
    blocks 66 pricePath 2 [38550, 27030] = true :=
  by kernel_check_true

private theorem branchScore_15_8 :
    blocks 66 pricePath 2 [65280, 27030] = true :=
  by kernel_check_true

private theorem branchScore_15_9 :
    blocks 66 pricePath 2 [21930, 27030] = true :=
  by kernel_check_true

private theorem branchScore_15_10 :
    blocks 66 pricePath 2 [13260, 27030] = true :=
  by kernel_check_true

private theorem branchScore_15_11 :
    blocks 66 pricePath 2 [39270, 27030] = true :=
  by kernel_check_true

private theorem branchScore_15_12 :
    blocks 66 pricePath 2 [4080, 27030] = true :=
  by kernel_check_true

private theorem branchScore_15_13 :
    blocks 66 pricePath 2 [42330, 27030] = true :=
  by kernel_check_true

private theorem branchScore_15_14 :
    blocks 66 pricePath 2 [49980, 27030] = true :=
  by kernel_check_true

private theorem branchScore_15_15 :
    blocks 66 pricePath 2 [27030, 27030] = true :=
  by kernel_check_true

theorem branchScore_15 :
    blocks 66 pricePath 3 [27030] = true :=
  merge pricePath 2 [27030]
    branchScore_15_0 branchScore_15_1 branchScore_15_2 branchScore_15_3
    branchScore_15_4 branchScore_15_5 branchScore_15_6 branchScore_15_7
    branchScore_15_8 branchScore_15_9 branchScore_15_10 branchScore_15_11
    branchScore_15_12 branchScore_15_13 branchScore_15_14 branchScore_15_15

end Levine.RankSeven.Two.Full
