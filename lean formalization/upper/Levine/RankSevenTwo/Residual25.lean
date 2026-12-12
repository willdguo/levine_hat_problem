import Levine.RankSevenTwo.Page25

namespace Levine.RankSeven.Two

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem residual25 : page25.residual 25 9 2 = true := by kernel_check_true

end Levine.RankSeven.Two
