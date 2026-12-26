import Levine.ChartWalshData.StreamCompact4_4406Parts.Segment50_53
import Levine.ChartWalshData.StreamCompact4_4406Parts.Segment53_56
import Levine.ChartWalshData.StreamCompact4_4406Parts.Segment56_59
import Levine.ChartWalshData.StreamCompact4_4406Parts.Segment59_62
import Levine.ChartWalshData.StreamCompact4_4406Parts.Segment62_65
import Levine.ChartWalshData.StreamCompact4_4406Parts.Segment65_67

namespace Levine.ChartWalshPrice.StreamCompact4_4406
open Adaptive SpaceCensus
open GraphCutSpan.Kernel ChartWalsh.Intervals

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem part50 : Segment testImage 50 67 :=
  (combine (combine piece50_53 (combine piece53_56 piece56_59)) (combine piece59_62 (combine piece62_65 piece65_67)))

end Levine.ChartWalshPrice.StreamCompact4_4406
