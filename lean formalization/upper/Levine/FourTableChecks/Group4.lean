import Levine.FourTableTests

namespace Levine.FourSubspaces

set_option maxRecDepth 16384
set_option maxHeartbeats 1600000

theorem row_64 : RowTests 64 := by decide +kernel
theorem row_65 : RowTests 65 := by decide +kernel
theorem row_66 : RowTests 66 := by decide +kernel

end Levine.FourSubspaces
