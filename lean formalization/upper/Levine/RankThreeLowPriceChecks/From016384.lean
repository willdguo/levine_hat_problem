import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile16384 : Holds test 16384 16388 :=
  @tile test 16384 4 (by kernel_check_true)

private theorem tile16388 : Holds test 16388 16392 :=
  @tile test 16388 4 (by kernel_check_true)

private theorem tile16392 : Holds test 16392 16396 :=
  @tile test 16392 4 (by kernel_check_true)

private theorem tile16396 : Holds test 16396 16400 :=
  @tile test 16396 4 (by kernel_check_true)

private theorem tile16400 : Holds test 16400 16404 :=
  @tile test 16400 4 (by kernel_check_true)

private theorem tile16404 : Holds test 16404 16408 :=
  @tile test 16404 4 (by kernel_check_true)

private theorem tile16408 : Holds test 16408 16412 :=
  @tile test 16408 4 (by kernel_check_true)

private theorem tile16412 : Holds test 16412 16416 :=
  @tile test 16412 4 (by kernel_check_true)

private theorem tile16416 : Holds test 16416 16420 :=
  @tile test 16416 4 (by kernel_check_true)

private theorem tile16420 : Holds test 16420 16424 :=
  @tile test 16420 4 (by kernel_check_true)

private theorem tile16424 : Holds test 16424 16428 :=
  @tile test 16424 4 (by kernel_check_true)

private theorem tile16428 : Holds test 16428 16432 :=
  @tile test 16428 4 (by kernel_check_true)

private theorem tile16432 : Holds test 16432 16436 :=
  @tile test 16432 4 (by kernel_check_true)

private theorem tile16436 : Holds test 16436 16440 :=
  @tile test 16436 4 (by kernel_check_true)

private theorem tile16440 : Holds test 16440 16444 :=
  @tile test 16440 4 (by kernel_check_true)

private theorem tile16444 : Holds test 16444 16448 :=
  @tile test 16444 4 (by kernel_check_true)

private theorem tile16448 : Holds test 16448 16452 :=
  @tile test 16448 4 (by kernel_check_true)

private theorem tile16452 : Holds test 16452 16456 :=
  @tile test 16452 4 (by kernel_check_true)

private theorem tile16456 : Holds test 16456 16460 :=
  @tile test 16456 4 (by kernel_check_true)

private theorem tile16460 : Holds test 16460 16464 :=
  @tile test 16460 4 (by kernel_check_true)

private theorem tile16464 : Holds test 16464 16468 :=
  @tile test 16464 4 (by kernel_check_true)

private theorem tile16468 : Holds test 16468 16472 :=
  @tile test 16468 4 (by kernel_check_true)

private theorem tile16472 : Holds test 16472 16476 :=
  @tile test 16472 4 (by kernel_check_true)

private theorem tile16476 : Holds test 16476 16480 :=
  @tile test 16476 4 (by kernel_check_true)

private theorem tile16480 : Holds test 16480 16484 :=
  @tile test 16480 4 (by kernel_check_true)

private theorem tile16484 : Holds test 16484 16488 :=
  @tile test 16484 4 (by kernel_check_true)

private theorem tile16488 : Holds test 16488 16492 :=
  @tile test 16488 4 (by kernel_check_true)

private theorem tile16492 : Holds test 16492 16496 :=
  @tile test 16492 4 (by kernel_check_true)

private theorem tile16496 : Holds test 16496 16500 :=
  @tile test 16496 4 (by kernel_check_true)

private theorem tile16500 : Holds test 16500 16504 :=
  @tile test 16500 4 (by kernel_check_true)

private theorem tile16504 : Holds test 16504 16508 :=
  @tile test 16504 4 (by kernel_check_true)

private theorem tile16508 : Holds test 16508 16512 :=
  @tile test 16508 4 (by kernel_check_true)

private theorem tile16512 : Holds test 16512 16516 :=
  @tile test 16512 4 (by kernel_check_true)

private theorem tile16516 : Holds test 16516 16520 :=
  @tile test 16516 4 (by kernel_check_true)

private theorem tile16520 : Holds test 16520 16524 :=
  @tile test 16520 4 (by kernel_check_true)

private theorem tile16524 : Holds test 16524 16528 :=
  @tile test 16524 4 (by kernel_check_true)

private theorem tile16528 : Holds test 16528 16532 :=
  @tile test 16528 4 (by kernel_check_true)

