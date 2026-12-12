import Levine.RankSevenTwo.FullTree

namespace Levine.RankSeven.Two.Full
open ChartWalsh LiftBatch LiftBatch.Exceptions

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem branchScore_1_0 :
    blocks 66 pricePath 2 [0, 43690] = true :=
  by kernel_check_true

private theorem branchScore_1_1 :
    blocks 66 pricePath 2 [43690, 43690] = true :=
  by kernel_check_true

private theorem branchScore_1_2 :
    blocks 66 pricePath 2 [52428, 43690] = true :=
  by kernel_check_true

private theorem branchScore_1_3 :
    blocks 66 pricePath 2 [26214, 43690] = true :=
  by kernel_check_true

private theorem branchScore_1_4 :
    blocks 66 pricePath 2 [61680, 43690] = true :=
  by kernel_check_true

private theorem branchScore_1_5 :
    blocks 66 pricePath 2 [23130, 43690] = true :=
  by kernel_check_true

private theorem branchScore_1_6 :
    blocks 66 pricePath 2 [15420, 43690] = true :=
  by kernel_check_true

private theorem branchScore_1_7 :
    blocks 66 pricePath 2 [38550, 43690] = true :=
  by kernel_check_true

private theorem branchScore_1_8 :
    blocks 66 pricePath 2 [65280, 43690] = true :=
  by kernel_check_true

private theorem branchScore_1_9 :
    blocks 66 pricePath 2 [21930, 43690] = true :=
  by kernel_check_true

private theorem branchScore_1_10 :
    blocks 66 pricePath 2 [13260, 43690] = true :=
  by kernel_check_true

private theorem branchScore_1_11 :
    blocks 66 pricePath 2 [39270, 43690] = true :=
  by kernel_check_true

private theorem branchScore_1_12 :
    blocks 66 pricePath 2 [4080, 43690] = true :=
  by kernel_check_true

private theorem branchScore_1_13 :
    blocks 66 pricePath 2 [42330, 43690] = true :=
  by kernel_check_true

private theorem branchScore_1_14 :
    blocks 66 pricePath 2 [49980, 43690] = true :=
  by kernel_check_true

private theorem branchScore_1_15 :
    blocks 66 pricePath 2 [27030, 43690] = true :=
  by kernel_check_true

theorem branchScore_1 :
    blocks 66 pricePath 3 [43690] = true :=
  merge pricePath 2 [43690]
    branchScore_1_0 branchScore_1_1 branchScore_1_2 branchScore_1_3
    branchScore_1_4 branchScore_1_5 branchScore_1_6 branchScore_1_7
    branchScore_1_8 branchScore_1_9 branchScore_1_10 branchScore_1_11
    branchScore_1_12 branchScore_1_13 branchScore_1_14 branchScore_1_15

end Levine.RankSeven.Two.Full
