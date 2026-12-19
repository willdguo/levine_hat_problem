import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile3328 : Holds test 3328 3332 :=
  @tile test 3328 4 (by kernel_check_true)

private theorem tile3332 : Holds test 3332 3336 :=
  @tile test 3332 4 (by kernel_check_true)

private theorem tile3336 : Holds test 3336 3340 :=
  @tile test 3336 4 (by kernel_check_true)

private theorem tile3340 : Holds test 3340 3344 :=
  @tile test 3340 4 (by kernel_check_true)

private theorem tile3344 : Holds test 3344 3348 :=
  @tile test 3344 4 (by kernel_check_true)

private theorem tile3348 : Holds test 3348 3352 :=
  @tile test 3348 4 (by kernel_check_true)

private theorem tile3352 : Holds test 3352 3356 :=
  @tile test 3352 4 (by kernel_check_true)

private theorem tile3356 : Holds test 3356 3360 :=
  @tile test 3356 4 (by kernel_check_true)

private theorem tile3360 : Holds test 3360 3364 :=
  @tile test 3360 4 (by kernel_check_true)

private theorem tile3364 : Holds test 3364 3368 :=
  @tile test 3364 4 (by kernel_check_true)

private theorem tile3368 : Holds test 3368 3372 :=
  @tile test 3368 4 (by kernel_check_true)

private theorem tile3372 : Holds test 3372 3376 :=
  @tile test 3372 4 (by kernel_check_true)

private theorem tile3376 : Holds test 3376 3380 :=
  @tile test 3376 4 (by kernel_check_true)

private theorem tile3380 : Holds test 3380 3384 :=
  @tile test 3380 4 (by kernel_check_true)

private theorem tile3384 : Holds test 3384 3388 :=
  @tile test 3384 4 (by kernel_check_true)

private theorem tile3388 : Holds test 3388 3392 :=
  @tile test 3388 4 (by kernel_check_true)

private theorem tile3392 : Holds test 3392 3396 :=
  @tile test 3392 4 (by kernel_check_true)

private theorem tile3396 : Holds test 3396 3400 :=
  @tile test 3396 4 (by kernel_check_true)

private theorem tile3400 : Holds test 3400 3404 :=
  @tile test 3400 4 (by kernel_check_true)

private theorem tile3404 : Holds test 3404 3408 :=
  @tile test 3404 4 (by kernel_check_true)

private theorem tile3408 : Holds test 3408 3412 :=
  @tile test 3408 4 (by kernel_check_true)

private theorem tile3412 : Holds test 3412 3416 :=
  @tile test 3412 4 (by kernel_check_true)

private theorem tile3416 : Holds test 3416 3420 :=
  @tile test 3416 4 (by kernel_check_true)

private theorem tile3420 : Holds test 3420 3424 :=
  @tile test 3420 4 (by kernel_check_true)

private theorem tile3424 : Holds test 3424 3428 :=
  @tile test 3424 4 (by kernel_check_true)

private theorem tile3428 : Holds test 3428 3432 :=
  @tile test 3428 4 (by kernel_check_true)

private theorem tile3432 : Holds test 3432 3436 :=
  @tile test 3432 4 (by kernel_check_true)

private theorem tile3436 : Holds test 3436 3440 :=
  @tile test 3436 4 (by kernel_check_true)

private theorem tile3440 : Holds test 3440 3444 :=
  @tile test 3440 4 (by kernel_check_true)

private theorem tile3444 : Holds test 3444 3448 :=
  @tile test 3444 4 (by kernel_check_true)

private theorem tile3448 : Holds test 3448 3452 :=
  @tile test 3448 4 (by kernel_check_true)

private theorem tile3452 : Holds test 3452 3456 :=
  @tile test 3452 4 (by kernel_check_true)

private theorem tile3456 : Holds test 3456 3460 :=
  @tile test 3456 4 (by kernel_check_true)

private theorem tile3460 : Holds test 3460 3464 :=
  @tile test 3460 4 (by kernel_check_true)

private theorem tile3464 : Holds test 3464 3468 :=
  @tile test 3464 4 (by kernel_check_true)

private theorem tile3468 : Holds test 3468 3472 :=
  @tile test 3468 4 (by kernel_check_true)

private theorem tile3472 : Holds test 3472 3476 :=
  @tile test 3472 4 (by kernel_check_true)

