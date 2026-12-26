import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Data

namespace Levine.ChartWalshPrice.StreamWeightedPivot4_242
open Adaptive SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def sections : Array (List (LocalDoubleCut.Polar.LinearGroup 4)) := #[
  ]

def route := Pivot.Spaces.alternate (evidence.cached scores 242) (Pivot.linearCheck 242 sections)

end Levine.ChartWalshPrice.StreamWeightedPivot4_242
