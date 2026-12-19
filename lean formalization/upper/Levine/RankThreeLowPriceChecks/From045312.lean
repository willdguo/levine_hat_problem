import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile45312 : Holds test 45312 45316 :=
  @tile test 45312 4 (by kernel_check_true)

private theorem tile45316 : Holds test 45316 45320 :=
  @tile test 45316 4 (by kernel_check_true)

private theorem tile45320 : Holds test 45320 45324 :=
  @tile test 45320 4 (by kernel_check_true)

private theorem tile45324 : Holds test 45324 45328 :=
  @tile test 45324 4 (by kernel_check_true)

private theorem tile45328 : Holds test 45328 45332 :=
  @tile test 45328 4 (by kernel_check_true)

private theorem tile45332 : Holds test 45332 45336 :=
  @tile test 45332 4 (by kernel_check_true)

private theorem tile45336 : Holds test 45336 45340 :=
  @tile test 45336 4 (by kernel_check_true)

private theorem tile45340 : Holds test 45340 45344 :=
  @tile test 45340 4 (by kernel_check_true)

private theorem tile45344 : Holds test 45344 45348 :=
  @tile test 45344 4 (by kernel_check_true)

private theorem tile45348 : Holds test 45348 45352 :=
  @tile test 45348 4 (by kernel_check_true)

private theorem tile45352 : Holds test 45352 45356 :=
  @tile test 45352 4 (by kernel_check_true)

private theorem tile45356 : Holds test 45356 45360 :=
  @tile test 45356 4 (by kernel_check_true)

private theorem tile45360 : Holds test 45360 45364 :=
  @tile test 45360 4 (by kernel_check_true)

private theorem tile45364 : Holds test 45364 45368 :=
  @tile test 45364 4 (by kernel_check_true)

private theorem tile45368 : Holds test 45368 45372 :=
  @tile test 45368 4 (by kernel_check_true)

private theorem tile45372 : Holds test 45372 45376 :=
  @tile test 45372 4 (by kernel_check_true)

private theorem tile45376 : Holds test 45376 45380 :=
  @tile test 45376 4 (by kernel_check_true)

private theorem tile45380 : Holds test 45380 45384 :=
  @tile test 45380 4 (by kernel_check_true)

private theorem tile45384 : Holds test 45384 45388 :=
  @tile test 45384 4 (by kernel_check_true)

private theorem tile45388 : Holds test 45388 45392 :=
  @tile test 45388 4 (by kernel_check_true)

private theorem tile45392 : Holds test 45392 45396 :=
  @tile test 45392 4 (by kernel_check_true)

private theorem tile45396 : Holds test 45396 45400 :=
  @tile test 45396 4 (by kernel_check_true)

private theorem tile45400 : Holds test 45400 45404 :=
  @tile test 45400 4 (by kernel_check_true)

private theorem tile45404 : Holds test 45404 45408 :=
  @tile test 45404 4 (by kernel_check_true)

private theorem tile45408 : Holds test 45408 45412 :=
  @tile test 45408 4 (by kernel_check_true)

private theorem tile45412 : Holds test 45412 45416 :=
  @tile test 45412 4 (by kernel_check_true)

private theorem tile45416 : Holds test 45416 45420 :=
  @tile test 45416 4 (by kernel_check_true)

private theorem tile45420 : Holds test 45420 45424 :=
  @tile test 45420 4 (by kernel_check_true)

private theorem tile45424 : Holds test 45424 45428 :=
  @tile test 45424 4 (by kernel_check_true)

private theorem tile45428 : Holds test 45428 45432 :=
  @tile test 45428 4 (by kernel_check_true)

private theorem tile45432 : Holds test 45432 45436 :=
  @tile test 45432 4 (by kernel_check_true)

private theorem tile45436 : Holds test 45436 45440 :=
  @tile test 45436 4 (by kernel_check_true)

private theorem tile45440 : Holds test 45440 45444 :=
  @tile test 45440 4 (by kernel_check_true)

private theorem tile45444 : Holds test 45444 45448 :=
  @tile test 45444 4 (by kernel_check_true)

private theorem tile45448 : Holds test 45448 45452 :=
  @tile test 45448 4 (by kernel_check_true)

private theorem tile45452 : Holds test 45452 45456 :=
  @tile test 45452 4 (by kernel_check_true)

private theorem tile45456 : Holds test 45456 45460 :=
  @tile test 45456 4 (by kernel_check_true)

