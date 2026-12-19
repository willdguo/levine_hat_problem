import Levine.LocalDoubleFastSound
import Levine.LocalDoubleGeometrySix

namespace Levine.LocalDoubleCut.Fast

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem agrees_six : Agrees six := by
  constructor <;> decide +kernel

end Levine.LocalDoubleCut.Fast
