import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem dimTile0 : Holds (rankTest 2) 0 64 := @tile (rankTest 2) 0 64 (by decide)

private theorem dimTile64 : Holds (rankTest 2) 64 128 := @tile (rankTest 2) 64 64 (by decide)

private theorem dimTile128 : Holds (rankTest 2) 128 130 := @tile (rankTest 2) 128 2 (by decide)

theorem dims2 : Holds (rankTest 2) 0 (count 2) :=
  (join dimTile0 (join dimTile64 dimTile128))

end Levine.SpaceCensus.Archive
