import Levine.RankSevenSixteen.Page65

namespace Levine.RankSeven.Sixteen

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem numeric65 : page65.numeric 65 3 = true := by kernel_check_true

end Levine.RankSeven.Sixteen