private theorem tile16532 : Holds test 16532 16536 :=
  @tile test 16532 4 (by kernel_check_true)

private theorem tile16536 : Holds test 16536 16540 :=
  @tile test 16536 4 (by kernel_check_true)

private theorem tile16540 : Holds test 16540 16544 :=
  @tile test 16540 4 (by kernel_check_true)

private theorem tile16544 : Holds test 16544 16548 :=
  @tile test 16544 4 (by kernel_check_true)

private theorem tile16548 : Holds test 16548 16552 :=
  @tile test 16548 4 (by kernel_check_true)

private theorem tile16552 : Holds test 16552 16556 :=
  @tile test 16552 4 (by kernel_check_true)

private theorem tile16556 : Holds test 16556 16560 :=
  @tile test 16556 4 (by kernel_check_true)

private theorem tile16560 : Holds test 16560 16564 :=
  @tile test 16560 4 (by kernel_check_true)

private theorem tile16564 : Holds test 16564 16568 :=
  @tile test 16564 4 (by kernel_check_true)

private theorem tile16568 : Holds test 16568 16572 :=
  @tile test 16568 4 (by kernel_check_true)

private theorem tile16572 : Holds test 16572 16576 :=
  @tile test 16572 4 (by kernel_check_true)

private theorem tile16576 : Holds test 16576 16580 :=
  @tile test 16576 4 (by kernel_check_true)

private theorem tile16580 : Holds test 16580 16584 :=
  @tile test 16580 4 (by kernel_check_true)

private theorem tile16584 : Holds test 16584 16588 :=
  @tile test 16584 4 (by kernel_check_true)

private theorem tile16588 : Holds test 16588 16592 :=
  @tile test 16588 4 (by kernel_check_true)

private theorem tile16592 : Holds test 16592 16596 :=
  @tile test 16592 4 (by kernel_check_true)

private theorem tile16596 : Holds test 16596 16600 :=
  @tile test 16596 4 (by kernel_check_true)

private theorem tile16600 : Holds test 16600 16604 :=
  @tile test 16600 4 (by kernel_check_true)

private theorem tile16604 : Holds test 16604 16608 :=
  @tile test 16604 4 (by kernel_check_true)

private theorem tile16608 : Holds test 16608 16612 :=
  @tile test 16608 4 (by kernel_check_true)

private theorem tile16612 : Holds test 16612 16616 :=
  @tile test 16612 4 (by kernel_check_true)

private theorem tile16616 : Holds test 16616 16620 :=
  @tile test 16616 4 (by kernel_check_true)

private theorem tile16620 : Holds test 16620 16624 :=
  @tile test 16620 4 (by kernel_check_true)

private theorem tile16624 : Holds test 16624 16628 :=
  @tile test 16624 4 (by kernel_check_true)

private theorem tile16628 : Holds test 16628 16632 :=
  @tile test 16628 4 (by kernel_check_true)

private theorem tile16632 : Holds test 16632 16636 :=
  @tile test 16632 4 (by kernel_check_true)

private theorem tile16636 : Holds test 16636 16640 :=
  @tile test 16636 4 (by kernel_check_true)

theorem rows16384 : Holds test 16384 16640 :=
  (join (join (join (join (join (join tile16384 tile16388) (join tile16392 tile16396)) (join (join tile16400 tile16404) (join tile16408 tile16412))) (join (join (join tile16416 tile16420) (join tile16424 tile16428)) (join (join tile16432 tile16436) (join tile16440 tile16444)))) (join (join (join (join tile16448 tile16452) (join tile16456 tile16460)) (join (join tile16464 tile16468) (join tile16472 tile16476))) (join (join (join tile16480 tile16484) (join tile16488 tile16492)) (join (join tile16496 tile16500) (join tile16504 tile16508))))) (join (join (join (join (join tile16512 tile16516) (join tile16520 tile16524)) (join (join tile16528 tile16532) (join tile16536 tile16540))) (join (join (join tile16544 tile16548) (join tile16552 tile16556)) (join (join tile16560 tile16564) (join tile16568 tile16572)))) (join (join (join (join tile16576 tile16580) (join tile16584 tile16588)) (join (join tile16592 tile16596) (join tile16600 tile16604))) (join (join (join tile16608 tile16612) (join tile16616 tile16620)) (join (join tile16624 tile16628) (join tile16632 tile16636))))))

end Levine.RankThreeLowModel
