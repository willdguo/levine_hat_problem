import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchScore_8_0 :
    blocks 66 pricePath 2 [0, 65280] = true :=
  by kernel_check_true

private theorem branchScore_8_1 :
    blocks 66 pricePath 2 [43690, 65280] = true :=
  by kernel_check_true

private theorem branchScore_8_2 :
    blocks 66 pricePath 2 [52428, 65280] = true :=
  by kernel_check_true

private theorem branchScore_8_3 :
    blocks 66 pricePath 2 [26214, 65280] = true :=
  by kernel_check_true

private theorem branchScore_8_4 :
    blocks 66 pricePath 2 [61680, 65280] = true :=
  by kernel_check_true

private theorem branchScore_8_5 :
    blocks 66 pricePath 2 [23130, 65280] = true :=
  by kernel_check_true

private theorem branchScore_8_6 :
    blocks 66 pricePath 2 [15420, 65280] = true :=
  by kernel_check_true

private theorem branchScore_8_7 :
    blocks 66 pricePath 2 [38550, 65280] = true :=
  by kernel_check_true

private theorem branchScore_8_8 :
    blocks 66 pricePath 2 [65280, 65280] = true :=
  by kernel_check_true

private theorem branchScore_8_9 :
    blocks 66 pricePath 2 [21930, 65280] = true :=
  by kernel_check_true

private theorem branchScore_8_10 :
    blocks 66 pricePath 2 [13260, 65280] = true :=
  by kernel_check_true

private theorem branchScore_8_11 :
    blocks 66 pricePath 2 [39270, 65280] = true :=
  by kernel_check_true

private theorem branchScore_8_12 :
    blocks 66 pricePath 2 [4080, 65280] = true :=
  by kernel_check_true

private theorem branchScore_8_13 :
    blocks 66 pricePath 2 [42330, 65280] = true :=
  by kernel_check_true

private theorem branchScore_8_14 :
    blocks 66 pricePath 2 [49980, 65280] = true :=
  by kernel_check_true

private theorem branchScore_8_15 :
    blocks 66 pricePath 2 [27030, 65280] = true :=
  by kernel_check_true

theorem branchScore_8 :
    blocks 66 pricePath 3 [65280] = true :=
  merge pricePath 2 [65280]
    branchScore_8_0 branchScore_8_1 branchScore_8_2 branchScore_8_3
    branchScore_8_4 branchScore_8_5 branchScore_8_6 branchScore_8_7
    branchScore_8_8 branchScore_8_9 branchScore_8_10 branchScore_8_11
    branchScore_8_12 branchScore_8_13 branchScore_8_14 branchScore_8_15

end Levine.RankSeven.Two.Full
