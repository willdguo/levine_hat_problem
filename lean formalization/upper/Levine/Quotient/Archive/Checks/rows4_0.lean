import Levine.Quotient.CensusBoolean
import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows4_0 : Holds (rowTest 4) 0 8 := @tile (rowTest 4) 0 8 (by kernel_check_true)

private theorem tile_rows4_8 : Holds (rowTest 4) 8 16 := @tile (rowTest 4) 8 8 (by kernel_check_true)

private theorem tile_rows4_16 : Holds (rowTest 4) 16 24 := @tile (rowTest 4) 16 8 (by kernel_check_true)

private theorem tile_rows4_24 : Holds (rowTest 4) 24 32 := @tile (rowTest 4) 24 8 (by kernel_check_true)

private theorem tile_rows4_32 : Holds (rowTest 4) 32 40 := @tile (rowTest 4) 32 8 (by kernel_check_true)

private theorem tile_rows4_40 : Holds (rowTest 4) 40 48 := @tile (rowTest 4) 40 8 (by kernel_check_true)

private theorem tile_rows4_48 : Holds (rowTest 4) 48 56 := @tile (rowTest 4) 48 8 (by kernel_check_true)

private theorem tile_rows4_56 : Holds (rowTest 4) 56 64 := @tile (rowTest 4) 56 8 (by kernel_check_true)

private theorem tile_rows4_64 : Holds (rowTest 4) 64 72 := @tile (rowTest 4) 64 8 (by kernel_check_true)

private theorem tile_rows4_72 : Holds (rowTest 4) 72 80 := @tile (rowTest 4) 72 8 (by kernel_check_true)

private theorem tile_rows4_80 : Holds (rowTest 4) 80 88 := @tile (rowTest 4) 80 8 (by kernel_check_true)

private theorem tile_rows4_88 : Holds (rowTest 4) 88 96 := @tile (rowTest 4) 88 8 (by kernel_check_true)

private theorem tile_rows4_96 : Holds (rowTest 4) 96 104 := @tile (rowTest 4) 96 8 (by kernel_check_true)

private theorem tile_rows4_104 : Holds (rowTest 4) 104 112 := @tile (rowTest 4) 104 8 (by kernel_check_true)

private theorem tile_rows4_112 : Holds (rowTest 4) 112 120 := @tile (rowTest 4) 112 8 (by kernel_check_true)

private theorem tile_rows4_120 : Holds (rowTest 4) 120 128 := @tile (rowTest 4) 120 8 (by kernel_check_true)

private theorem tile_rows4_128 : Holds (rowTest 4) 128 136 := @tile (rowTest 4) 128 8 (by kernel_check_true)

private theorem tile_rows4_136 : Holds (rowTest 4) 136 144 := @tile (rowTest 4) 136 8 (by kernel_check_true)

private theorem tile_rows4_144 : Holds (rowTest 4) 144 152 := @tile (rowTest 4) 144 8 (by kernel_check_true)

private theorem tile_rows4_152 : Holds (rowTest 4) 152 160 := @tile (rowTest 4) 152 8 (by kernel_check_true)

private theorem tile_rows4_160 : Holds (rowTest 4) 160 168 := @tile (rowTest 4) 160 8 (by kernel_check_true)

private theorem tile_rows4_168 : Holds (rowTest 4) 168 176 := @tile (rowTest 4) 168 8 (by kernel_check_true)

private theorem tile_rows4_176 : Holds (rowTest 4) 176 184 := @tile (rowTest 4) 176 8 (by kernel_check_true)

private theorem tile_rows4_184 : Holds (rowTest 4) 184 192 := @tile (rowTest 4) 184 8 (by kernel_check_true)

private theorem tile_rows4_192 : Holds (rowTest 4) 192 200 := @tile (rowTest 4) 192 8 (by kernel_check_true)

private theorem tile_rows4_200 : Holds (rowTest 4) 200 208 := @tile (rowTest 4) 200 8 (by kernel_check_true)

private theorem tile_rows4_208 : Holds (rowTest 4) 208 216 := @tile (rowTest 4) 208 8 (by kernel_check_true)

private theorem tile_rows4_216 : Holds (rowTest 4) 216 224 := @tile (rowTest 4) 216 8 (by kernel_check_true)

private theorem tile_rows4_224 : Holds (rowTest 4) 224 232 := @tile (rowTest 4) 224 8 (by kernel_check_true)

private theorem tile_rows4_232 : Holds (rowTest 4) 232 240 := @tile (rowTest 4) 232 8 (by kernel_check_true)

private theorem tile_rows4_240 : Holds (rowTest 4) 240 248 := @tile (rowTest 4) 240 8 (by kernel_check_true)

private theorem tile_rows4_248 : Holds (rowTest 4) 248 256 := @tile (rowTest 4) 248 8 (by kernel_check_true)

