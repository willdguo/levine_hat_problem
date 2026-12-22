import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

theorem dimTile2048 : Holds (rankTest 5) 2048 2112 := @tile (rankTest 5) 2048 64 (by decide)
theorem dimTile2112 : Holds (rankTest 5) 2112 2176 := @tile (rankTest 5) 2112 64 (by decide)
theorem dimTile2176 : Holds (rankTest 5) 2176 2240 := @tile (rankTest 5) 2176 64 (by decide)
theorem dimTile2240 : Holds (rankTest 5) 2240 2304 := @tile (rankTest 5) 2240 64 (by decide)

end Levine.SpaceCensus.Archive
