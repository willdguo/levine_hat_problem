import Levine.RankSevenThirteen.Bank
import Levine.RankSevenLiftBatch.Full

namespace Levine.RankSeven.Thirteen

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem first : LiftBatch.slice prices 66 0 = true := by kernel_check_true

end Levine.RankSeven.Thirteen
