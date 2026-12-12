import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchScore_7_0 :
    blocks 66 pricePath 2 [0, 38550] = true :=
  by kernel_check_true

private theorem branchScore_7_1 :
    blocks 66 pricePath 2 [43690, 38550] = true :=
  by kernel_check_true

private theorem branchScore_7_2 :
    blocks 66 pricePath 2 [52428, 38550] = true :=
  by kernel_check_true

private theorem branchScore_7_3 :
    blocks 66 pricePath 2 [26214, 38550] = true :=
  by kernel_check_true

private theorem branchScore_7_4 :
    blocks 66 pricePath 2 [61680, 38550] = true :=
  by kernel_check_true

private theorem branchScore_7_5 :
    blocks 66 pricePath 2 [23130, 38550] = true :=
  by kernel_check_true

private theorem branchScore_7_6 :
    blocks 66 pricePath 2 [15420, 38550] = true :=
  by kernel_check_true

private theorem branchScore_7_7 :
    blocks 66 pricePath 2 [38550, 38550] = true :=
  by kernel_check_true

private theorem branchScore_7_8 :
    blocks 66 pricePath 2 [65280, 38550] = true :=
  by kernel_check_true

private theorem branchScore_7_9 :
    blocks 66 pricePath 2 [21930, 38550] = true :=
  by kernel_check_true

private theorem branchScore_7_10 :
    blocks 66 pricePath 2 [13260, 38550] = true :=
  by kernel_check_true

private theorem branchScore_7_11 :
    blocks 66 pricePath 2 [39270, 38550] = true :=
  by kernel_check_true

private theorem branchScore_7_12 :
    blocks 66 pricePath 2 [4080, 38550] = true :=
  by kernel_check_true

private theorem branchScore_7_13 :
    blocks 66 pricePath 2 [42330, 38550] = true :=
  by kernel_check_true

private theorem branchScore_7_14 :
    blocks 66 pricePath 2 [49980, 38550] = true :=
  by kernel_check_true

private theorem branchScore_7_15 :
    blocks 66 pricePath 2 [27030, 38550] = true :=
  by kernel_check_true

theorem branchScore_7 :
    blocks 66 pricePath 3 [38550] = true :=
  merge pricePath 2 [38550]
    branchScore_7_0 branchScore_7_1 branchScore_7_2 branchScore_7_3
    branchScore_7_4 branchScore_7_5 branchScore_7_6 branchScore_7_7
    branchScore_7_8 branchScore_7_9 branchScore_7_10 branchScore_7_11
    branchScore_7_12 branchScore_7_13 branchScore_7_14 branchScore_7_15

end Levine.RankSeven.Two.Full
