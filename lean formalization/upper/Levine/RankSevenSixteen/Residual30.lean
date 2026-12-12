import Levine.RankSevenSixteen.Page30

namespace Levine.RankSeven.Sixteen

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem residual30 : page30.residual 30 9 2 = true := by kernel_check_true

end Levine.RankSeven.Sixteen
