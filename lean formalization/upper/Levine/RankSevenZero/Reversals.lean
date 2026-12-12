import Levine.RankSevenZero.Restrictions

namespace Levine.RankSeven.Zero
open SignedCorePrice RemainingCores

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem reversals : (graphList 0).all (passes codes prices) = true := by kernel_check_true

end Levine.RankSeven.Zero
