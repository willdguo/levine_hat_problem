import Levine.Quotient.Archive.Bases

namespace Levine.SpaceCensus.Archive

set_option maxRecDepth 8192 in
theorem cover1 : Covers 1 ((roster 1).map decode) := by
  rw [show roster 1=seedBases by decide]
  exact seed_cover

end Levine.SpaceCensus.Archive
