import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem dimTile0 : Holds (rankTest 8) 0 1 := @tile (rankTest 8) 0 1 (by decide)

theorem dims8 : Holds (rankTest 8) 0 (count 8) :=
  dimTile0

end Levine.SpaceCensus.Archive
