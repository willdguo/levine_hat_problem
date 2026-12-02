import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows1_0 : Holds (rowTest 1) 0 1 := @tile (rowTest 1) 0 1 (by decide)

private theorem tile_rows1_1 : Holds (rowTest 1) 1 2 := @tile (rowTest 1) 1 1 (by decide)

private theorem tile_rows1_2 : Holds (rowTest 1) 2 3 := @tile (rowTest 1) 2 1 (by decide)

private theorem tile_rows1_3 : Holds (rowTest 1) 3 4 := @tile (rowTest 1) 3 1 (by decide)

private theorem tile_rows1_4 : Holds (rowTest 1) 4 5 := @tile (rowTest 1) 4 1 (by decide)

private theorem tile_rows1_5 : Holds (rowTest 1) 5 6 := @tile (rowTest 1) 5 1 (by decide)

private theorem tile_rows1_6 : Holds (rowTest 1) 6 7 := @tile (rowTest 1) 6 1 (by decide)

private theorem tile_rows1_7 : Holds (rowTest 1) 7 8 := @tile (rowTest 1) 7 1 (by decide)

private theorem tile_rows1_8 : Holds (rowTest 1) 8 9 := @tile (rowTest 1) 8 1 (by decide)

private theorem tile_rows1_9 : Holds (rowTest 1) 9 10 := @tile (rowTest 1) 9 1 (by decide)

private theorem tile_rows1_10 : Holds (rowTest 1) 10 11 := @tile (rowTest 1) 10 1 (by decide)

private theorem tile_rows1_11 : Holds (rowTest 1) 11 12 := @tile (rowTest 1) 11 1 (by decide)

theorem rows1_0 : Holds (rowTest 1) 0 12 :=
  (join (join (join tile_rows1_0 (join tile_rows1_1 tile_rows1_2)) (join tile_rows1_3 (join tile_rows1_4 tile_rows1_5))) (join (join tile_rows1_6 (join tile_rows1_7 tile_rows1_8)) (join tile_rows1_9 (join tile_rows1_10 tile_rows1_11))))

end Levine.SpaceCensus.Archive
