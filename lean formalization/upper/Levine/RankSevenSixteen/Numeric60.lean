import Levine.RankSevenSixteen.Page60

namespace Levine.RankSeven.Sixteen

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem numeric60 : page60.numeric 60 3 = true := by kernel_check_true

end Levine.RankSeven.Sixteen
