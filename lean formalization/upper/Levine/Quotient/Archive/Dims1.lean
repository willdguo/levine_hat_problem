import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem dimTile0 : Holds (rankTest 1) 0 12 := @tile (rankTest 1) 0 12 (by decide)

theorem dims1 : Holds (rankTest 1) 0 (count 1) :=
  dimTile0

end Levine.SpaceCensus.Archive
