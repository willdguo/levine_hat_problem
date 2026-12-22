import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

theorem dimTile3072 : Holds (rankTest 5) 3072 3136 := @tile (rankTest 5) 3072 64 (by decide)
theorem dimTile3136 : Holds (rankTest 5) 3136 3200 := @tile (rankTest 5) 3136 64 (by decide)
theorem dimTile3200 : Holds (rankTest 5) 3200 3264 := @tile (rankTest 5) 3200 64 (by decide)
theorem dimTile3264 : Holds (rankTest 5) 3264 3328 := @tile (rankTest 5) 3264 64 (by decide)

end Levine.SpaceCensus.Archive
