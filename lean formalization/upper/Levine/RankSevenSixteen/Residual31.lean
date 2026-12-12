import Levine.RankSevenSixteen.Page31

namespace Levine.RankSeven.Sixteen

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem residual31 : page31.residual 31 9 2 = true := by kernel_check_true

end Levine.RankSeven.Sixteen
