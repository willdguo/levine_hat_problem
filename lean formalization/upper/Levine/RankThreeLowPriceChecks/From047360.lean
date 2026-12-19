import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile47360 : Holds test 47360 47364 :=
  @tile test 47360 4 (by kernel_check_true)

private theorem tile47364 : Holds test 47364 47368 :=
  @tile test 47364 4 (by kernel_check_true)

private theorem tile47368 : Holds test 47368 47372 :=
  @tile test 47368 4 (by kernel_check_true)

private theorem tile47372 : Holds test 47372 47376 :=
  @tile test 47372 4 (by kernel_check_true)

private theorem tile47376 : Holds test 47376 47380 :=
  @tile test 47376 4 (by kernel_check_true)

private theorem tile47380 : Holds test 47380 47384 :=
  @tile test 47380 4 (by kernel_check_true)

private theorem tile47384 : Holds test 47384 47388 :=
  @tile test 47384 4 (by kernel_check_true)

private theorem tile47388 : Holds test 47388 47392 :=
  @tile test 47388 4 (by kernel_check_true)

private theorem tile47392 : Holds test 47392 47396 :=
  @tile test 47392 4 (by kernel_check_true)

private theorem tile47396 : Holds test 47396 47400 :=
  @tile test 47396 4 (by kernel_check_true)

private theorem tile47400 : Holds test 47400 47404 :=
  @tile test 47400 4 (by kernel_check_true)

private theorem tile47404 : Holds test 47404 47408 :=
  @tile test 47404 4 (by kernel_check_true)

private theorem tile47408 : Holds test 47408 47412 :=
  @tile test 47408 4 (by kernel_check_true)

private theorem tile47412 : Holds test 47412 47416 :=
  @tile test 47412 4 (by kernel_check_true)

private theorem tile47416 : Holds test 47416 47420 :=
  @tile test 47416 4 (by kernel_check_true)

private theorem tile47420 : Holds test 47420 47424 :=
  @tile test 47420 4 (by kernel_check_true)

private theorem tile47424 : Holds test 47424 47428 :=
  @tile test 47424 4 (by kernel_check_true)

private theorem tile47428 : Holds test 47428 47432 :=
  @tile test 47428 4 (by kernel_check_true)

private theorem tile47432 : Holds test 47432 47436 :=
  @tile test 47432 4 (by kernel_check_true)

private theorem tile47436 : Holds test 47436 47440 :=
  @tile test 47436 4 (by kernel_check_true)

private theorem tile47440 : Holds test 47440 47444 :=
  @tile test 47440 4 (by kernel_check_true)

private theorem tile47444 : Holds test 47444 47448 :=
  @tile test 47444 4 (by kernel_check_true)

private theorem tile47448 : Holds test 47448 47452 :=
  @tile test 47448 4 (by kernel_check_true)

private theorem tile47452 : Holds test 47452 47456 :=
  @tile test 47452 4 (by kernel_check_true)

private theorem tile47456 : Holds test 47456 47460 :=
  @tile test 47456 4 (by kernel_check_true)

private theorem tile47460 : Holds test 47460 47464 :=
  @tile test 47460 4 (by kernel_check_true)

private theorem tile47464 : Holds test 47464 47468 :=
  @tile test 47464 4 (by kernel_check_true)

private theorem tile47468 : Holds test 47468 47472 :=
  @tile test 47468 4 (by kernel_check_true)

private theorem tile47472 : Holds test 47472 47476 :=
  @tile test 47472 4 (by kernel_check_true)

private theorem tile47476 : Holds test 47476 47480 :=
  @tile test 47476 4 (by kernel_check_true)

private theorem tile47480 : Holds test 47480 47484 :=
  @tile test 47480 4 (by kernel_check_true)

private theorem tile47484 : Holds test 47484 47488 :=
  @tile test 47484 4 (by kernel_check_true)

private theorem tile47488 : Holds test 47488 47492 :=
  @tile test 47488 4 (by kernel_check_true)

private theorem tile47492 : Holds test 47492 47496 :=
  @tile test 47492 4 (by kernel_check_true)

private theorem tile47496 : Holds test 47496 47500 :=
  @tile test 47496 4 (by kernel_check_true)

private theorem tile47500 : Holds test 47500 47504 :=
  @tile test 47500 4 (by kernel_check_true)

private theorem tile47504 : Holds test 47504 47508 :=
  @tile test 47504 4 (by kernel_check_true)

