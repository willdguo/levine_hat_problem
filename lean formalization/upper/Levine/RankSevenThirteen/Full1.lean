import Levine.RankSevenThirteen.Bank
import Levine.RankSevenLiftBatch.Full

namespace Levine.RankSeven.Thirteen

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem full1 : LiftBatch.slice prices 66 43690 = true := by kernel_check_true

theorem full2 : LiftBatch.slice prices 66 52428 = true := by kernel_check_true

theorem full3 : LiftBatch.slice prices 66 26214 = true := by kernel_check_true

theorem full4 : LiftBatch.slice prices 66 61680 = true := by kernel_check_true

end Levine.RankSeven.Thirteen
