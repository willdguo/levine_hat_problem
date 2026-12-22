import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

theorem dimTile3584 : Holds (rankTest 5) 3584 3648 := @tile (rankTest 5) 3584 64 (by decide)
theorem dimTile3648 : Holds (rankTest 5) 3648 3712 := @tile (rankTest 5) 3648 64 (by decide)
theorem dimTile3712 : Holds (rankTest 5) 3712 3776 := @tile (rankTest 5) 3712 64 (by decide)
theorem dimTile3776 : Holds (rankTest 5) 3776 3840 := @tile (rankTest 5) 3776 64 (by decide)

end Levine.SpaceCensus.Archive
