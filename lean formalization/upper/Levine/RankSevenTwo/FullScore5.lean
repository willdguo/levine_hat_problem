import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchScore_5_0 :
    blocks 66 pricePath 2 [0, 23130] = true :=
  by kernel_check_true

private theorem branchScore_5_1 :
    blocks 66 pricePath 2 [43690, 23130] = true :=
  by kernel_check_true

private theorem branchScore_5_2 :
    blocks 66 pricePath 2 [52428, 23130] = true :=
  by kernel_check_true

private theorem branchScore_5_3 :
    blocks 66 pricePath 2 [26214, 23130] = true :=
  by kernel_check_true

private theorem branchScore_5_4 :
    blocks 66 pricePath 2 [61680, 23130] = true :=
  by kernel_check_true

private theorem branchScore_5_5 :
    blocks 66 pricePath 2 [23130, 23130] = true :=
  by kernel_check_true

private theorem branchScore_5_6 :
    blocks 66 pricePath 2 [15420, 23130] = true :=
  by kernel_check_true

private theorem branchScore_5_7 :
    blocks 66 pricePath 2 [38550, 23130] = true :=
  by kernel_check_true

private theorem branchScore_5_8 :
    blocks 66 pricePath 2 [65280, 23130] = true :=
  by kernel_check_true

private theorem branchScore_5_9 :
    blocks 66 pricePath 2 [21930, 23130] = true :=
  by kernel_check_true

private theorem branchScore_5_10 :
    blocks 66 pricePath 2 [13260, 23130] = true :=
  by kernel_check_true

private theorem branchScore_5_11 :
    blocks 66 pricePath 2 [39270, 23130] = true :=
  by kernel_check_true

private theorem branchScore_5_12 :
    blocks 66 pricePath 2 [4080, 23130] = true :=
  by kernel_check_true

private theorem branchScore_5_13 :
    blocks 66 pricePath 2 [42330, 23130] = true :=
  by kernel_check_true

private theorem branchScore_5_14 :
    blocks 66 pricePath 2 [49980, 23130] = true :=
  by kernel_check_true

private theorem branchScore_5_15 :
    blocks 66 pricePath 2 [27030, 23130] = true :=
  by kernel_check_true

theorem branchScore_5 :
    blocks 66 pricePath 3 [23130] = true :=
  merge pricePath 2 [23130]
    branchScore_5_0 branchScore_5_1 branchScore_5_2 branchScore_5_3
    branchScore_5_4 branchScore_5_5 branchScore_5_6 branchScore_5_7
    branchScore_5_8 branchScore_5_9 branchScore_5_10 branchScore_5_11
    branchScore_5_12 branchScore_5_13 branchScore_5_14 branchScore_5_15

end Levine.RankSeven.Two.Full
