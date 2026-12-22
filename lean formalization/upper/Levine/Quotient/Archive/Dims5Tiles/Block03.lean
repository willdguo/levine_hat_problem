import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

theorem dimTile768 : Holds (rankTest 5) 768 832 := @tile (rankTest 5) 768 64 (by decide)
theorem dimTile832 : Holds (rankTest 5) 832 896 := @tile (rankTest 5) 832 64 (by decide)
theorem dimTile896 : Holds (rankTest 5) 896 960 := @tile (rankTest 5) 896 64 (by decide)
theorem dimTile960 : Holds (rankTest 5) 960 1024 := @tile (rankTest 5) 960 64 (by decide)

end Levine.SpaceCensus.Archive
