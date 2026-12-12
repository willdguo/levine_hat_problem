import Levine.RankSevenTwo.Page64

namespace Levine.RankSeven.Two

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem numeric64 : page64.numeric 64 3 = true := by kernel_check_true

end Levine.RankSeven.Two
