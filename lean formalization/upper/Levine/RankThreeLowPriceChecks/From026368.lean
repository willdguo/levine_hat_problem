import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile26368 : Holds test 26368 26372 :=
  @tile test 26368 4 (by kernel_check_true)

private theorem tile26372 : Holds test 26372 26376 :=
  @tile test 26372 4 (by kernel_check_true)

private theorem tile26376 : Holds test 26376 26380 :=
  @tile test 26376 4 (by kernel_check_true)

private theorem tile26380 : Holds test 26380 26384 :=
  @tile test 26380 4 (by kernel_check_true)

private theorem tile26384 : Holds test 26384 26388 :=
  @tile test 26384 4 (by kernel_check_true)

private theorem tile26388 : Holds test 26388 26392 :=
  @tile test 26388 4 (by kernel_check_true)

private theorem tile26392 : Holds test 26392 26396 :=
  @tile test 26392 4 (by kernel_check_true)

private theorem tile26396 : Holds test 26396 26400 :=
  @tile test 26396 4 (by kernel_check_true)

private theorem tile26400 : Holds test 26400 26404 :=
  @tile test 26400 4 (by kernel_check_true)

private theorem tile26404 : Holds test 26404 26408 :=
  @tile test 26404 4 (by kernel_check_true)

private theorem tile26408 : Holds test 26408 26412 :=
  @tile test 26408 4 (by kernel_check_true)

private theorem tile26412 : Holds test 26412 26416 :=
  @tile test 26412 4 (by kernel_check_true)

private theorem tile26416 : Holds test 26416 26420 :=
  @tile test 26416 4 (by kernel_check_true)

private theorem tile26420 : Holds test 26420 26424 :=
  @tile test 26420 4 (by kernel_check_true)

private theorem tile26424 : Holds test 26424 26428 :=
  @tile test 26424 4 (by kernel_check_true)

private theorem tile26428 : Holds test 26428 26432 :=
  @tile test 26428 4 (by kernel_check_true)

private theorem tile26432 : Holds test 26432 26436 :=
  @tile test 26432 4 (by kernel_check_true)

private theorem tile26436 : Holds test 26436 26440 :=
  @tile test 26436 4 (by kernel_check_true)

private theorem tile26440 : Holds test 26440 26444 :=
  @tile test 26440 4 (by kernel_check_true)

private theorem tile26444 : Holds test 26444 26448 :=
  @tile test 26444 4 (by kernel_check_true)

private theorem tile26448 : Holds test 26448 26452 :=
  @tile test 26448 4 (by kernel_check_true)

private theorem tile26452 : Holds test 26452 26456 :=
  @tile test 26452 4 (by kernel_check_true)

private theorem tile26456 : Holds test 26456 26460 :=
  @tile test 26456 4 (by kernel_check_true)

private theorem tile26460 : Holds test 26460 26464 :=
  @tile test 26460 4 (by kernel_check_true)

private theorem tile26464 : Holds test 26464 26468 :=
  @tile test 26464 4 (by kernel_check_true)

private theorem tile26468 : Holds test 26468 26472 :=
  @tile test 26468 4 (by kernel_check_true)

private theorem tile26472 : Holds test 26472 26476 :=
  @tile test 26472 4 (by kernel_check_true)

private theorem tile26476 : Holds test 26476 26480 :=
  @tile test 26476 4 (by kernel_check_true)

private theorem tile26480 : Holds test 26480 26484 :=
  @tile test 26480 4 (by kernel_check_true)

private theorem tile26484 : Holds test 26484 26488 :=
  @tile test 26484 4 (by kernel_check_true)

private theorem tile26488 : Holds test 26488 26492 :=
  @tile test 26488 4 (by kernel_check_true)

private theorem tile26492 : Holds test 26492 26496 :=
  @tile test 26492 4 (by kernel_check_true)

private theorem tile26496 : Holds test 26496 26500 :=
  @tile test 26496 4 (by kernel_check_true)

private theorem tile26500 : Holds test 26500 26504 :=
  @tile test 26500 4 (by kernel_check_true)

private theorem tile26504 : Holds test 26504 26508 :=
  @tile test 26504 4 (by kernel_check_true)

private theorem tile26508 : Holds test 26508 26512 :=
  @tile test 26508 4 (by kernel_check_true)

private theorem tile26512 : Holds test 26512 26516 :=
  @tile test 26512 4 (by kernel_check_true)

