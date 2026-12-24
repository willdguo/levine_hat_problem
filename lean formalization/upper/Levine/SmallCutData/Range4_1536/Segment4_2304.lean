import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_2304 : Holds (test 4) 2304 2316 := @tile (test 4) 2304 12 (by kernel_check_true)
private theorem p4_2316 : Holds (test 4) 2316 2328 := @tile (test 4) 2316 12 (by kernel_check_true)
private theorem p4_2328 : Holds (test 4) 2328 2340 := @tile (test 4) 2328 12 (by kernel_check_true)
private theorem p4_2340 : Holds (test 4) 2340 2352 := @tile (test 4) 2340 12 (by kernel_check_true)
private theorem p4_2352 : Holds (test 4) 2352 2364 := @tile (test 4) 2352 12 (by kernel_check_true)
private theorem p4_2364 : Holds (test 4) 2364 2376 := @tile (test 4) 2364 12 (by kernel_check_true)
private theorem p4_2376 : Holds (test 4) 2376 2388 := @tile (test 4) 2376 12 (by kernel_check_true)
private theorem p4_2388 : Holds (test 4) 2388 2400 := @tile (test 4) 2388 12 (by kernel_check_true)
private theorem p4_2400 : Holds (test 4) 2400 2412 := @tile (test 4) 2400 12 (by kernel_check_true)
private theorem p4_2412 : Holds (test 4) 2412 2424 := @tile (test 4) 2412 12 (by kernel_check_true)
private theorem p4_2424 : Holds (test 4) 2424 2436 := @tile (test 4) 2424 12 (by kernel_check_true)
private theorem p4_2436 : Holds (test 4) 2436 2448 := @tile (test 4) 2436 12 (by kernel_check_true)
private theorem p4_2448 : Holds (test 4) 2448 2460 := @tile (test 4) 2448 12 (by kernel_check_true)
private theorem p4_2460 : Holds (test 4) 2460 2472 := @tile (test 4) 2460 12 (by kernel_check_true)
private theorem p4_2472 : Holds (test 4) 2472 2484 := @tile (test 4) 2472 12 (by kernel_check_true)
private theorem p4_2484 : Holds (test 4) 2484 2496 := @tile (test 4) 2484 12 (by kernel_check_true)
private theorem p4_2496 : Holds (test 4) 2496 2508 := @tile (test 4) 2496 12 (by kernel_check_true)
private theorem p4_2508 : Holds (test 4) 2508 2520 := @tile (test 4) 2508 12 (by kernel_check_true)
private theorem p4_2520 : Holds (test 4) 2520 2532 := @tile (test 4) 2520 12 (by kernel_check_true)
private theorem p4_2532 : Holds (test 4) 2532 2544 := @tile (test 4) 2532 12 (by kernel_check_true)
private theorem p4_2544 : Holds (test 4) 2544 2556 := @tile (test 4) 2544 12 (by kernel_check_true)
private theorem p4_2556 : Holds (test 4) 2556 2560 := @tile (test 4) 2556 4 (by kernel_check_true)

theorem segment4_2304 : Holds (test 4) 2304 2560 := (join (join (join (join p4_2304 p4_2316) (join p4_2328 (join p4_2340 p4_2352))) (join (join p4_2364 (join p4_2376 p4_2388)) (join p4_2400 (join p4_2412 p4_2424)))) (join (join (join p4_2436 p4_2448) (join p4_2460 (join p4_2472 p4_2484))) (join (join p4_2496 (join p4_2508 p4_2520)) (join p4_2532 (join p4_2544 p4_2556)))))

end Levine.SmallCutTests
