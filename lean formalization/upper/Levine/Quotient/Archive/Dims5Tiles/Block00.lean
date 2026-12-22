import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

theorem dimTile0 : Holds (rankTest 5) 0 64 := @tile (rankTest 5) 0 64 (by decide)
theorem dimTile64 : Holds (rankTest 5) 64 128 := @tile (rankTest 5) 64 64 (by decide)
theorem dimTile128 : Holds (rankTest 5) 128 192 := @tile (rankTest 5) 128 64 (by decide)
theorem dimTile192 : Holds (rankTest 5) 192 256 := @tile (rankTest 5) 192 64 (by decide)

end Levine.SpaceCensus.Archive
