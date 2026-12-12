import Levine.RankSevenSixteen.Bank
import Levine.RankSevenLiftBatch.Full

namespace Levine.RankSeven.Sixteen

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem first : LiftBatch.slice (prices true) 66 0 = true := by kernel_check_true

end Levine.RankSeven.Sixteen
