import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows2_128 : Holds (rowTest 2) 128 129 := @tile (rowTest 2) 128 1 (by decide)

private theorem tile_rows2_129 : Holds (rowTest 2) 129 130 := @tile (rowTest 2) 129 1 (by decide)

theorem rows2_128 : Holds (rowTest 2) 128 130 :=
  (join tile_rows2_128 tile_rows2_129)

end Levine.SpaceCensus.Archive
