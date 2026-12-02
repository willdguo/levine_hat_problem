import Levine.GradientPackedTable

namespace Levine.LowSigned

/-- The sixteen character costs independently bound all orientations of
this unsigned cut. -/
structure Profile where
  cut : ℕ
  table : GradientPacked.Planes
  checked : GradientPackedTable.verifies cut table=true

end Levine.LowSigned
