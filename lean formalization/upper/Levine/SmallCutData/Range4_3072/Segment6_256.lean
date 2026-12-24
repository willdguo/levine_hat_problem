import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p6_256 : Holds (test 6) 256 268 := @tile (test 6) 256 12 (by kernel_check_true)
private theorem p6_268 : Holds (test 6) 268 280 := @tile (test 6) 268 12 (by kernel_check_true)
private theorem p6_280 : Holds (test 6) 280 292 := @tile (test 6) 280 12 (by kernel_check_true)
private theorem p6_292 : Holds (test 6) 292 304 := @tile (test 6) 292 12 (by kernel_check_true)
private theorem p6_304 : Holds (test 6) 304 316 := @tile (test 6) 304 12 (by kernel_check_true)
private theorem p6_316 : Holds (test 6) 316 328 := @tile (test 6) 316 12 (by kernel_check_true)
private theorem p6_328 : Holds (test 6) 328 340 := @tile (test 6) 328 12 (by kernel_check_true)
private theorem p6_340 : Holds (test 6) 340 352 := @tile (test 6) 340 12 (by kernel_check_true)
private theorem p6_352 : Holds (test 6) 352 364 := @tile (test 6) 352 12 (by kernel_check_true)
private theorem p6_364 : Holds (test 6) 364 376 := @tile (test 6) 364 12 (by kernel_check_true)
private theorem p6_376 : Holds (test 6) 376 388 := @tile (test 6) 376 12 (by kernel_check_true)
private theorem p6_388 : Holds (test 6) 388 400 := @tile (test 6) 388 12 (by kernel_check_true)
private theorem p6_400 : Holds (test 6) 400 412 := @tile (test 6) 400 12 (by kernel_check_true)
private theorem p6_412 : Holds (test 6) 412 424 := @tile (test 6) 412 12 (by kernel_check_true)
private theorem p6_424 : Holds (test 6) 424 436 := @tile (test 6) 424 12 (by kernel_check_true)
private theorem p6_436 : Holds (test 6) 436 448 := @tile (test 6) 436 12 (by kernel_check_true)
private theorem p6_448 : Holds (test 6) 448 460 := @tile (test 6) 448 12 (by kernel_check_true)
private theorem p6_460 : Holds (test 6) 460 472 := @tile (test 6) 460 12 (by kernel_check_true)
private theorem p6_472 : Holds (test 6) 472 484 := @tile (test 6) 472 12 (by kernel_check_true)
private theorem p6_484 : Holds (test 6) 484 496 := @tile (test 6) 484 12 (by kernel_check_true)
private theorem p6_496 : Holds (test 6) 496 508 := @tile (test 6) 496 12 (by kernel_check_true)
private theorem p6_508 : Holds (test 6) 508 512 := @tile (test 6) 508 4 (by kernel_check_true)

theorem segment6_256 : Holds (test 6) 256 512 := (join (join (join (join p6_256 p6_268) (join p6_280 (join p6_292 p6_304))) (join (join p6_316 (join p6_328 p6_340)) (join p6_352 (join p6_364 p6_376)))) (join (join (join p6_388 p6_400) (join p6_412 (join p6_424 p6_436))) (join (join p6_448 (join p6_460 p6_472)) (join p6_484 (join p6_496 p6_508)))))

end Levine.SmallCutTests
