import Levine.ChartWalshData.ForcedK4_96Parts.DataLiterals

namespace Levine.ChartWalshPrice.ForcedK4_96
open Adaptive SpaceCensus GraphCutSpan.Kernel ChartWalsh.Intervals
open Levine.ChartForcedK4
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem sep : core.sepValid 96 = true := by kernel_check_true
end Levine.ChartWalshPrice.ForcedK4_96
