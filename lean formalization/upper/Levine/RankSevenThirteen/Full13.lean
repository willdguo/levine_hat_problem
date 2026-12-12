import Levine.RankSevenThirteen.Bank
import Levine.RankSevenLiftBatch.Full

namespace Levine.RankSeven.Thirteen

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem full13 : LiftBatch.slice prices 66 42330 = true := by kernel_check_true

theorem full14 : LiftBatch.slice prices 66 49980 = true := by kernel_check_true

theorem full15 : LiftBatch.slice prices 66 27030 = true := by kernel_check_true

end Levine.RankSeven.Thirteen
