import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

theorem dimTile256 : Holds (rankTest 5) 256 320 := @tile (rankTest 5) 256 64 (by decide)
theorem dimTile320 : Holds (rankTest 5) 320 384 := @tile (rankTest 5) 320 64 (by decide)
theorem dimTile384 : Holds (rankTest 5) 384 448 := @tile (rankTest 5) 384 64 (by decide)
theorem dimTile448 : Holds (rankTest 5) 448 512 := @tile (rankTest 5) 448 64 (by decide)

end Levine.SpaceCensus.Archive