private theorem tile26516 : Holds test 26516 26520 :=
  @tile test 26516 4 (by kernel_check_true)

private theorem tile26520 : Holds test 26520 26524 :=
  @tile test 26520 4 (by kernel_check_true)

private theorem tile26524 : Holds test 26524 26528 :=
  @tile test 26524 4 (by kernel_check_true)

private theorem tile26528 : Holds test 26528 26532 :=
  @tile test 26528 4 (by kernel_check_true)

private theorem tile26532 : Holds test 26532 26536 :=
  @tile test 26532 4 (by kernel_check_true)

private theorem tile26536 : Holds test 26536 26540 :=
  @tile test 26536 4 (by kernel_check_true)

private theorem tile26540 : Holds test 26540 26544 :=
  @tile test 26540 4 (by kernel_check_true)

private theorem tile26544 : Holds test 26544 26548 :=
  @tile test 26544 4 (by kernel_check_true)

private theorem tile26548 : Holds test 26548 26552 :=
  @tile test 26548 4 (by kernel_check_true)

private theorem tile26552 : Holds test 26552 26556 :=
  @tile test 26552 4 (by kernel_check_true)

private theorem tile26556 : Holds test 26556 26560 :=
  @tile test 26556 4 (by kernel_check_true)

private theorem tile26560 : Holds test 26560 26564 :=
  @tile test 26560 4 (by kernel_check_true)

private theorem tile26564 : Holds test 26564 26568 :=
  @tile test 26564 4 (by kernel_check_true)

private theorem tile26568 : Holds test 26568 26572 :=
  @tile test 26568 4 (by kernel_check_true)

private theorem tile26572 : Holds test 26572 26576 :=
  @tile test 26572 4 (by kernel_check_true)

private theorem tile26576 : Holds test 26576 26580 :=
  @tile test 26576 4 (by kernel_check_true)

private theorem tile26580 : Holds test 26580 26584 :=
  @tile test 26580 4 (by kernel_check_true)

private theorem tile26584 : Holds test 26584 26588 :=
  @tile test 26584 4 (by kernel_check_true)

private theorem tile26588 : Holds test 26588 26592 :=
  @tile test 26588 4 (by kernel_check_true)

private theorem tile26592 : Holds test 26592 26596 :=
  @tile test 26592 4 (by kernel_check_true)

private theorem tile26596 : Holds test 26596 26600 :=
  @tile test 26596 4 (by kernel_check_true)

private theorem tile26600 : Holds test 26600 26604 :=
  @tile test 26600 4 (by kernel_check_true)

private theorem tile26604 : Holds test 26604 26608 :=
  @tile test 26604 4 (by kernel_check_true)

private theorem tile26608 : Holds test 26608 26612 :=
  @tile test 26608 4 (by kernel_check_true)

private theorem tile26612 : Holds test 26612 26616 :=
  @tile test 26612 4 (by kernel_check_true)

private theorem tile26616 : Holds test 26616 26620 :=
  @tile test 26616 4 (by kernel_check_true)

private theorem tile26620 : Holds test 26620 26624 :=
  @tile test 26620 4 (by kernel_check_true)

theorem rows26368 : Holds test 26368 26624 :=
  (join (join (join (join (join (join tile26368 tile26372) (join tile26376 tile26380)) (join (join tile26384 tile26388) (join tile26392 tile26396))) (join (join (join tile26400 tile26404) (join tile26408 tile26412)) (join (join tile26416 tile26420) (join tile26424 tile26428)))) (join (join (join (join tile26432 tile26436) (join tile26440 tile26444)) (join (join tile26448 tile26452) (join tile26456 tile26460))) (join (join (join tile26464 tile26468) (join tile26472 tile26476)) (join (join tile26480 tile26484) (join tile26488 tile26492))))) (join (join (join (join (join tile26496 tile26500) (join tile26504 tile26508)) (join (join tile26512 tile26516) (join tile26520 tile26524))) (join (join (join tile26528 tile26532) (join tile26536 tile26540)) (join (join tile26544 tile26548) (join tile26552 tile26556)))) (join (join (join (join tile26560 tile26564) (join tile26568 tile26572)) (join (join tile26576 tile26580) (join tile26584 tile26588))) (join (join (join tile26592 tile26596) (join tile26600 tile26604)) (join (join tile26608 tile26612) (join tile26616 tile26620))))))

end Levine.RankThreeLowModel
