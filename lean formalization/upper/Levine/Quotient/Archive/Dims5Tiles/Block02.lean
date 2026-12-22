import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

theorem dimTile512 : Holds (rankTest 5) 512 576 := @tile (rankTest 5) 512 64 (by decide)
theorem dimTile576 : Holds (rankTest 5) 576 640 := @tile (rankTest 5) 576 64 (by decide)
theorem dimTile640 : Holds (rankTest 5) 640 704 := @tile (rankTest 5) 640 64 (by decide)
theorem dimTile704 : Holds (rankTest 5) 704 768 := @tile (rankTest 5) 704 64 (by decide)

end Levine.SpaceCensus.Archive
