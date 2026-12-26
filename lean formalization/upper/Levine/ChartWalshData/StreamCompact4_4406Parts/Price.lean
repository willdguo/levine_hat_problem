import Levine.ChartWalshData.StreamCompact4_4406Parts.PlanData

namespace Levine.ChartWalshPrice.StreamCompact4_4406
open Adaptive SpaceCensus
open GraphCutSpan.Kernel ChartWalsh.Intervals

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_prices : fastValid 4 4406 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.StreamCompact4_4406
