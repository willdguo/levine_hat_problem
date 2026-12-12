import Levine.RankSevenSixteen.Bank
import Levine.RankSevenLiftBatch.Full

namespace Levine.RankSeven.Sixteen

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem full13 : LiftBatch.slice (prices true) 66 42330 = true := by kernel_check_true

theorem full14 : LiftBatch.slice (prices true) 66 49980 = true := by kernel_check_true

theorem full15 : LiftBatch.slice (prices true) 66 27030 = true := by kernel_check_true

end Levine.RankSeven.Sixteen
