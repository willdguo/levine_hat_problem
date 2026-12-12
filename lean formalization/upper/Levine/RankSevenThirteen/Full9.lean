import Levine.RankSevenThirteen.Bank
import Levine.RankSevenLiftBatch.Full

namespace Levine.RankSeven.Thirteen

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem full9 : LiftBatch.slice prices 66 21930 = true := by kernel_check_true

theorem full10 : LiftBatch.slice prices 66 13260 = true := by kernel_check_true

theorem full11 : LiftBatch.slice prices 66 39270 = true := by kernel_check_true

theorem full12 : LiftBatch.slice prices 66 4080 = true := by kernel_check_true

end Levine.RankSeven.Thirteen
