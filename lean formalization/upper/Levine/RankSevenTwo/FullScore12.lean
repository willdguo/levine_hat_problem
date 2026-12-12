import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchScore_12_0 :
    blocks 66 pricePath 2 [0, 4080] = true :=
  by kernel_check_true

private theorem branchScore_12_1 :
    blocks 66 pricePath 2 [43690, 4080] = true :=
  by kernel_check_true

private theorem branchScore_12_2 :
    blocks 66 pricePath 2 [52428, 4080] = true :=
  by kernel_check_true

private theorem branchScore_12_3 :
    blocks 66 pricePath 2 [26214, 4080] = true :=
  by kernel_check_true

private theorem branchScore_12_4 :
    blocks 66 pricePath 2 [61680, 4080] = true :=
  by kernel_check_true

private theorem branchScore_12_5 :
    blocks 66 pricePath 2 [23130, 4080] = true :=
  by kernel_check_true

private theorem branchScore_12_6 :
    blocks 66 pricePath 2 [15420, 4080] = true :=
  by kernel_check_true

private theorem branchScore_12_7 :
    blocks 66 pricePath 2 [38550, 4080] = true :=
  by kernel_check_true

private theorem branchScore_12_8 :
    blocks 66 pricePath 2 [65280, 4080] = true :=
  by kernel_check_true

private theorem branchScore_12_9 :
    blocks 66 pricePath 2 [21930, 4080] = true :=
  by kernel_check_true

private theorem branchScore_12_10 :
    blocks 66 pricePath 2 [13260, 4080] = true :=
  by kernel_check_true

private theorem branchScore_12_11 :
    blocks 66 pricePath 2 [39270, 4080] = true :=
  by kernel_check_true

private theorem branchScore_12_12 :
    blocks 66 pricePath 2 [4080, 4080] = true :=
  by kernel_check_true

private theorem branchScore_12_13 :
    blocks 66 pricePath 2 [42330, 4080] = true :=
  by kernel_check_true

private theorem branchScore_12_14 :
    blocks 66 pricePath 2 [49980, 4080] = true :=
  by kernel_check_true

private theorem branchScore_12_15 :
    blocks 66 pricePath 2 [27030, 4080] = true :=
  by kernel_check_true

theorem branchScore_12 :
    blocks 66 pricePath 3 [4080] = true :=
  merge pricePath 2 [4080]
    branchScore_12_0 branchScore_12_1 branchScore_12_2 branchScore_12_3
    branchScore_12_4 branchScore_12_5 branchScore_12_6 branchScore_12_7
    branchScore_12_8 branchScore_12_9 branchScore_12_10 branchScore_12_11
    branchScore_12_12 branchScore_12_13 branchScore_12_14 branchScore_12_15

end Levine.RankSeven.Two.Full