private theorem tile47508 : Holds test 47508 47512 :=
  @tile test 47508 4 (by kernel_check_true)

private theorem tile47512 : Holds test 47512 47516 :=
  @tile test 47512 4 (by kernel_check_true)

private theorem tile47516 : Holds test 47516 47520 :=
  @tile test 47516 4 (by kernel_check_true)

private theorem tile47520 : Holds test 47520 47524 :=
  @tile test 47520 4 (by kernel_check_true)

private theorem tile47524 : Holds test 47524 47528 :=
  @tile test 47524 4 (by kernel_check_true)

private theorem tile47528 : Holds test 47528 47532 :=
  @tile test 47528 4 (by kernel_check_true)

private theorem tile47532 : Holds test 47532 47536 :=
  @tile test 47532 4 (by kernel_check_true)

private theorem tile47536 : Holds test 47536 47540 :=
  @tile test 47536 4 (by kernel_check_true)

private theorem tile47540 : Holds test 47540 47544 :=
  @tile test 47540 4 (by kernel_check_true)

private theorem tile47544 : Holds test 47544 47548 :=
  @tile test 47544 4 (by kernel_check_true)

private theorem tile47548 : Holds test 47548 47552 :=
  @tile test 47548 4 (by kernel_check_true)

private theorem tile47552 : Holds test 47552 47556 :=
  @tile test 47552 4 (by kernel_check_true)

private theorem tile47556 : Holds test 47556 47560 :=
  @tile test 47556 4 (by kernel_check_true)

private theorem tile47560 : Holds test 47560 47564 :=
  @tile test 47560 4 (by kernel_check_true)

private theorem tile47564 : Holds test 47564 47568 :=
  @tile test 47564 4 (by kernel_check_true)

private theorem tile47568 : Holds test 47568 47572 :=
  @tile test 47568 4 (by kernel_check_true)

private theorem tile47572 : Holds test 47572 47576 :=
  @tile test 47572 4 (by kernel_check_true)

private theorem tile47576 : Holds test 47576 47580 :=
  @tile test 47576 4 (by kernel_check_true)

private theorem tile47580 : Holds test 47580 47584 :=
  @tile test 47580 4 (by kernel_check_true)

private theorem tile47584 : Holds test 47584 47588 :=
  @tile test 47584 4 (by kernel_check_true)

private theorem tile47588 : Holds test 47588 47592 :=
  @tile test 47588 4 (by kernel_check_true)

private theorem tile47592 : Holds test 47592 47596 :=
  @tile test 47592 4 (by kernel_check_true)

private theorem tile47596 : Holds test 47596 47600 :=
  @tile test 47596 4 (by kernel_check_true)

private theorem tile47600 : Holds test 47600 47604 :=
  @tile test 47600 4 (by kernel_check_true)

private theorem tile47604 : Holds test 47604 47608 :=
  @tile test 47604 4 (by kernel_check_true)

private theorem tile47608 : Holds test 47608 47612 :=
  @tile test 47608 4 (by kernel_check_true)

private theorem tile47612 : Holds test 47612 47616 :=
  @tile test 47612 4 (by kernel_check_true)

theorem rows47360 : Holds test 47360 47616 :=
  (join (join (join (join (join (join tile47360 tile47364) (join tile47368 tile47372)) (join (join tile47376 tile47380) (join tile47384 tile47388))) (join (join (join tile47392 tile47396) (join tile47400 tile47404)) (join (join tile47408 tile47412) (join tile47416 tile47420)))) (join (join (join (join tile47424 tile47428) (join tile47432 tile47436)) (join (join tile47440 tile47444) (join tile47448 tile47452))) (join (join (join tile47456 tile47460) (join tile47464 tile47468)) (join (join tile47472 tile47476) (join tile47480 tile47484))))) (join (join (join (join (join tile47488 tile47492) (join tile47496 tile47500)) (join (join tile47504 tile47508) (join tile47512 tile47516))) (join (join (join tile47520 tile47524) (join tile47528 tile47532)) (join (join tile47536 tile47540) (join tile47544 tile47548)))) (join (join (join (join tile47552 tile47556) (join tile47560 tile47564)) (join (join tile47568 tile47572) (join tile47576 tile47580))) (join (join (join tile47584 tile47588) (join tile47592 tile47596)) (join (join tile47600 tile47604) (join tile47608 tile47612))))))

end Levine.RankThreeLowModel
