import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

theorem dimTile1024 : Holds (rankTest 5) 1024 1088 := @tile (rankTest 5) 1024 64 (by decide)
theorem dimTile1088 : Holds (rankTest 5) 1088 1152 := @tile (rankTest 5) 1088 64 (by decide)
theorem dimTile1152 : Holds (rankTest 5) 1152 1216 := @tile (rankTest 5) 1152 64 (by decide)
theorem dimTile1216 : Holds (rankTest 5) 1216 1280 := @tile (rankTest 5) 1216 64 (by decide)

end Levine.SpaceCensus.Archive
