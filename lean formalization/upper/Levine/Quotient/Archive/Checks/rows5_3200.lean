import Levine.Quotient.CensusBoolean
import Levine.Quotient.Archive.Model

namespace Levine.SpaceCensus.Archive

open CensusTable PackedActions

set_option maxRecDepth 32768
set_option exponentiation.threshold 4096
set_option maxHeartbeats 32000000

private theorem tile_rows5_3200 : Holds (rowTest 5) 3200 3208 := @tile (rowTest 5) 3200 8 (by kernel_check_true)

private theorem tile_rows5_3208 : Holds (rowTest 5) 3208 3216 := @tile (rowTest 5) 3208 8 (by kernel_check_true)

private theorem tile_rows5_3216 : Holds (rowTest 5) 3216 3224 := @tile (rowTest 5) 3216 8 (by kernel_check_true)

private theorem tile_rows5_3224 : Holds (rowTest 5) 3224 3232 := @tile (rowTest 5) 3224 8 (by kernel_check_true)

private theorem tile_rows5_3232 : Holds (rowTest 5) 3232 3240 := @tile (rowTest 5) 3232 8 (by kernel_check_true)

private theorem tile_rows5_3240 : Holds (rowTest 5) 3240 3248 := @tile (rowTest 5) 3240 8 (by kernel_check_true)

private theorem tile_rows5_3248 : Holds (rowTest 5) 3248 3256 := @tile (rowTest 5) 3248 8 (by kernel_check_true)

private theorem tile_rows5_3256 : Holds (rowTest 5) 3256 3264 := @tile (rowTest 5) 3256 8 (by kernel_check_true)

private theorem tile_rows5_3264 : Holds (rowTest 5) 3264 3272 := @tile (rowTest 5) 3264 8 (by kernel_check_true)

private theorem tile_rows5_3272 : Holds (rowTest 5) 3272 3280 := @tile (rowTest 5) 3272 8 (by kernel_check_true)

private theorem tile_rows5_3280 : Holds (rowTest 5) 3280 3288 := @tile (rowTest 5) 3280 8 (by kernel_check_true)

private theorem tile_rows5_3288 : Holds (rowTest 5) 3288 3296 := @tile (rowTest 5) 3288 8 (by kernel_check_true)

private theorem tile_rows5_3296 : Holds (rowTest 5) 3296 3304 := @tile (rowTest 5) 3296 8 (by kernel_check_true)

private theorem tile_rows5_3304 : Holds (rowTest 5) 3304 3312 := @tile (rowTest 5) 3304 8 (by kernel_check_true)

private theorem tile_rows5_3312 : Holds (rowTest 5) 3312 3320 := @tile (rowTest 5) 3312 8 (by kernel_check_true)

private theorem tile_rows5_3320 : Holds (rowTest 5) 3320 3328 := @tile (rowTest 5) 3320 8 (by kernel_check_true)

private theorem tile_rows5_3328 : Holds (rowTest 5) 3328 3336 := @tile (rowTest 5) 3328 8 (by kernel_check_true)

private theorem tile_rows5_3336 : Holds (rowTest 5) 3336 3344 := @tile (rowTest 5) 3336 8 (by kernel_check_true)

private theorem tile_rows5_3344 : Holds (rowTest 5) 3344 3352 := @tile (rowTest 5) 3344 8 (by kernel_check_true)

private theorem tile_rows5_3352 : Holds (rowTest 5) 3352 3360 := @tile (rowTest 5) 3352 8 (by kernel_check_true)

private theorem tile_rows5_3360 : Holds (rowTest 5) 3360 3368 := @tile (rowTest 5) 3360 8 (by kernel_check_true)

private theorem tile_rows5_3368 : Holds (rowTest 5) 3368 3376 := @tile (rowTest 5) 3368 8 (by kernel_check_true)

