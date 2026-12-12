import Levine.RankSevenSixteen.Bank
import Levine.RankSevenLiftBatch.Full

namespace Levine.RankSeven.Sixteen

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem full5 : LiftBatch.slice (prices true) 66 23130 = true := by kernel_check_true

theorem full6 : LiftBatch.slice (prices true) 66 15420 = true := by kernel_check_true

theorem full7 : LiftBatch.slice (prices true) 66 38550 = true := by kernel_check_true

theorem full8 : LiftBatch.slice (prices true) 66 65280 = true := by kernel_check_true

end Levine.RankSeven.Sixteen
