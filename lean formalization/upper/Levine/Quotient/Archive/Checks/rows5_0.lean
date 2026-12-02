import Levine.Quotient.CensusBoolean
import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows5_0 : Holds (rowTest 5) 0 8 := @tile (rowTest 5) 0 8 (by kernel_check_true)

private theorem tile_rows5_8 : Holds (rowTest 5) 8 16 := @tile (rowTest 5) 8 8 (by kernel_check_true)

private theorem tile_rows5_16 : Holds (rowTest 5) 16 24 := @tile (rowTest 5) 16 8 (by kernel_check_true)

private theorem tile_rows5_24 : Holds (rowTest 5) 24 32 := @tile (rowTest 5) 24 8 (by kernel_check_true)

private theorem tile_rows5_32 : Holds (rowTest 5) 32 40 := @tile (rowTest 5) 32 8 (by kernel_check_true)

private theorem tile_rows5_40 : Holds (rowTest 5) 40 48 := @tile (rowTest 5) 40 8 (by kernel_check_true)

private theorem tile_rows5_48 : Holds (rowTest 5) 48 56 := @tile (rowTest 5) 48 8 (by kernel_check_true)

private theorem tile_rows5_56 : Holds (rowTest 5) 56 64 := @tile (rowTest 5) 56 8 (by kernel_check_true)

private theorem tile_rows5_64 : Holds (rowTest 5) 64 72 := @tile (rowTest 5) 64 8 (by kernel_check_true)

private theorem tile_rows5_72 : Holds (rowTest 5) 72 80 := @tile (rowTest 5) 72 8 (by kernel_check_true)

private theorem tile_rows5_80 : Holds (rowTest 5) 80 88 := @tile (rowTest 5) 80 8 (by kernel_check_true)

private theorem tile_rows5_88 : Holds (rowTest 5) 88 96 := @tile (rowTest 5) 88 8 (by kernel_check_true)

private theorem tile_rows5_96 : Holds (rowTest 5) 96 104 := @tile (rowTest 5) 96 8 (by kernel_check_true)

private theorem tile_rows5_104 : Holds (rowTest 5) 104 112 := @tile (rowTest 5) 104 8 (by kernel_check_true)

private theorem tile_rows5_112 : Holds (rowTest 5) 112 120 := @tile (rowTest 5) 112 8 (by kernel_check_true)

private theorem tile_rows5_120 : Holds (rowTest 5) 120 128 := @tile (rowTest 5) 120 8 (by kernel_check_true)

private theorem tile_rows5_128 : Holds (rowTest 5) 128 136 := @tile (rowTest 5) 128 8 (by kernel_check_true)

private theorem tile_rows5_136 : Holds (rowTest 5) 136 144 := @tile (rowTest 5) 136 8 (by kernel_check_true)

private theorem tile_rows5_144 : Holds (rowTest 5) 144 152 := @tile (rowTest 5) 144 8 (by kernel_check_true)

private theorem tile_rows5_152 : Holds (rowTest 5) 152 160 := @tile (rowTest 5) 152 8 (by kernel_check_true)

private theorem tile_rows5_160 : Holds (rowTest 5) 160 168 := @tile (rowTest 5) 160 8 (by kernel_check_true)

private theorem tile_rows5_168 : Holds (rowTest 5) 168 176 := @tile (rowTest 5) 168 8 (by kernel_check_true)

private theorem tile_rows5_176 : Holds (rowTest 5) 176 184 := @tile (rowTest 5) 176 8 (by kernel_check_true)

private theorem tile_rows5_184 : Holds (rowTest 5) 184 192 := @tile (rowTest 5) 184 8 (by kernel_check_true)

private theorem tile_rows5_192 : Holds (rowTest 5) 192 200 := @tile (rowTest 5) 192 8 (by kernel_check_true)

private theorem tile_rows5_200 : Holds (rowTest 5) 200 208 := @tile (rowTest 5) 200 8 (by kernel_check_true)

private theorem tile_rows5_208 : Holds (rowTest 5) 208 216 := @tile (rowTest 5) 208 8 (by kernel_check_true)

private theorem tile_rows5_216 : Holds (rowTest 5) 216 224 := @tile (rowTest 5) 216 8 (by kernel_check_true)

private theorem tile_rows5_224 : Holds (rowTest 5) 224 232 := @tile (rowTest 5) 224 8 (by kernel_check_true)

private theorem tile_rows5_232 : Holds (rowTest 5) 232 240 := @tile (rowTest 5) 232 8 (by kernel_check_true)

private theorem tile_rows5_240 : Holds (rowTest 5) 240 248 := @tile (rowTest 5) 240 8 (by kernel_check_true)

private theorem tile_rows5_248 : Holds (rowTest 5) 248 256 := @tile (rowTest 5) 248 8 (by kernel_check_true)