private theorem tile_rows5_3376 : Holds (rowTest 5) 3376 3384 := @tile (rowTest 5) 3376 8 (by kernel_check_true)

private theorem tile_rows5_3384 : Holds (rowTest 5) 3384 3392 := @tile (rowTest 5) 3384 8 (by kernel_check_true)

private theorem tile_rows5_3392 : Holds (rowTest 5) 3392 3400 := @tile (rowTest 5) 3392 8 (by kernel_check_true)

private theorem tile_rows5_3400 : Holds (rowTest 5) 3400 3408 := @tile (rowTest 5) 3400 8 (by kernel_check_true)

private theorem tile_rows5_3408 : Holds (rowTest 5) 3408 3416 := @tile (rowTest 5) 3408 8 (by kernel_check_true)

private theorem tile_rows5_3416 : Holds (rowTest 5) 3416 3424 := @tile (rowTest 5) 3416 8 (by kernel_check_true)

private theorem tile_rows5_3424 : Holds (rowTest 5) 3424 3432 := @tile (rowTest 5) 3424 8 (by kernel_check_true)

private theorem tile_rows5_3432 : Holds (rowTest 5) 3432 3440 := @tile (rowTest 5) 3432 8 (by kernel_check_true)

private theorem tile_rows5_3440 : Holds (rowTest 5) 3440 3448 := @tile (rowTest 5) 3440 8 (by kernel_check_true)

private theorem tile_rows5_3448 : Holds (rowTest 5) 3448 3456 := @tile (rowTest 5) 3448 8 (by kernel_check_true)

private theorem tile_rows5_3456 : Holds (rowTest 5) 3456 3464 := @tile (rowTest 5) 3456 8 (by kernel_check_true)

private theorem tile_rows5_3464 : Holds (rowTest 5) 3464 3472 := @tile (rowTest 5) 3464 8 (by kernel_check_true)

private theorem tile_rows5_3472 : Holds (rowTest 5) 3472 3480 := @tile (rowTest 5) 3472 8 (by kernel_check_true)

private theorem tile_rows5_3480 : Holds (rowTest 5) 3480 3488 := @tile (rowTest 5) 3480 8 (by kernel_check_true)

private theorem tile_rows5_3488 : Holds (rowTest 5) 3488 3496 := @tile (rowTest 5) 3488 8 (by kernel_check_true)

private theorem tile_rows5_3496 : Holds (rowTest 5) 3496 3504 := @tile (rowTest 5) 3496 8 (by kernel_check_true)

private theorem tile_rows5_3504 : Holds (rowTest 5) 3504 3512 := @tile (rowTest 5) 3504 8 (by kernel_check_true)

private theorem tile_rows5_3512 : Holds (rowTest 5) 3512 3520 := @tile (rowTest 5) 3512 8 (by kernel_check_true)

theorem rows5_3200 : Holds (rowTest 5) 3200 3520 :=
  (join (join (join (join (join tile_rows5_3200 tile_rows5_3208) (join tile_rows5_3216 (join tile_rows5_3224 tile_rows5_3232))) (join (join tile_rows5_3240 tile_rows5_3248) (join tile_rows5_3256 (join tile_rows5_3264 tile_rows5_3272)))) (join (join (join tile_rows5_3280 tile_rows5_3288) (join tile_rows5_3296 (join tile_rows5_3304 tile_rows5_3312))) (join (join tile_rows5_3320 tile_rows5_3328) (join tile_rows5_3336 (join tile_rows5_3344 tile_rows5_3352))))) (join (join (join (join tile_rows5_3360 tile_rows5_3368) (join tile_rows5_3376 (join tile_rows5_3384 tile_rows5_3392))) (join (join tile_rows5_3400 tile_rows5_3408) (join tile_rows5_3416 (join tile_rows5_3424 tile_rows5_3432)))) (join (join (join tile_rows5_3440 tile_rows5_3448) (join tile_rows5_3456 (join tile_rows5_3464 tile_rows5_3472))) (join (join tile_rows5_3480 tile_rows5_3488) (join tile_rows5_3496 (join tile_rows5_3504 tile_rows5_3512))))))

