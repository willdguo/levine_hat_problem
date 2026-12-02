import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem dimTile0 : Holds (rankTest 3) 0 64 := @tile (rankTest 3) 0 64 (by decide)

private theorem dimTile64 : Holds (rankTest 3) 64 128 := @tile (rankTest 3) 64 64 (by decide)

private theorem dimTile128 : Holds (rankTest 3) 128 192 := @tile (rankTest 3) 128 64 (by decide)

private theorem dimTile192 : Holds (rankTest 3) 192 256 := @tile (rankTest 3) 192 64 (by decide)

private theorem dimTile256 : Holds (rankTest 3) 256 320 := @tile (rankTest 3) 256 64 (by decide)

private theorem dimTile320 : Holds (rankTest 3) 320 384 := @tile (rankTest 3) 320 64 (by decide)

private theorem dimTile384 : Holds (rankTest 3) 384 448 := @tile (rankTest 3) 384 64 (by decide)

private theorem dimTile448 : Holds (rankTest 3) 448 512 := @tile (rankTest 3) 448 64 (by decide)

private theorem dimTile512 : Holds (rankTest 3) 512 576 := @tile (rankTest 3) 512 64 (by decide)

private theorem dimTile576 : Holds (rankTest 3) 576 640 := @tile (rankTest 3) 576 64 (by decide)

private theorem dimTile640 : Holds (rankTest 3) 640 704 := @tile (rankTest 3) 640 64 (by decide)

private theorem dimTile704 : Holds (rankTest 3) 704 768 := @tile (rankTest 3) 704 64 (by decide)

private theorem dimTile768 : Holds (rankTest 3) 768 832 := @tile (rankTest 3) 768 64 (by decide)

private theorem dimTile832 : Holds (rankTest 3) 832 896 := @tile (rankTest 3) 832 64 (by decide)

private theorem dimTile896 : Holds (rankTest 3) 896 960 := @tile (rankTest 3) 896 64 (by decide)

private theorem dimTile960 : Holds (rankTest 3) 960 1024 := @tile (rankTest 3) 960 64 (by decide)

private theorem dimTile1024 : Holds (rankTest 3) 1024 1088 := @tile (rankTest 3) 1024 64 (by decide)

private theorem dimTile1088 : Holds (rankTest 3) 1088 1152 := @tile (rankTest 3) 1088 64 (by decide)

private theorem dimTile1152 : Holds (rankTest 3) 1152 1216 := @tile (rankTest 3) 1152 64 (by decide)

private theorem dimTile1216 : Holds (rankTest 3) 1216 1280 := @tile (rankTest 3) 1216 64 (by decide)

private theorem dimTile1280 : Holds (rankTest 3) 1280 1344 := @tile (rankTest 3) 1280 64 (by decide)

private theorem dimTile1344 : Holds (rankTest 3) 1344 1408 := @tile (rankTest 3) 1344 64 (by decide)

private theorem dimTile1408 : Holds (rankTest 3) 1408 1472 := @tile (rankTest 3) 1408 64 (by decide)

private theorem dimTile1472 : Holds (rankTest 3) 1472 1522 := @tile (rankTest 3) 1472 50 (by decide)

theorem dims3 : Holds (rankTest 3) 0 (count 3) :=
  (join (join (join (join dimTile0 (join dimTile64 dimTile128)) (join dimTile192 (join dimTile256 dimTile320))) (join (join dimTile384 (join dimTile448 dimTile512)) (join dimTile576 (join dimTile640 dimTile704)))) (join (join (join dimTile768 (join dimTile832 dimTile896)) (join dimTile960 (join dimTile1024 dimTile1088))) (join (join dimTile1152 (join dimTile1216 dimTile1280)) (join dimTile1344 (join dimTile1408 dimTile1472)))))

end Levine.SpaceCensus.Archive
