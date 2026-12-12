import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchScore_6_0 :
    blocks 66 pricePath 2 [0, 15420] = true :=
  by kernel_check_true

private theorem branchScore_6_1 :
    blocks 66 pricePath 2 [43690, 15420] = true :=
  by kernel_check_true

private theorem branchScore_6_2 :
    blocks 66 pricePath 2 [52428, 15420] = true :=
  by kernel_check_true

private theorem branchScore_6_3 :
    blocks 66 pricePath 2 [26214, 15420] = true :=
  by kernel_check_true

private theorem branchScore_6_4 :
    blocks 66 pricePath 2 [61680, 15420] = true :=
  by kernel_check_true

private theorem branchScore_6_5 :
    blocks 66 pricePath 2 [23130, 15420] = true :=
  by kernel_check_true

private theorem branchScore_6_6 :
    blocks 66 pricePath 2 [15420, 15420] = true :=
  by kernel_check_true

private theorem branchScore_6_7 :
    blocks 66 pricePath 2 [38550, 15420] = true :=
  by kernel_check_true

private theorem branchScore_6_8 :
    blocks 66 pricePath 2 [65280, 15420] = true :=
  by kernel_check_true

private theorem branchScore_6_9 :
    blocks 66 pricePath 2 [21930, 15420] = true :=
  by kernel_check_true

private theorem branchScore_6_10 :
    blocks 66 pricePath 2 [13260, 15420] = true :=
  by kernel_check_true

private theorem branchScore_6_11 :
    blocks 66 pricePath 2 [39270, 15420] = true :=
  by kernel_check_true

private theorem branchScore_6_12 :
    blocks 66 pricePath 2 [4080, 15420] = true :=
  by kernel_check_true

private theorem branchScore_6_13 :
    blocks 66 pricePath 2 [42330, 15420] = true :=
  by kernel_check_true

private theorem branchScore_6_14 :
    blocks 66 pricePath 2 [49980, 15420] = true :=
  by kernel_check_true

private theorem branchScore_6_15 :
    blocks 66 pricePath 2 [27030, 15420] = true :=
  by kernel_check_true

theorem branchScore_6 :
    blocks 66 pricePath 3 [15420] = true :=
  merge pricePath 2 [15420]
    branchScore_6_0 branchScore_6_1 branchScore_6_2 branchScore_6_3
    branchScore_6_4 branchScore_6_5 branchScore_6_6 branchScore_6_7
    branchScore_6_8 branchScore_6_9 branchScore_6_10 branchScore_6_11
    branchScore_6_12 branchScore_6_13 branchScore_6_14 branchScore_6_15

end Levine.RankSeven.Two.Full
