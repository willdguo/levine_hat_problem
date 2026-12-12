import Levine.RankSevenFour.Bank
import Levine.RankSevenLiftBatch.EveryPrice

namespace Levine.RankSeven.Fourth

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem first : LiftBatch.EveryPrice.slice bank 66 0 = true := by kernel_check_true

end Levine.RankSeven.Fourth