private theorem tile_rows5_256 : Holds (rowTest 5) 256 264 := @tile (rowTest 5) 256 8 (by kernel_check_true)

private theorem tile_rows5_264 : Holds (rowTest 5) 264 272 := @tile (rowTest 5) 264 8 (by kernel_check_true)

private theorem tile_rows5_272 : Holds (rowTest 5) 272 280 := @tile (rowTest 5) 272 8 (by kernel_check_true)

private theorem tile_rows5_280 : Holds (rowTest 5) 280 288 := @tile (rowTest 5) 280 8 (by kernel_check_true)

private theorem tile_rows5_288 : Holds (rowTest 5) 288 296 := @tile (rowTest 5) 288 8 (by kernel_check_true)

private theorem tile_rows5_296 : Holds (rowTest 5) 296 304 := @tile (rowTest 5) 296 8 (by kernel_check_true)

private theorem tile_rows5_304 : Holds (rowTest 5) 304 312 := @tile (rowTest 5) 304 8 (by kernel_check_true)

private theorem tile_rows5_312 : Holds (rowTest 5) 312 320 := @tile (rowTest 5) 312 8 (by kernel_check_true)

theorem rows5_0 : Holds (rowTest 5) 0 320 :=
  (join (join (join (join (join tile_rows5_0 tile_rows5_8) (join tile_rows5_16 (join tile_rows5_24 tile_rows5_32))) (join (join tile_rows5_40 tile_rows5_48) (join tile_rows5_56 (join tile_rows5_64 tile_rows5_72)))) (join (join (join tile_rows5_80 tile_rows5_88) (join tile_rows5_96 (join tile_rows5_104 tile_rows5_112))) (join (join tile_rows5_120 tile_rows5_128) (join tile_rows5_136 (join tile_rows5_144 tile_rows5_152))))) (join (join (join (join tile_rows5_160 tile_rows5_168) (join tile_rows5_176 (join tile_rows5_184 tile_rows5_192))) (join (join tile_rows5_200 tile_rows5_208) (join tile_rows5_216 (join tile_rows5_224 tile_rows5_232)))) (join (join (join tile_rows5_240 tile_rows5_248) (join tile_rows5_256 (join tile_rows5_264 tile_rows5_272))) (join (join tile_rows5_280 tile_rows5_288) (join tile_rows5_296 (join tile_rows5_304 tile_rows5_312))))))

private theorem tile_rows5_320 : Holds (rowTest 5) 320 328 := @tile (rowTest 5) 320 8 (by kernel_check_true)

private theorem tile_rows5_328 : Holds (rowTest 5) 328 336 := @tile (rowTest 5) 328 8 (by kernel_check_true)

private theorem tile_rows5_336 : Holds (rowTest 5) 336 344 := @tile (rowTest 5) 336 8 (by kernel_check_true)

private theorem tile_rows5_344 : Holds (rowTest 5) 344 352 := @tile (rowTest 5) 344 8 (by kernel_check_true)

private theorem tile_rows5_352 : Holds (rowTest 5) 352 360 := @tile (rowTest 5) 352 8 (by kernel_check_true)

private theorem tile_rows5_360 : Holds (rowTest 5) 360 368 := @tile (rowTest 5) 360 8 (by kernel_check_true)

private theorem tile_rows5_368 : Holds (rowTest 5) 368 376 := @tile (rowTest 5) 368 8 (by kernel_check_true)

private theorem tile_rows5_376 : Holds (rowTest 5) 376 384 := @tile (rowTest 5) 376 8 (by kernel_check_true)

private theorem tile_rows5_384 : Holds (rowTest 5) 384 392 := @tile (rowTest 5) 384 8 (by kernel_check_true)

private theorem tile_rows5_392 : Holds (rowTest 5) 392 400 := @tile (rowTest 5) 392 8 (by kernel_check_true)

private theorem tile_rows5_400 : Holds (rowTest 5) 400 408 := @tile (rowTest 5) 400 8 (by kernel_check_true)

private theorem tile_rows5_408 : Holds (rowTest 5) 408 416 := @tile (rowTest 5) 408 8 (by kernel_check_true)

private theorem tile_rows5_416 : Holds (rowTest 5) 416 424 := @tile (rowTest 5) 416 8 (by kernel_check_true)

private theorem tile_rows5_424 : Holds (rowTest 5) 424 432 := @tile (rowTest 5) 424 8 (by kernel_check_true)

private theorem tile_rows5_432 : Holds (rowTest 5) 432 440 := @tile (rowTest 5) 432 8 (by kernel_check_true)

private theorem tile_rows5_440 : Holds (rowTest 5) 440 448 := @tile (rowTest 5) 440 8 (by kernel_check_true)