private theorem tile_rows5_3520 : Holds (rowTest 5) 3520 3528 := @tile (rowTest 5) 3520 8 (by kernel_check_true)

private theorem tile_rows5_3528 : Holds (rowTest 5) 3528 3536 := @tile (rowTest 5) 3528 8 (by kernel_check_true)

private theorem tile_rows5_3536 : Holds (rowTest 5) 3536 3544 := @tile (rowTest 5) 3536 8 (by kernel_check_true)

private theorem tile_rows5_3544 : Holds (rowTest 5) 3544 3552 := @tile (rowTest 5) 3544 8 (by kernel_check_true)

private theorem tile_rows5_3552 : Holds (rowTest 5) 3552 3560 := @tile (rowTest 5) 3552 8 (by kernel_check_true)

private theorem tile_rows5_3560 : Holds (rowTest 5) 3560 3568 := @tile (rowTest 5) 3560 8 (by kernel_check_true)

private theorem tile_rows5_3568 : Holds (rowTest 5) 3568 3576 := @tile (rowTest 5) 3568 8 (by kernel_check_true)

private theorem tile_rows5_3576 : Holds (rowTest 5) 3576 3584 := @tile (rowTest 5) 3576 8 (by kernel_check_true)

private theorem tile_rows5_3584 : Holds (rowTest 5) 3584 3592 := @tile (rowTest 5) 3584 8 (by kernel_check_true)

private theorem tile_rows5_3592 : Holds (rowTest 5) 3592 3600 := @tile (rowTest 5) 3592 8 (by kernel_check_true)

private theorem tile_rows5_3600 : Holds (rowTest 5) 3600 3608 := @tile (rowTest 5) 3600 8 (by kernel_check_true)

private theorem tile_rows5_3608 : Holds (rowTest 5) 3608 3616 := @tile (rowTest 5) 3608 8 (by kernel_check_true)

private theorem tile_rows5_3616 : Holds (rowTest 5) 3616 3624 := @tile (rowTest 5) 3616 8 (by kernel_check_true)

private theorem tile_rows5_3624 : Holds (rowTest 5) 3624 3632 := @tile (rowTest 5) 3624 8 (by kernel_check_true)

private theorem tile_rows5_3632 : Holds (rowTest 5) 3632 3640 := @tile (rowTest 5) 3632 8 (by kernel_check_true)

private theorem tile_rows5_3640 : Holds (rowTest 5) 3640 3648 := @tile (rowTest 5) 3640 8 (by kernel_check_true)

private theorem tile_rows5_3648 : Holds (rowTest 5) 3648 3656 := @tile (rowTest 5) 3648 8 (by kernel_check_true)

private theorem tile_rows5_3656 : Holds (rowTest 5) 3656 3664 := @tile (rowTest 5) 3656 8 (by kernel_check_true)

private theorem tile_rows5_3664 : Holds (rowTest 5) 3664 3672 := @tile (rowTest 5) 3664 8 (by kernel_check_true)

private theorem tile_rows5_3672 : Holds (rowTest 5) 3672 3680 := @tile (rowTest 5) 3672 8 (by kernel_check_true)

private theorem tile_rows5_3680 : Holds (rowTest 5) 3680 3688 := @tile (rowTest 5) 3680 8 (by kernel_check_true)

private theorem tile_rows5_3688 : Holds (rowTest 5) 3688 3696 := @tile (rowTest 5) 3688 8 (by kernel_check_true)

private theorem tile_rows5_3696 : Holds (rowTest 5) 3696 3704 := @tile (rowTest 5) 3696 8 (by kernel_check_true)

private theorem tile_rows5_3704 : Holds (rowTest 5) 3704 3712 := @tile (rowTest 5) 3704 8 (by kernel_check_true)

