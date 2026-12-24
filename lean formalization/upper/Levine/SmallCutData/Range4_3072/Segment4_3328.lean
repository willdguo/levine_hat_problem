import Levine.SmallCutArchiveCheck

namespace Levine.SmallCutTests
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem p4_3328 : Holds (test 4) 3328 3340 := @tile (test 4) 3328 12 (by kernel_check_true)
private theorem p4_3340 : Holds (test 4) 3340 3352 := @tile (test 4) 3340 12 (by kernel_check_true)
private theorem p4_3352 : Holds (test 4) 3352 3364 := @tile (test 4) 3352 12 (by kernel_check_true)
private theorem p4_3364 : Holds (test 4) 3364 3376 := @tile (test 4) 3364 12 (by kernel_check_true)
private theorem p4_3376 : Holds (test 4) 3376 3388 := @tile (test 4) 3376 12 (by kernel_check_true)
private theorem p4_3388 : Holds (test 4) 3388 3400 := @tile (test 4) 3388 12 (by kernel_check_true)
private theorem p4_3400 : Holds (test 4) 3400 3412 := @tile (test 4) 3400 12 (by kernel_check_true)
private theorem p4_3412 : Holds (test 4) 3412 3424 := @tile (test 4) 3412 12 (by kernel_check_true)
private theorem p4_3424 : Holds (test 4) 3424 3436 := @tile (test 4) 3424 12 (by kernel_check_true)
private theorem p4_3436 : Holds (test 4) 3436 3448 := @tile (test 4) 3436 12 (by kernel_check_true)
private theorem p4_3448 : Holds (test 4) 3448 3460 := @tile (test 4) 3448 12 (by kernel_check_true)
private theorem p4_3460 : Holds (test 4) 3460 3472 := @tile (test 4) 3460 12 (by kernel_check_true)
private theorem p4_3472 : Holds (test 4) 3472 3484 := @tile (test 4) 3472 12 (by kernel_check_true)
private theorem p4_3484 : Holds (test 4) 3484 3496 := @tile (test 4) 3484 12 (by kernel_check_true)
private theorem p4_3496 : Holds (test 4) 3496 3508 := @tile (test 4) 3496 12 (by kernel_check_true)
private theorem p4_3508 : Holds (test 4) 3508 3520 := @tile (test 4) 3508 12 (by kernel_check_true)
private theorem p4_3520 : Holds (test 4) 3520 3532 := @tile (test 4) 3520 12 (by kernel_check_true)
private theorem p4_3532 : Holds (test 4) 3532 3544 := @tile (test 4) 3532 12 (by kernel_check_true)
private theorem p4_3544 : Holds (test 4) 3544 3556 := @tile (test 4) 3544 12 (by kernel_check_true)
private theorem p4_3556 : Holds (test 4) 3556 3568 := @tile (test 4) 3556 12 (by kernel_check_true)
private theorem p4_3568 : Holds (test 4) 3568 3580 := @tile (test 4) 3568 12 (by kernel_check_true)
private theorem p4_3580 : Holds (test 4) 3580 3584 := @tile (test 4) 3580 4 (by kernel_check_true)

theorem segment4_3328 : Holds (test 4) 3328 3584 := (join (join (join (join p4_3328 p4_3340) (join p4_3352 (join p4_3364 p4_3376))) (join (join p4_3388 (join p4_3400 p4_3412)) (join p4_3424 (join p4_3436 p4_3448)))) (join (join (join p4_3460 p4_3472) (join p4_3484 (join p4_3496 p4_3508))) (join (join p4_3520 (join p4_3532 p4_3544)) (join p4_3556 (join p4_3568 p4_3580)))))

end Levine.SmallCutTests
