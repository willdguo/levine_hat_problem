import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem dimTile0 : Holds (rankTest 7) 0 37 := @tile (rankTest 7) 0 37 (by decide)

theorem dims7 : Holds (rankTest 7) 0 (count 7) :=
  dimTile0

end Levine.SpaceCensus.Archive