private theorem tile3476 : Holds test 3476 3480 :=
  @tile test 3476 4 (by kernel_check_true)

private theorem tile3480 : Holds test 3480 3484 :=
  @tile test 3480 4 (by kernel_check_true)

private theorem tile3484 : Holds test 3484 3488 :=
  @tile test 3484 4 (by kernel_check_true)

private theorem tile3488 : Holds test 3488 3492 :=
  @tile test 3488 4 (by kernel_check_true)

private theorem tile3492 : Holds test 3492 3496 :=
  @tile test 3492 4 (by kernel_check_true)

private theorem tile3496 : Holds test 3496 3500 :=
  @tile test 3496 4 (by kernel_check_true)

private theorem tile3500 : Holds test 3500 3504 :=
  @tile test 3500 4 (by kernel_check_true)

private theorem tile3504 : Holds test 3504 3508 :=
  @tile test 3504 4 (by kernel_check_true)

private theorem tile3508 : Holds test 3508 3512 :=
  @tile test 3508 4 (by kernel_check_true)

private theorem tile3512 : Holds test 3512 3516 :=
  @tile test 3512 4 (by kernel_check_true)

private theorem tile3516 : Holds test 3516 3520 :=
  @tile test 3516 4 (by kernel_check_true)

private theorem tile3520 : Holds test 3520 3524 :=
  @tile test 3520 4 (by kernel_check_true)

private theorem tile3524 : Holds test 3524 3528 :=
  @tile test 3524 4 (by kernel_check_true)

private theorem tile3528 : Holds test 3528 3532 :=
  @tile test 3528 4 (by kernel_check_true)

private theorem tile3532 : Holds test 3532 3536 :=
  @tile test 3532 4 (by kernel_check_true)

private theorem tile3536 : Holds test 3536 3540 :=
  @tile test 3536 4 (by kernel_check_true)

private theorem tile3540 : Holds test 3540 3544 :=
  @tile test 3540 4 (by kernel_check_true)

private theorem tile3544 : Holds test 3544 3548 :=
  @tile test 3544 4 (by kernel_check_true)

private theorem tile3548 : Holds test 3548 3552 :=
  @tile test 3548 4 (by kernel_check_true)

private theorem tile3552 : Holds test 3552 3556 :=
  @tile test 3552 4 (by kernel_check_true)

private theorem tile3556 : Holds test 3556 3560 :=
  @tile test 3556 4 (by kernel_check_true)

private theorem tile3560 : Holds test 3560 3564 :=
  @tile test 3560 4 (by kernel_check_true)

private theorem tile3564 : Holds test 3564 3568 :=
  @tile test 3564 4 (by kernel_check_true)

private theorem tile3568 : Holds test 3568 3572 :=
  @tile test 3568 4 (by kernel_check_true)

private theorem tile3572 : Holds test 3572 3576 :=
  @tile test 3572 4 (by kernel_check_true)

private theorem tile3576 : Holds test 3576 3580 :=
  @tile test 3576 4 (by kernel_check_true)

private theorem tile3580 : Holds test 3580 3584 :=
  @tile test 3580 4 (by kernel_check_true)

theorem rows3328 : Holds test 3328 3584 :=
  (join (join (join (join (join (join tile3328 tile3332) (join tile3336 tile3340)) (join (join tile3344 tile3348) (join tile3352 tile3356))) (join (join (join tile3360 tile3364) (join tile3368 tile3372)) (join (join tile3376 tile3380) (join tile3384 tile3388)))) (join (join (join (join tile3392 tile3396) (join tile3400 tile3404)) (join (join tile3408 tile3412) (join tile3416 tile3420))) (join (join (join tile3424 tile3428) (join tile3432 tile3436)) (join (join tile3440 tile3444) (join tile3448 tile3452))))) (join (join (join (join (join tile3456 tile3460) (join tile3464 tile3468)) (join (join tile3472 tile3476) (join tile3480 tile3484))) (join (join (join tile3488 tile3492) (join tile3496 tile3500)) (join (join tile3504 tile3508) (join tile3512 tile3516)))) (join (join (join (join tile3520 tile3524) (join tile3528 tile3532)) (join (join tile3536 tile3540) (join tile3544 tile3548))) (join (join (join tile3552 tile3556) (join tile3560 tile3564)) (join (join tile3568 tile3572) (join tile3576 tile3580))))))

end Levine.RankThreeLowModel
