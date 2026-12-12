import Levine.RankSevenTwo.Page52

namespace Levine.RankSeven.Two

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem numeric52 : page52.numeric 52 3 = true := by kernel_check_true

end Levine.RankSeven.Two