private theorem tile_rows5_448 : Holds (rowTest 5) 448 456 := @tile (rowTest 5) 448 8 (by kernel_check_true)

private theorem tile_rows5_456 : Holds (rowTest 5) 456 464 := @tile (rowTest 5) 456 8 (by kernel_check_true)

private theorem tile_rows5_464 : Holds (rowTest 5) 464 472 := @tile (rowTest 5) 464 8 (by kernel_check_true)

private theorem tile_rows5_472 : Holds (rowTest 5) 472 480 := @tile (rowTest 5) 472 8 (by kernel_check_true)

private theorem tile_rows5_480 : Holds (rowTest 5) 480 488 := @tile (rowTest 5) 480 8 (by kernel_check_true)

private theorem tile_rows5_488 : Holds (rowTest 5) 488 496 := @tile (rowTest 5) 488 8 (by kernel_check_true)

private theorem tile_rows5_496 : Holds (rowTest 5) 496 504 := @tile (rowTest 5) 496 8 (by kernel_check_true)

private theorem tile_rows5_504 : Holds (rowTest 5) 504 512 := @tile (rowTest 5) 504 8 (by kernel_check_true)

private theorem tile_rows5_512 : Holds (rowTest 5) 512 520 := @tile (rowTest 5) 512 8 (by kernel_check_true)

private theorem tile_rows5_520 : Holds (rowTest 5) 520 528 := @tile (rowTest 5) 520 8 (by kernel_check_true)

private theorem tile_rows5_528 : Holds (rowTest 5) 528 536 := @tile (rowTest 5) 528 8 (by kernel_check_true)

private theorem tile_rows5_536 : Holds (rowTest 5) 536 544 := @tile (rowTest 5) 536 8 (by kernel_check_true)

private theorem tile_rows5_544 : Holds (rowTest 5) 544 552 := @tile (rowTest 5) 544 8 (by kernel_check_true)

private theorem tile_rows5_552 : Holds (rowTest 5) 552 560 := @tile (rowTest 5) 552 8 (by kernel_check_true)

private theorem tile_rows5_560 : Holds (rowTest 5) 560 568 := @tile (rowTest 5) 560 8 (by kernel_check_true)

private theorem tile_rows5_568 : Holds (rowTest 5) 568 576 := @tile (rowTest 5) 568 8 (by kernel_check_true)

private theorem tile_rows5_576 : Holds (rowTest 5) 576 584 := @tile (rowTest 5) 576 8 (by kernel_check_true)

private theorem tile_rows5_584 : Holds (rowTest 5) 584 592 := @tile (rowTest 5) 584 8 (by kernel_check_true)

private theorem tile_rows5_592 : Holds (rowTest 5) 592 600 := @tile (rowTest 5) 592 8 (by kernel_check_true)

private theorem tile_rows5_600 : Holds (rowTest 5) 600 608 := @tile (rowTest 5) 600 8 (by kernel_check_true)

private theorem tile_rows5_608 : Holds (rowTest 5) 608 616 := @tile (rowTest 5) 608 8 (by kernel_check_true)

private theorem tile_rows5_616 : Holds (rowTest 5) 616 624 := @tile (rowTest 5) 616 8 (by kernel_check_true)

private theorem tile_rows5_624 : Holds (rowTest 5) 624 632 := @tile (rowTest 5) 624 8 (by kernel_check_true)

private theorem tile_rows5_632 : Holds (rowTest 5) 632 640 := @tile (rowTest 5) 632 8 (by kernel_check_true)

theorem rows5_320 : Holds (rowTest 5) 320 640 :=
  (join (join (join (join (join tile_rows5_320 tile_rows5_328) (join tile_rows5_336 (join tile_rows5_344 tile_rows5_352))) (join (join tile_rows5_360 tile_rows5_368) (join tile_rows5_376 (join tile_rows5_384 tile_rows5_392)))) (join (join (join tile_rows5_400 tile_rows5_408) (join tile_rows5_416 (join tile_rows5_424 tile_rows5_432))) (join (join tile_rows5_440 tile_rows5_448) (join tile_rows5_456 (join tile_rows5_464 tile_rows5_472))))) (join (join (join (join tile_rows5_480 tile_rows5_488) (join tile_rows5_496 (join tile_rows5_504 tile_rows5_512))) (join (join tile_rows5_520 tile_rows5_528) (join tile_rows5_536 (join tile_rows5_544 tile_rows5_552)))) (join (join (join tile_rows5_560 tile_rows5_568) (join tile_rows5_576 (join tile_rows5_584 tile_rows5_592))) (join (join tile_rows5_600 tile_rows5_608) (join tile_rows5_616 (join tile_rows5_624 tile_rows5_632))))))

end Levine.SpaceCensus.Archive
