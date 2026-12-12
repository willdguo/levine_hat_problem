import Levine.LocalStarTest
import Levine.FourSubspaceData
import Levine.PhysicalMinorReceipt

namespace Levine.LocalDoubleCut
open LocalStarPrice

structure Receipt (r : ℕ) where
  prices : List (Price × ℕ)
  minors : List (PhysicalMinorReceipt.Witness.Receipt r)

structure Routing where
  width : ℕ
  codes : FourSubspaces.Index → ℕ

end Levine.LocalDoubleCut
