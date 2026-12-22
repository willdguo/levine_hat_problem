import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

theorem dimTile2816 : Holds (rankTest 5) 2816 2880 := @tile (rankTest 5) 2816 64 (by decide)
theorem dimTile2880 : Holds (rankTest 5) 2880 2944 := @tile (rankTest 5) 2880 64 (by decide)
theorem dimTile2944 : Holds (rankTest 5) 2944 3008 := @tile (rankTest 5) 2944 64 (by decide)
theorem dimTile3008 : Holds (rankTest 5) 3008 3072 := @tile (rankTest 5) 3008 64 (by decide)

end Levine.SpaceCensus.Archive
