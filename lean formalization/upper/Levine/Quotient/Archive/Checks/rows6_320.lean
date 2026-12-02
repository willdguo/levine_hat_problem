import Levine.Quotient.CensusBoolean
import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows6_320 : Holds (rowTest 6) 320 328 := @tile (rowTest 6) 320 8 (by kernel_check_true)

private theorem tile_rows6_328 : Holds (rowTest 6) 328 336 := @tile (rowTest 6) 328 8 (by kernel_check_true)

private theorem tile_rows6_336 : Holds (rowTest 6) 336 344 := @tile (rowTest 6) 336 8 (by kernel_check_true)

private theorem tile_rows6_344 : Holds (rowTest 6) 344 352 := @tile (rowTest 6) 344 8 (by kernel_check_true)

private theorem tile_rows6_352 : Holds (rowTest 6) 352 360 := @tile (rowTest 6) 352 8 (by kernel_check_true)

private theorem tile_rows6_360 : Holds (rowTest 6) 360 368 := @tile (rowTest 6) 360 8 (by kernel_check_true)

private theorem tile_rows6_368 : Holds (rowTest 6) 368 376 := @tile (rowTest 6) 368 8 (by kernel_check_true)

private theorem tile_rows6_376 : Holds (rowTest 6) 376 384 := @tile (rowTest 6) 376 8 (by kernel_check_true)

private theorem tile_rows6_384 : Holds (rowTest 6) 384 392 := @tile (rowTest 6) 384 8 (by kernel_check_true)

private theorem tile_rows6_392 : Holds (rowTest 6) 392 400 := @tile (rowTest 6) 392 8 (by kernel_check_true)

private theorem tile_rows6_400 : Holds (rowTest 6) 400 408 := @tile (rowTest 6) 400 8 (by kernel_check_true)

private theorem tile_rows6_408 : Holds (rowTest 6) 408 416 := @tile (rowTest 6) 408 8 (by kernel_check_true)

private theorem tile_rows6_416 : Holds (rowTest 6) 416 424 := @tile (rowTest 6) 416 8 (by kernel_check_true)

private theorem tile_rows6_424 : Holds (rowTest 6) 424 432 := @tile (rowTest 6) 424 8 (by kernel_check_true)

private theorem tile_rows6_432 : Holds (rowTest 6) 432 440 := @tile (rowTest 6) 432 8 (by kernel_check_true)

private theorem tile_rows6_440 : Holds (rowTest 6) 440 448 := @tile (rowTest 6) 440 8 (by kernel_check_true)

private theorem tile_rows6_448 : Holds (rowTest 6) 448 456 := @tile (rowTest 6) 448 8 (by kernel_check_true)

private theorem tile_rows6_456 : Holds (rowTest 6) 456 464 := @tile (rowTest 6) 456 8 (by kernel_check_true)

private theorem tile_rows6_464 : Holds (rowTest 6) 464 472 := @tile (rowTest 6) 464 8 (by kernel_check_true)

private theorem tile_rows6_472 : Holds (rowTest 6) 472 480 := @tile (rowTest 6) 472 8 (by kernel_check_true)

private theorem tile_rows6_480 : Holds (rowTest 6) 480 488 := @tile (rowTest 6) 480 8 (by kernel_check_true)

private theorem tile_rows6_488 : Holds (rowTest 6) 488 496 := @tile (rowTest 6) 488 8 (by kernel_check_true)

private theorem tile_rows6_496 : Holds (rowTest 6) 496 504 := @tile (rowTest 6) 496 8 (by kernel_check_true)

private theorem tile_rows6_504 : Holds (rowTest 6) 504 512 := @tile (rowTest 6) 504 8 (by kernel_check_true)

private theorem tile_rows6_512 : Holds (rowTest 6) 512 520 := @tile (rowTest 6) 512 8 (by kernel_check_true)

private theorem tile_rows6_520 : Holds (rowTest 6) 520 528 := @tile (rowTest 6) 520 8 (by kernel_check_true)

private theorem tile_rows6_528 : Holds (rowTest 6) 528 536 := @tile (rowTest 6) 528 8 (by kernel_check_true)

private theorem tile_rows6_536 : Holds (rowTest 6) 536 544 := @tile (rowTest 6) 536 8 (by kernel_check_true)

private theorem tile_rows6_544 : Holds (rowTest 6) 544 552 := @tile (rowTest 6) 544 8 (by kernel_check_true)

private theorem tile_rows6_552 : Holds (rowTest 6) 552 560 := @tile (rowTest 6) 552 8 (by kernel_check_true)

private theorem tile_rows6_560 : Holds (rowTest 6) 560 568 := @tile (rowTest 6) 560 8 (by kernel_check_true)

private theorem tile_rows6_568 : Holds (rowTest 6) 568 576 := @tile (rowTest 6) 568 8 (by kernel_check_true)

private theorem tile_rows6_576 : Holds (rowTest 6) 576 584 := @tile (rowTest 6) 576 8 (by kernel_check_true)

private theorem tile_rows6_584 : Holds (rowTest 6) 584 592 := @tile (rowTest 6) 584 8 (by kernel_check_true)

private theorem tile_rows6_592 : Holds (rowTest 6) 592 600 := @tile (rowTest 6) 592 8 (by kernel_check_true)

private theorem tile_rows6_600 : Holds (rowTest 6) 600 608 := @tile (rowTest 6) 600 8 (by kernel_check_true)

private theorem tile_rows6_608 : Holds (rowTest 6) 608 616 := @tile (rowTest 6) 608 8 (by kernel_check_true)

private theorem tile_rows6_616 : Holds (rowTest 6) 616 624 := @tile (rowTest 6) 616 8 (by kernel_check_true)

private theorem tile_rows6_624 : Holds (rowTest 6) 624 632 := @tile (rowTest 6) 624 8 (by kernel_check_true)

private theorem tile_rows6_632 : Holds (rowTest 6) 632 640 := @tile (rowTest 6) 632 8 (by kernel_check_true)

theorem rows6_320 : Holds (rowTest 6) 320 640 :=
  (join (join (join (join (join tile_rows6_320 tile_rows6_328) (join tile_rows6_336 (join tile_rows6_344 tile_rows6_352))) (join (join tile_rows6_360 tile_rows6_368) (join tile_rows6_376 (join tile_rows6_384 tile_rows6_392)))) (join (join (join tile_rows6_400 tile_rows6_408) (join tile_rows6_416 (join tile_rows6_424 tile_rows6_432))) (join (join tile_rows6_440 tile_rows6_448) (join tile_rows6_456 (join tile_rows6_464 tile_rows6_472))))) (join (join (join (join tile_rows6_480 tile_rows6_488) (join tile_rows6_496 (join tile_rows6_504 tile_rows6_512))) (join (join tile_rows6_520 tile_rows6_528) (join tile_rows6_536 (join tile_rows6_544 tile_rows6_552)))) (join (join (join tile_rows6_560 tile_rows6_568) (join tile_rows6_576 (join tile_rows6_584 tile_rows6_592))) (join (join tile_rows6_600 tile_rows6_608) (join tile_rows6_616 (join tile_rows6_624 tile_rows6_632))))))

end Levine.SpaceCensus.Archive
