import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

theorem dimTile4096 : Holds (rankTest 5) 4096 4160 := @tile (rankTest 5) 4096 64 (by decide)
theorem dimTile4160 : Holds (rankTest 5) 4160 4224 := @tile (rankTest 5) 4160 64 (by decide)
theorem dimTile4224 : Holds (rankTest 5) 4224 4288 := @tile (rankTest 5) 4224 64 (by decide)
theorem dimTile4288 : Holds (rankTest 5) 4288 4349 := @tile (rankTest 5) 4288 61 (by decide)

end Levine.SpaceCensus.Archive
