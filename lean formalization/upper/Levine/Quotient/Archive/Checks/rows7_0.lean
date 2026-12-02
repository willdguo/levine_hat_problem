import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows7_0 : Holds (rowTest 7) 0 8 := @tile (rowTest 7) 0 8 (by decide)

private theorem tile_rows7_8 : Holds (rowTest 7) 8 16 := @tile (rowTest 7) 8 8 (by decide)

private theorem tile_rows7_16 : Holds (rowTest 7) 16 24 := @tile (rowTest 7) 16 8 (by decide)

private theorem tile_rows7_24 : Holds (rowTest 7) 24 32 := @tile (rowTest 7) 24 8 (by decide)

private theorem tile_rows7_32 : Holds (rowTest 7) 32 37 := @tile (rowTest 7) 32 5 (by decide)

theorem rows7_0 : Holds (rowTest 7) 0 37 :=
  (join (join tile_rows7_0 tile_rows7_8) (join tile_rows7_16 (join tile_rows7_24 tile_rows7_32)))

end Levine.SpaceCensus.Archive
