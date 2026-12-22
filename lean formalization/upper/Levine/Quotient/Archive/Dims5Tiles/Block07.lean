import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

theorem dimTile1792 : Holds (rankTest 5) 1792 1856 := @tile (rankTest 5) 1792 64 (by decide)
theorem dimTile1856 : Holds (rankTest 5) 1856 1920 := @tile (rankTest 5) 1856 64 (by decide)
theorem dimTile1920 : Holds (rankTest 5) 1920 1984 := @tile (rankTest 5) 1920 64 (by decide)
theorem dimTile1984 : Holds (rankTest 5) 1984 2048 := @tile (rankTest 5) 1984 64 (by decide)

end Levine.SpaceCensus.Archive