private theorem tile_rows5_3712 : Holds (rowTest 5) 3712 3720 := @tile (rowTest 5) 3712 8 (by kernel_check_true)

private theorem tile_rows5_3720 : Holds (rowTest 5) 3720 3728 := @tile (rowTest 5) 3720 8 (by kernel_check_true)

private theorem tile_rows5_3728 : Holds (rowTest 5) 3728 3736 := @tile (rowTest 5) 3728 8 (by kernel_check_true)

private theorem tile_rows5_3736 : Holds (rowTest 5) 3736 3744 := @tile (rowTest 5) 3736 8 (by kernel_check_true)

private theorem tile_rows5_3744 : Holds (rowTest 5) 3744 3752 := @tile (rowTest 5) 3744 8 (by kernel_check_true)

private theorem tile_rows5_3752 : Holds (rowTest 5) 3752 3760 := @tile (rowTest 5) 3752 8 (by kernel_check_true)

private theorem tile_rows5_3760 : Holds (rowTest 5) 3760 3768 := @tile (rowTest 5) 3760 8 (by kernel_check_true)

private theorem tile_rows5_3768 : Holds (rowTest 5) 3768 3776 := @tile (rowTest 5) 3768 8 (by kernel_check_true)

private theorem tile_rows5_3776 : Holds (rowTest 5) 3776 3784 := @tile (rowTest 5) 3776 8 (by kernel_check_true)

private theorem tile_rows5_3784 : Holds (rowTest 5) 3784 3792 := @tile (rowTest 5) 3784 8 (by kernel_check_true)

private theorem tile_rows5_3792 : Holds (rowTest 5) 3792 3800 := @tile (rowTest 5) 3792 8 (by kernel_check_true)

private theorem tile_rows5_3800 : Holds (rowTest 5) 3800 3808 := @tile (rowTest 5) 3800 8 (by kernel_check_true)

private theorem tile_rows5_3808 : Holds (rowTest 5) 3808 3816 := @tile (rowTest 5) 3808 8 (by kernel_check_true)

private theorem tile_rows5_3816 : Holds (rowTest 5) 3816 3824 := @tile (rowTest 5) 3816 8 (by kernel_check_true)

private theorem tile_rows5_3824 : Holds (rowTest 5) 3824 3832 := @tile (rowTest 5) 3824 8 (by kernel_check_true)

private theorem tile_rows5_3832 : Holds (rowTest 5) 3832 3840 := @tile (rowTest 5) 3832 8 (by kernel_check_true)

theorem rows5_3520 : Holds (rowTest 5) 3520 3840 :=
  (join (join (join (join (join tile_rows5_3520 tile_rows5_3528) (join tile_rows5_3536 (join tile_rows5_3544 tile_rows5_3552))) (join (join tile_rows5_3560 tile_rows5_3568) (join tile_rows5_3576 (join tile_rows5_3584 tile_rows5_3592)))) (join (join (join tile_rows5_3600 tile_rows5_3608) (join tile_rows5_3616 (join tile_rows5_3624 tile_rows5_3632))) (join (join tile_rows5_3640 tile_rows5_3648) (join tile_rows5_3656 (join tile_rows5_3664 tile_rows5_3672))))) (join (join (join (join tile_rows5_3680 tile_rows5_3688) (join tile_rows5_3696 (join tile_rows5_3704 tile_rows5_3712))) (join (join tile_rows5_3720 tile_rows5_3728) (join tile_rows5_3736 (join tile_rows5_3744 tile_rows5_3752)))) (join (join (join tile_rows5_3760 tile_rows5_3768) (join tile_rows5_3776 (join tile_rows5_3784 tile_rows5_3792))) (join (join tile_rows5_3800 tile_rows5_3808) (join tile_rows5_3816 (join tile_rows5_3824 tile_rows5_3832))))))

end Levine.SpaceCensus.Archive
