import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

theorem dimTile2304 : Holds (rankTest 5) 2304 2368 := @tile (rankTest 5) 2304 64 (by decide)
theorem dimTile2368 : Holds (rankTest 5) 2368 2432 := @tile (rankTest 5) 2368 64 (by decide)
theorem dimTile2432 : Holds (rankTest 5) 2432 2496 := @tile (rankTest 5) 2432 64 (by decide)
theorem dimTile2496 : Holds (rankTest 5) 2496 2560 := @tile (rankTest 5) 2496 64 (by decide)

end Levine.SpaceCensus.Archive
