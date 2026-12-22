import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

theorem dimTile3328 : Holds (rankTest 5) 3328 3392 := @tile (rankTest 5) 3328 64 (by decide)
theorem dimTile3392 : Holds (rankTest 5) 3392 3456 := @tile (rankTest 5) 3392 64 (by decide)
theorem dimTile3456 : Holds (rankTest 5) 3456 3520 := @tile (rankTest 5) 3456 64 (by decide)
theorem dimTile3520 : Holds (rankTest 5) 3520 3584 := @tile (rankTest 5) 3520 64 (by decide)

end Levine.SpaceCensus.Archive
