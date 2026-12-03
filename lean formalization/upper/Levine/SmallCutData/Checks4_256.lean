import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_256 : Holds (test 4) 256 268 := @tile (test 4) 256 12 (by kernel_check_true)
private theorem p4_268 : Holds (test 4) 268 280 := @tile (test 4) 268 12 (by kernel_check_true)
private theorem p4_280 : Holds (test 4) 280 292 := @tile (test 4) 280 12 (by kernel_check_true)
private theorem p4_292 : Holds (test 4) 292 304 := @tile (test 4) 292 12 (by kernel_check_true)
private theorem p4_304 : Holds (test 4) 304 316 := @tile (test 4) 304 12 (by kernel_check_true)
private theorem p4_316 : Holds (test 4) 316 328 := @tile (test 4) 316 12 (by kernel_check_true)
private theorem p4_328 : Holds (test 4) 328 340 := @tile (test 4) 328 12 (by kernel_check_true)
private theorem p4_340 : Holds (test 4) 340 352 := @tile (test 4) 340 12 (by kernel_check_true)
private theorem p4_352 : Holds (test 4) 352 364 := @tile (test 4) 352 12 (by kernel_check_true)
private theorem p4_364 : Holds (test 4) 364 376 := @tile (test 4) 364 12 (by kernel_check_true)
private theorem p4_376 : Holds (test 4) 376 388 := @tile (test 4) 376 12 (by kernel_check_true)
private theorem p4_388 : Holds (test 4) 388 400 := @tile (test 4) 388 12 (by kernel_check_true)
private theorem p4_400 : Holds (test 4) 400 412 := @tile (test 4) 400 12 (by kernel_check_true)
private theorem p4_412 : Holds (test 4) 412 424 := @tile (test 4) 412 12 (by kernel_check_true)
private theorem p4_424 : Holds (test 4) 424 436 := @tile (test 4) 424 12 (by kernel_check_true)
private theorem p4_436 : Holds (test 4) 436 448 := @tile (test 4) 436 12 (by kernel_check_true)
private theorem p4_448 : Holds (test 4) 448 460 := @tile (test 4) 448 12 (by kernel_check_true)
private theorem p4_460 : Holds (test 4) 460 472 := @tile (test 4) 460 12 (by kernel_check_true)
private theorem p4_472 : Holds (test 4) 472 484 := @tile (test 4) 472 12 (by kernel_check_true)
private theorem p4_484 : Holds (test 4) 484 496 := @tile (test 4) 484 12 (by kernel_check_true)
private theorem p4_496 : Holds (test 4) 496 508 := @tile (test 4) 496 12 (by kernel_check_true)
private theorem p4_508 : Holds (test 4) 508 512 := @tile (test 4) 508 4 (by kernel_check_true)

theorem segment4_256 : Holds (test 4) 256 512 := (join (join (join (join p4_256 p4_268) (join p4_280 (join p4_292 p4_304))) (join (join p4_316 (join p4_328 p4_340)) (join p4_352 (join p4_364 p4_376)))) (join (join (join p4_388 p4_400) (join p4_412 (join p4_424 p4_436))) (join (join p4_448 (join p4_460 p4_472)) (join p4_484 (join p4_496 p4_508)))))

end Levine.SmallCutTests
