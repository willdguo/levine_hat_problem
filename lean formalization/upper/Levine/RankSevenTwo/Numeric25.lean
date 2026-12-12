import Levine.RankSevenTwo.Page25

namespace Levine.RankSeven.Two

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem numeric25 : page25.numeric 25 2 = true := by kernel_check_true

end Levine.RankSeven.Two
