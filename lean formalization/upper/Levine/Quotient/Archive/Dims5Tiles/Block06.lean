import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

theorem dimTile1536 : Holds (rankTest 5) 1536 1600 := @tile (rankTest 5) 1536 64 (by decide)
theorem dimTile1600 : Holds (rankTest 5) 1600 1664 := @tile (rankTest 5) 1600 64 (by decide)
theorem dimTile1664 : Holds (rankTest 5) 1664 1728 := @tile (rankTest 5) 1664 64 (by decide)
theorem dimTile1728 : Holds (rankTest 5) 1728 1792 := @tile (rankTest 5) 1728 64 (by decide)

end Levine.SpaceCensus.Archive
