import Levine.LocalDoubleFastSound
import Levine.LocalDoubleGeometry

namespace Levine.LocalDoubleCut.Fast

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem agrees_four : Agrees four := by
  constructor <;> decide +kernel

theorem agrees_five : Agrees five := by
  constructor <;> decide +kernel

end Levine.LocalDoubleCut.Fast
