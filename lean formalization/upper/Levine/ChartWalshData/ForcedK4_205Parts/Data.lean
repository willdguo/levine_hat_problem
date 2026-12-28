import Levine.ChartWalshData.ForcedK4_205Parts.DataPrices
import Levine.ChartWalshData.ForcedK4_205Parts.DataChars
import Levine.ChartWalshData.ForcedK4_205Parts.DataChartCore
import Levine.ChartWalshData.ForcedK4_205Parts.DataSep
import Levine.ChartWalshData.ForcedK4_205Parts.DataScore

namespace Levine.ChartWalshPrice.ForcedK4_205
open Adaptive SpaceCensus GraphCutSpan.Kernel ChartWalsh.Intervals
open Levine.ChartForcedK4
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def guard (_ m : ℕ) := core.paid m

theorem guard_ok : Pivot.Spaces.Safe 4 205 guard := core.safe 205 chars chartCore sep score

def testImage := atIndex (Pivot.Spaces.test 4 plan guard hints)


end Levine.ChartWalshPrice.ForcedK4_205