private theorem tile_rows4_256 : Holds (rowTest 4) 256 264 := @tile (rowTest 4) 256 8 (by kernel_check_true)

private theorem tile_rows4_264 : Holds (rowTest 4) 264 272 := @tile (rowTest 4) 264 8 (by kernel_check_true)

private theorem tile_rows4_272 : Holds (rowTest 4) 272 280 := @tile (rowTest 4) 272 8 (by kernel_check_true)

private theorem tile_rows4_280 : Holds (rowTest 4) 280 288 := @tile (rowTest 4) 280 8 (by kernel_check_true)

private theorem tile_rows4_288 : Holds (rowTest 4) 288 296 := @tile (rowTest 4) 288 8 (by kernel_check_true)

private theorem tile_rows4_296 : Holds (rowTest 4) 296 304 := @tile (rowTest 4) 296 8 (by kernel_check_true)

private theorem tile_rows4_304 : Holds (rowTest 4) 304 312 := @tile (rowTest 4) 304 8 (by kernel_check_true)

private theorem tile_rows4_312 : Holds (rowTest 4) 312 320 := @tile (rowTest 4) 312 8 (by kernel_check_true)

theorem rows4_0 : Holds (rowTest 4) 0 320 :=
  (join (join (join (join (join tile_rows4_0 tile_rows4_8) (join tile_rows4_16 (join tile_rows4_24 tile_rows4_32))) (join (join tile_rows4_40 tile_rows4_48) (join tile_rows4_56 (join tile_rows4_64 tile_rows4_72)))) (join (join (join tile_rows4_80 tile_rows4_88) (join tile_rows4_96 (join tile_rows4_104 tile_rows4_112))) (join (join tile_rows4_120 tile_rows4_128) (join tile_rows4_136 (join tile_rows4_144 tile_rows4_152))))) (join (join (join (join tile_rows4_160 tile_rows4_168) (join tile_rows4_176 (join tile_rows4_184 tile_rows4_192))) (join (join tile_rows4_200 tile_rows4_208) (join tile_rows4_216 (join tile_rows4_224 tile_rows4_232)))) (join (join (join tile_rows4_240 tile_rows4_248) (join tile_rows4_256 (join tile_rows4_264 tile_rows4_272))) (join (join tile_rows4_280 tile_rows4_288) (join tile_rows4_296 (join tile_rows4_304 tile_rows4_312))))))

private theorem tile_rows4_320 : Holds (rowTest 4) 320 328 := @tile (rowTest 4) 320 8 (by kernel_check_true)

private theorem tile_rows4_328 : Holds (rowTest 4) 328 336 := @tile (rowTest 4) 328 8 (by kernel_check_true)

private theorem tile_rows4_336 : Holds (rowTest 4) 336 344 := @tile (rowTest 4) 336 8 (by kernel_check_true)

private theorem tile_rows4_344 : Holds (rowTest 4) 344 352 := @tile (rowTest 4) 344 8 (by kernel_check_true)

private theorem tile_rows4_352 : Holds (rowTest 4) 352 360 := @tile (rowTest 4) 352 8 (by kernel_check_true)

private theorem tile_rows4_360 : Holds (rowTest 4) 360 368 := @tile (rowTest 4) 360 8 (by kernel_check_true)

private theorem tile_rows4_368 : Holds (rowTest 4) 368 376 := @tile (rowTest 4) 368 8 (by kernel_check_true)

private theorem tile_rows4_376 : Holds (rowTest 4) 376 384 := @tile (rowTest 4) 376 8 (by kernel_check_true)

private theorem tile_rows4_384 : Holds (rowTest 4) 384 392 := @tile (rowTest 4) 384 8 (by kernel_check_true)

private theorem tile_rows4_392 : Holds (rowTest 4) 392 400 := @tile (rowTest 4) 392 8 (by kernel_check_true)

private theorem tile_rows4_400 : Holds (rowTest 4) 400 408 := @tile (rowTest 4) 400 8 (by kernel_check_true)

private theorem tile_rows4_408 : Holds (rowTest 4) 408 416 := @tile (rowTest 4) 408 8 (by kernel_check_true)

private theorem tile_rows4_416 : Holds (rowTest 4) 416 424 := @tile (rowTest 4) 416 8 (by kernel_check_true)

private theorem tile_rows4_424 : Holds (rowTest 4) 424 432 := @tile (rowTest 4) 424 8 (by kernel_check_true)

private theorem tile_rows4_432 : Holds (rowTest 4) 432 440 := @tile (rowTest 4) 432 8 (by kernel_check_true)

private theorem tile_rows4_440 : Holds (rowTest 4) 440 448 := @tile (rowTest 4) 440 8 (by kernel_check_true)

