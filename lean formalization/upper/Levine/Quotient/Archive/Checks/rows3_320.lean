import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows3_320 : Holds (rowTest 3) 320 328 := @tile (rowTest 3) 320 8 (by decide)

private theorem tile_rows3_328 : Holds (rowTest 3) 328 336 := @tile (rowTest 3) 328 8 (by decide)

private theorem tile_rows3_336 : Holds (rowTest 3) 336 344 := @tile (rowTest 3) 336 8 (by decide)

private theorem tile_rows3_344 : Holds (rowTest 3) 344 352 := @tile (rowTest 3) 344 8 (by decide)

private theorem tile_rows3_352 : Holds (rowTest 3) 352 360 := @tile (rowTest 3) 352 8 (by decide)

private theorem tile_rows3_360 : Holds (rowTest 3) 360 368 := @tile (rowTest 3) 360 8 (by decide)

private theorem tile_rows3_368 : Holds (rowTest 3) 368 376 := @tile (rowTest 3) 368 8 (by decide)

private theorem tile_rows3_376 : Holds (rowTest 3) 376 384 := @tile (rowTest 3) 376 8 (by decide)

private theorem tile_rows3_384 : Holds (rowTest 3) 384 392 := @tile (rowTest 3) 384 8 (by decide)

private theorem tile_rows3_392 : Holds (rowTest 3) 392 400 := @tile (rowTest 3) 392 8 (by decide)

private theorem tile_rows3_400 : Holds (rowTest 3) 400 408 := @tile (rowTest 3) 400 8 (by decide)

private theorem tile_rows3_408 : Holds (rowTest 3) 408 416 := @tile (rowTest 3) 408 8 (by decide)

private theorem tile_rows3_416 : Holds (rowTest 3) 416 424 := @tile (rowTest 3) 416 8 (by decide)

private theorem tile_rows3_424 : Holds (rowTest 3) 424 432 := @tile (rowTest 3) 424 8 (by decide)

private theorem tile_rows3_432 : Holds (rowTest 3) 432 440 := @tile (rowTest 3) 432 8 (by decide)

private theorem tile_rows3_440 : Holds (rowTest 3) 440 448 := @tile (rowTest 3) 440 8 (by decide)

private theorem tile_rows3_448 : Holds (rowTest 3) 448 456 := @tile (rowTest 3) 448 8 (by decide)

private theorem tile_rows3_456 : Holds (rowTest 3) 456 464 := @tile (rowTest 3) 456 8 (by decide)

private theorem tile_rows3_464 : Holds (rowTest 3) 464 472 := @tile (rowTest 3) 464 8 (by decide)

private theorem tile_rows3_472 : Holds (rowTest 3) 472 480 := @tile (rowTest 3) 472 8 (by decide)

private theorem tile_rows3_480 : Holds (rowTest 3) 480 488 := @tile (rowTest 3) 480 8 (by decide)

private theorem tile_rows3_488 : Holds (rowTest 3) 488 496 := @tile (rowTest 3) 488 8 (by decide)

private theorem tile_rows3_496 : Holds (rowTest 3) 496 504 := @tile (rowTest 3) 496 8 (by decide)

private theorem tile_rows3_504 : Holds (rowTest 3) 504 512 := @tile (rowTest 3) 504 8 (by decide)

private theorem tile_rows3_512 : Holds (rowTest 3) 512 520 := @tile (rowTest 3) 512 8 (by decide)

private theorem tile_rows3_520 : Holds (rowTest 3) 520 528 := @tile (rowTest 3) 520 8 (by decide)

private theorem tile_rows3_528 : Holds (rowTest 3) 528 536 := @tile (rowTest 3) 528 8 (by decide)

private theorem tile_rows3_536 : Holds (rowTest 3) 536 544 := @tile (rowTest 3) 536 8 (by decide)

private theorem tile_rows3_544 : Holds (rowTest 3) 544 552 := @tile (rowTest 3) 544 8 (by decide)

private theorem tile_rows3_552 : Holds (rowTest 3) 552 560 := @tile (rowTest 3) 552 8 (by decide)

private theorem tile_rows3_560 : Holds (rowTest 3) 560 568 := @tile (rowTest 3) 560 8 (by decide)

private theorem tile_rows3_568 : Holds (rowTest 3) 568 576 := @tile (rowTest 3) 568 8 (by decide)

private theorem tile_rows3_576 : Holds (rowTest 3) 576 584 := @tile (rowTest 3) 576 8 (by decide)

private theorem tile_rows3_584 : Holds (rowTest 3) 584 592 := @tile (rowTest 3) 584 8 (by decide)

private theorem tile_rows3_592 : Holds (rowTest 3) 592 600 := @tile (rowTest 3) 592 8 (by decide)

private theorem tile_rows3_600 : Holds (rowTest 3) 600 608 := @tile (rowTest 3) 600 8 (by decide)

private theorem tile_rows3_608 : Holds (rowTest 3) 608 616 := @tile (rowTest 3) 608 8 (by decide)

private theorem tile_rows3_616 : Holds (rowTest 3) 616 624 := @tile (rowTest 3) 616 8 (by decide)

private theorem tile_rows3_624 : Holds (rowTest 3) 624 632 := @tile (rowTest 3) 624 8 (by decide)

private theorem tile_rows3_632 : Holds (rowTest 3) 632 640 := @tile (rowTest 3) 632 8 (by decide)

theorem rows3_320 : Holds (rowTest 3) 320 640 :=
  (join (join (join (join (join tile_rows3_320 tile_rows3_328) (join tile_rows3_336 (join tile_rows3_344 tile_rows3_352))) (join (join tile_rows3_360 tile_rows3_368) (join tile_rows3_376 (join tile_rows3_384 tile_rows3_392)))) (join (join (join tile_rows3_400 tile_rows3_408) (join tile_rows3_416 (join tile_rows3_424 tile_rows3_432))) (join (join tile_rows3_440 tile_rows3_448) (join tile_rows3_456 (join tile_rows3_464 tile_rows3_472))))) (join (join (join (join tile_rows3_480 tile_rows3_488) (join tile_rows3_496 (join tile_rows3_504 tile_rows3_512))) (join (join tile_rows3_520 tile_rows3_528) (join tile_rows3_536 (join tile_rows3_544 tile_rows3_552)))) (join (join (join tile_rows3_560 tile_rows3_568) (join tile_rows3_576 (join tile_rows3_584 tile_rows3_592))) (join (join tile_rows3_600 tile_rows3_608) (join tile_rows3_616 (join tile_rows3_624 tile_rows3_632))))))

end Levine.SpaceCensus.Archive
