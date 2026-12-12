import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchScore_11_0 :
    blocks 66 pricePath 2 [0, 39270] = true :=
  by kernel_check_true

private theorem branchScore_11_1 :
    blocks 66 pricePath 2 [43690, 39270] = true :=
  by kernel_check_true

private theorem branchScore_11_2 :
    blocks 66 pricePath 2 [52428, 39270] = true :=
  by kernel_check_true

private theorem branchScore_11_3 :
    blocks 66 pricePath 2 [26214, 39270] = true :=
  by kernel_check_true

private theorem branchScore_11_4 :
    blocks 66 pricePath 2 [61680, 39270] = true :=
  by kernel_check_true

private theorem branchScore_11_5 :
    blocks 66 pricePath 2 [23130, 39270] = true :=
  by kernel_check_true

private theorem branchScore_11_6 :
    blocks 66 pricePath 2 [15420, 39270] = true :=
  by kernel_check_true

private theorem branchScore_11_7 :
    blocks 66 pricePath 2 [38550, 39270] = true :=
  by kernel_check_true

private theorem branchScore_11_8 :
    blocks 66 pricePath 2 [65280, 39270] = true :=
  by kernel_check_true

private theorem branchScore_11_9 :
    blocks 66 pricePath 2 [21930, 39270] = true :=
  by kernel_check_true

private theorem branchScore_11_10 :
    blocks 66 pricePath 2 [13260, 39270] = true :=
  by kernel_check_true

private theorem branchScore_11_11 :
    blocks 66 pricePath 2 [39270, 39270] = true :=
  by kernel_check_true

private theorem branchScore_11_12 :
    blocks 66 pricePath 2 [4080, 39270] = true :=
  by kernel_check_true

private theorem branchScore_11_13 :
    blocks 66 pricePath 2 [42330, 39270] = true :=
  by kernel_check_true

private theorem branchScore_11_14 :
    blocks 66 pricePath 2 [49980, 39270] = true :=
  by kernel_check_true

private theorem branchScore_11_15 :
    blocks 66 pricePath 2 [27030, 39270] = true :=
  by kernel_check_true

theorem branchScore_11 :
    blocks 66 pricePath 3 [39270] = true :=
  merge pricePath 2 [39270]
    branchScore_11_0 branchScore_11_1 branchScore_11_2 branchScore_11_3
    branchScore_11_4 branchScore_11_5 branchScore_11_6 branchScore_11_7
    branchScore_11_8 branchScore_11_9 branchScore_11_10 branchScore_11_11
    branchScore_11_12 branchScore_11_13 branchScore_11_14 branchScore_11_15

end Levine.RankSeven.Two.Full
