import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

theorem dimTile1280 : Holds (rankTest 5) 1280 1344 := @tile (rankTest 5) 1280 64 (by decide)
theorem dimTile1344 : Holds (rankTest 5) 1344 1408 := @tile (rankTest 5) 1344 64 (by decide)
theorem dimTile1408 : Holds (rankTest 5) 1408 1472 := @tile (rankTest 5) 1408 64 (by decide)
theorem dimTile1472 : Holds (rankTest 5) 1472 1536 := @tile (rankTest 5) 1472 64 (by decide)

end Levine.SpaceCensus.Archive
