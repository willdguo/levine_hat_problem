import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

theorem dimTile2560 : Holds (rankTest 5) 2560 2624 := @tile (rankTest 5) 2560 64 (by decide)
theorem dimTile2624 : Holds (rankTest 5) 2624 2688 := @tile (rankTest 5) 2624 64 (by decide)
theorem dimTile2688 : Holds (rankTest 5) 2688 2752 := @tile (rankTest 5) 2688 64 (by decide)
theorem dimTile2752 : Holds (rankTest 5) 2752 2816 := @tile (rankTest 5) 2752 64 (by decide)

end Levine.SpaceCensus.Archive
