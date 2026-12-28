import Levine.ChartWalshData.SignedPivot6_233TinyBatched.Batch027

namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny52_9_ok : Payments.tinyCheck 6 scheme52 (pool.extend plan 52) paidTiny52_9 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny52_9_paid : Payments.Paid rotation6 scheme52 (pool.extend plan 52) (Payments.tinyMask paidTiny52_9) :=
  Payments.tinyPaid paidTiny52_9 paidTiny52_9_ok

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidTiny52_10 : Payments.Tiny := [
  (37, [156439, 180375, 180694, 184727, 184790, 186188, 225420, 227148, 230239, 230593, 230594, 249996]),
  (60, [156888, 178008, 185560, 190296, 210776, 218328, 223064, 255192]),
  (50, [25816, 26456, 79704, 120024]),
  (18, [16791, 20887, 41367, 45463]),
  (61, [209119, 209666, 226050]),
  (33, [162102, 162228]),
  (19, [58562, 59212]),
  (20, [83138, 108364]),
  (21, [87234, 112460]),
  (22, [62658, 63308]),
  (23, [62604, 63234]),
  (24, [82390, 106966]),
  (43, [39354]),
  (25, [86486]),
  (62, [186177]),
  (63, [190273]),
  (64, [23222]),
  (65, [181442])]

end Levine.ChartWalshPrice.SignedPivot6_233
