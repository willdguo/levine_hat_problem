import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment45_48
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment48_51
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment51_54
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment54_57
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment57_60
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment60_63
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment63_66
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Segment66_67

namespace Levine.ChartWalshPrice.StreamLinearPivot4_2051
open Adaptive SpaceCensus
open GraphCutSpan.Kernel ChartWalsh.Intervals

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem part45 : Segment testImage 45 67 :=
  (combine (combine (combine piece45_48 piece48_51) (combine piece51_54 piece54_57)) (combine (combine piece57_60 piece60_63) (combine piece63_66 piece66_67)))

end Levine.ChartWalshPrice.StreamLinearPivot4_2051
