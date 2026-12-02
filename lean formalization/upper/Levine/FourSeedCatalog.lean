import Levine.FourSeedList
import Levine.FourSeedChecks.Group0
import Levine.FourSeedChecks.Group1
import Levine.FourSeedChecks.Group2

namespace Levine.FourSeed
open LowUnsigned (Covers covers_join)

private theorem exhaustive : Covers listed 0 40320 := covers_join (covers_join range0 range1) range2

theorem outcome_covered {k : Nat} (bound : k<40320) (ok : valid k=true) : summary k∈outcomes := by
  have h := exhaustive k (Nat.zero_le _) (by simpa using bound)
  simpa [listed,ok] using h

end Levine.FourSeed