private theorem tile_rows4_448 : Holds (rowTest 4) 448 456 := @tile (rowTest 4) 448 8 (by kernel_check_true)

private theorem tile_rows4_456 : Holds (rowTest 4) 456 464 := @tile (rowTest 4) 456 8 (by kernel_check_true)

private theorem tile_rows4_464 : Holds (rowTest 4) 464 472 := @tile (rowTest 4) 464 8 (by kernel_check_true)

private theorem tile_rows4_472 : Holds (rowTest 4) 472 480 := @tile (rowTest 4) 472 8 (by kernel_check_true)

private theorem tile_rows4_480 : Holds (rowTest 4) 480 488 := @tile (rowTest 4) 480 8 (by kernel_check_true)

private theorem tile_rows4_488 : Holds (rowTest 4) 488 496 := @tile (rowTest 4) 488 8 (by kernel_check_true)

private theorem tile_rows4_496 : Holds (rowTest 4) 496 504 := @tile (rowTest 4) 496 8 (by kernel_check_true)

private theorem tile_rows4_504 : Holds (rowTest 4) 504 512 := @tile (rowTest 4) 504 8 (by kernel_check_true)

private theorem tile_rows4_512 : Holds (rowTest 4) 512 520 := @tile (rowTest 4) 512 8 (by kernel_check_true)

private theorem tile_rows4_520 : Holds (rowTest 4) 520 528 := @tile (rowTest 4) 520 8 (by kernel_check_true)

private theorem tile_rows4_528 : Holds (rowTest 4) 528 536 := @tile (rowTest 4) 528 8 (by kernel_check_true)

private theorem tile_rows4_536 : Holds (rowTest 4) 536 544 := @tile (rowTest 4) 536 8 (by kernel_check_true)

private theorem tile_rows4_544 : Holds (rowTest 4) 544 552 := @tile (rowTest 4) 544 8 (by kernel_check_true)

private theorem tile_rows4_552 : Holds (rowTest 4) 552 560 := @tile (rowTest 4) 552 8 (by kernel_check_true)

private theorem tile_rows4_560 : Holds (rowTest 4) 560 568 := @tile (rowTest 4) 560 8 (by kernel_check_true)

private theorem tile_rows4_568 : Holds (rowTest 4) 568 576 := @tile (rowTest 4) 568 8 (by kernel_check_true)

private theorem tile_rows4_576 : Holds (rowTest 4) 576 584 := @tile (rowTest 4) 576 8 (by kernel_check_true)

private theorem tile_rows4_584 : Holds (rowTest 4) 584 592 := @tile (rowTest 4) 584 8 (by kernel_check_true)

private theorem tile_rows4_592 : Holds (rowTest 4) 592 600 := @tile (rowTest 4) 592 8 (by kernel_check_true)

private theorem tile_rows4_600 : Holds (rowTest 4) 600 608 := @tile (rowTest 4) 600 8 (by kernel_check_true)

private theorem tile_rows4_608 : Holds (rowTest 4) 608 616 := @tile (rowTest 4) 608 8 (by kernel_check_true)

private theorem tile_rows4_616 : Holds (rowTest 4) 616 624 := @tile (rowTest 4) 616 8 (by kernel_check_true)

private theorem tile_rows4_624 : Holds (rowTest 4) 624 632 := @tile (rowTest 4) 624 8 (by kernel_check_true)

private theorem tile_rows4_632 : Holds (rowTest 4) 632 640 := @tile (rowTest 4) 632 8 (by kernel_check_true)

theorem rows4_320 : Holds (rowTest 4) 320 640 :=
  (join (join (join (join (join tile_rows4_320 tile_rows4_328) (join tile_rows4_336 (join tile_rows4_344 tile_rows4_352))) (join (join tile_rows4_360 tile_rows4_368) (join tile_rows4_376 (join tile_rows4_384 tile_rows4_392)))) (join (join (join tile_rows4_400 tile_rows4_408) (join tile_rows4_416 (join tile_rows4_424 tile_rows4_432))) (join (join tile_rows4_440 tile_rows4_448) (join tile_rows4_456 (join tile_rows4_464 tile_rows4_472))))) (join (join (join (join tile_rows4_480 tile_rows4_488) (join tile_rows4_496 (join tile_rows4_504 tile_rows4_512))) (join (join tile_rows4_520 tile_rows4_528) (join tile_rows4_536 (join tile_rows4_544 tile_rows4_552)))) (join (join (join tile_rows4_560 tile_rows4_568) (join tile_rows4_576 (join tile_rows4_584 tile_rows4_592))) (join (join tile_rows4_600 tile_rows4_608) (join tile_rows4_616 (join tile_rows4_624 tile_rows4_632))))))

end Levine.SpaceCensus.Archive
