import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem dimTile0 : Holds (rankTest 6) 0 64 := @tile (rankTest 6) 0 64 (by decide)

private theorem dimTile64 : Holds (rankTest 6) 64 128 := @tile (rankTest 6) 64 64 (by decide)

private theorem dimTile128 : Holds (rankTest 6) 128 192 := @tile (rankTest 6) 128 64 (by decide)

private theorem dimTile192 : Holds (rankTest 6) 192 256 := @tile (rankTest 6) 192 64 (by decide)

private theorem dimTile256 : Holds (rankTest 6) 256 320 := @tile (rankTest 6) 256 64 (by decide)

private theorem dimTile320 : Holds (rankTest 6) 320 384 := @tile (rankTest 6) 320 64 (by decide)

private theorem dimTile384 : Holds (rankTest 6) 384 448 := @tile (rankTest 6) 384 64 (by decide)

private theorem dimTile448 : Holds (rankTest 6) 448 512 := @tile (rankTest 6) 448 64 (by decide)

private theorem dimTile512 : Holds (rankTest 6) 512 576 := @tile (rankTest 6) 512 64 (by decide)

private theorem dimTile576 : Holds (rankTest 6) 576 640 := @tile (rankTest 6) 576 64 (by decide)

private theorem dimTile640 : Holds (rankTest 6) 640 648 := @tile (rankTest 6) 640 8 (by decide)

theorem dims6 : Holds (rankTest 6) 0 (count 6) :=
  (join (join (join dimTile0 dimTile64) (join dimTile128 (join dimTile192 dimTile256))) (join (join dimTile320 (join dimTile384 dimTile448)) (join dimTile512 (join dimTile576 dimTile640))))

end Levine.SpaceCensus.Archive