private theorem tile45460 : Holds test 45460 45464 :=
  @tile test 45460 4 (by kernel_check_true)

private theorem tile45464 : Holds test 45464 45468 :=
  @tile test 45464 4 (by kernel_check_true)

private theorem tile45468 : Holds test 45468 45472 :=
  @tile test 45468 4 (by kernel_check_true)

private theorem tile45472 : Holds test 45472 45476 :=
  @tile test 45472 4 (by kernel_check_true)

private theorem tile45476 : Holds test 45476 45480 :=
  @tile test 45476 4 (by kernel_check_true)

private theorem tile45480 : Holds test 45480 45484 :=
  @tile test 45480 4 (by kernel_check_true)

private theorem tile45484 : Holds test 45484 45488 :=
  @tile test 45484 4 (by kernel_check_true)

private theorem tile45488 : Holds test 45488 45492 :=
  @tile test 45488 4 (by kernel_check_true)

private theorem tile45492 : Holds test 45492 45496 :=
  @tile test 45492 4 (by kernel_check_true)

private theorem tile45496 : Holds test 45496 45500 :=
  @tile test 45496 4 (by kernel_check_true)

private theorem tile45500 : Holds test 45500 45504 :=
  @tile test 45500 4 (by kernel_check_true)

private theorem tile45504 : Holds test 45504 45508 :=
  @tile test 45504 4 (by kernel_check_true)

private theorem tile45508 : Holds test 45508 45512 :=
  @tile test 45508 4 (by kernel_check_true)

private theorem tile45512 : Holds test 45512 45516 :=
  @tile test 45512 4 (by kernel_check_true)

private theorem tile45516 : Holds test 45516 45520 :=
  @tile test 45516 4 (by kernel_check_true)

private theorem tile45520 : Holds test 45520 45524 :=
  @tile test 45520 4 (by kernel_check_true)

private theorem tile45524 : Holds test 45524 45528 :=
  @tile test 45524 4 (by kernel_check_true)

private theorem tile45528 : Holds test 45528 45532 :=
  @tile test 45528 4 (by kernel_check_true)

private theorem tile45532 : Holds test 45532 45536 :=
  @tile test 45532 4 (by kernel_check_true)

private theorem tile45536 : Holds test 45536 45540 :=
  @tile test 45536 4 (by kernel_check_true)

private theorem tile45540 : Holds test 45540 45544 :=
  @tile test 45540 4 (by kernel_check_true)

private theorem tile45544 : Holds test 45544 45548 :=
  @tile test 45544 4 (by kernel_check_true)

private theorem tile45548 : Holds test 45548 45552 :=
  @tile test 45548 4 (by kernel_check_true)

private theorem tile45552 : Holds test 45552 45556 :=
  @tile test 45552 4 (by kernel_check_true)

private theorem tile45556 : Holds test 45556 45560 :=
  @tile test 45556 4 (by kernel_check_true)

private theorem tile45560 : Holds test 45560 45564 :=
  @tile test 45560 4 (by kernel_check_true)

private theorem tile45564 : Holds test 45564 45568 :=
  @tile test 45564 4 (by kernel_check_true)

theorem rows45312 : Holds test 45312 45568 :=
  (join (join (join (join (join (join tile45312 tile45316) (join tile45320 tile45324)) (join (join tile45328 tile45332) (join tile45336 tile45340))) (join (join (join tile45344 tile45348) (join tile45352 tile45356)) (join (join tile45360 tile45364) (join tile45368 tile45372)))) (join (join (join (join tile45376 tile45380) (join tile45384 tile45388)) (join (join tile45392 tile45396) (join tile45400 tile45404))) (join (join (join tile45408 tile45412) (join tile45416 tile45420)) (join (join tile45424 tile45428) (join tile45432 tile45436))))) (join (join (join (join (join tile45440 tile45444) (join tile45448 tile45452)) (join (join tile45456 tile45460) (join tile45464 tile45468))) (join (join (join tile45472 tile45476) (join tile45480 tile45484)) (join (join tile45488 tile45492) (join tile45496 tile45500)))) (join (join (join (join tile45504 tile45508) (join tile45512 tile45516)) (join (join tile45520 tile45524) (join tile45528 tile45532))) (join (join (join tile45536 tile45540) (join tile45544 tile45548)) (join (join tile45552 tile45556) (join tile45560 tile45564))))))

end Levine.RankThreeLowModel
