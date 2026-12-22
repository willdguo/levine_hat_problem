import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

theorem dimTile3840 : Holds (rankTest 5) 3840 3904 := @tile (rankTest 5) 3840 64 (by decide)
theorem dimTile3904 : Holds (rankTest 5) 3904 3968 := @tile (rankTest 5) 3904 64 (by decide)
theorem dimTile3968 : Holds (rankTest 5) 3968 4032 := @tile (rankTest 5) 3968 64 (by decide)
theorem dimTile4032 : Holds (rankTest 5) 4032 4096 := @tile (rankTest 5) 4032 64 (by decide)

end Levine.SpaceCensus.Archive
