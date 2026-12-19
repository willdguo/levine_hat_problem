import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile35328 : Holds test 35328 35332 :=
  @tile test 35328 4 (by kernel_check_true)

private theorem tile35332 : Holds test 35332 35336 :=
  @tile test 35332 4 (by kernel_check_true)

private theorem tile35336 : Holds test 35336 35340 :=
  @tile test 35336 4 (by kernel_check_true)

private theorem tile35340 : Holds test 35340 35344 :=
  @tile test 35340 4 (by kernel_check_true)

private theorem tile35344 : Holds test 35344 35348 :=
  @tile test 35344 4 (by kernel_check_true)

private theorem tile35348 : Holds test 35348 35352 :=
  @tile test 35348 4 (by kernel_check_true)

private theorem tile35352 : Holds test 35352 35356 :=
  @tile test 35352 4 (by kernel_check_true)

private theorem tile35356 : Holds test 35356 35360 :=
  @tile test 35356 4 (by kernel_check_true)

private theorem tile35360 : Holds test 35360 35364 :=
  @tile test 35360 4 (by kernel_check_true)

private theorem tile35364 : Holds test 35364 35368 :=
  @tile test 35364 4 (by kernel_check_true)

private theorem tile35368 : Holds test 35368 35372 :=
  @tile test 35368 4 (by kernel_check_true)

private theorem tile35372 : Holds test 35372 35376 :=
  @tile test 35372 4 (by kernel_check_true)

private theorem tile35376 : Holds test 35376 35380 :=
  @tile test 35376 4 (by kernel_check_true)

private theorem tile35380 : Holds test 35380 35384 :=
  @tile test 35380 4 (by kernel_check_true)

private theorem tile35384 : Holds test 35384 35388 :=
  @tile test 35384 4 (by kernel_check_true)

private theorem tile35388 : Holds test 35388 35392 :=
  @tile test 35388 4 (by kernel_check_true)

private theorem tile35392 : Holds test 35392 35396 :=
  @tile test 35392 4 (by kernel_check_true)

private theorem tile35396 : Holds test 35396 35400 :=
  @tile test 35396 4 (by kernel_check_true)

private theorem tile35400 : Holds test 35400 35404 :=
  @tile test 35400 4 (by kernel_check_true)

private theorem tile35404 : Holds test 35404 35408 :=
  @tile test 35404 4 (by kernel_check_true)

private theorem tile35408 : Holds test 35408 35412 :=
  @tile test 35408 4 (by kernel_check_true)

private theorem tile35412 : Holds test 35412 35416 :=
  @tile test 35412 4 (by kernel_check_true)

private theorem tile35416 : Holds test 35416 35420 :=
  @tile test 35416 4 (by kernel_check_true)

private theorem tile35420 : Holds test 35420 35424 :=
  @tile test 35420 4 (by kernel_check_true)

private theorem tile35424 : Holds test 35424 35428 :=
  @tile test 35424 4 (by kernel_check_true)

private theorem tile35428 : Holds test 35428 35432 :=
  @tile test 35428 4 (by kernel_check_true)

private theorem tile35432 : Holds test 35432 35436 :=
  @tile test 35432 4 (by kernel_check_true)

private theorem tile35436 : Holds test 35436 35440 :=
  @tile test 35436 4 (by kernel_check_true)

private theorem tile35440 : Holds test 35440 35444 :=
  @tile test 35440 4 (by kernel_check_true)

private theorem tile35444 : Holds test 35444 35448 :=
  @tile test 35444 4 (by kernel_check_true)

private theorem tile35448 : Holds test 35448 35452 :=
  @tile test 35448 4 (by kernel_check_true)

private theorem tile35452 : Holds test 35452 35456 :=
  @tile test 35452 4 (by kernel_check_true)

private theorem tile35456 : Holds test 35456 35460 :=
  @tile test 35456 4 (by kernel_check_true)

private theorem tile35460 : Holds test 35460 35464 :=
  @tile test 35460 4 (by kernel_check_true)

private theorem tile35464 : Holds test 35464 35468 :=
  @tile test 35464 4 (by kernel_check_true)

private theorem tile35468 : Holds test 35468 35472 :=
  @tile test 35468 4 (by kernel_check_true)

private theorem tile35472 : Holds test 35472 35476 :=
  @tile test 35472 4 (by kernel_check_true)

private theorem tile35476 : Holds test 35476 35480 :=
  @tile test 35476 4 (by kernel_check_true)

private theorem tile35480 : Holds test 35480 35484 :=
  @tile test 35480 4 (by kernel_check_true)

private theorem tile35484 : Holds test 35484 35488 :=
  @tile test 35484 4 (by kernel_check_true)

private theorem tile35488 : Holds test 35488 35492 :=
  @tile test 35488 4 (by kernel_check_true)

private theorem tile35492 : Holds test 35492 35496 :=
  @tile test 35492 4 (by kernel_check_true)

private theorem tile35496 : Holds test 35496 35500 :=
  @tile test 35496 4 (by kernel_check_true)

private theorem tile35500 : Holds test 35500 35504 :=
  @tile test 35500 4 (by kernel_check_true)

private theorem tile35504 : Holds test 35504 35508 :=
  @tile test 35504 4 (by kernel_check_true)

private theorem tile35508 : Holds test 35508 35512 :=
  @tile test 35508 4 (by kernel_check_true)

private theorem tile35512 : Holds test 35512 35516 :=
  @tile test 35512 4 (by kernel_check_true)

private theorem tile35516 : Holds test 35516 35520 :=
  @tile test 35516 4 (by kernel_check_true)

private theorem tile35520 : Holds test 35520 35524 :=
  @tile test 35520 4 (by kernel_check_true)

private theorem tile35524 : Holds test 35524 35528 :=
  @tile test 35524 4 (by kernel_check_true)

private theorem tile35528 : Holds test 35528 35532 :=
  @tile test 35528 4 (by kernel_check_true)

private theorem tile35532 : Holds test 35532 35536 :=
  @tile test 35532 4 (by kernel_check_true)

private theorem tile35536 : Holds test 35536 35540 :=
  @tile test 35536 4 (by kernel_check_true)

private theorem tile35540 : Holds test 35540 35544 :=
  @tile test 35540 4 (by kernel_check_true)

private theorem tile35544 : Holds test 35544 35548 :=
  @tile test 35544 4 (by kernel_check_true)

private theorem tile35548 : Holds test 35548 35552 :=
  @tile test 35548 4 (by kernel_check_true)

private theorem tile35552 : Holds test 35552 35556 :=
  @tile test 35552 4 (by kernel_check_true)

private theorem tile35556 : Holds test 35556 35560 :=
  @tile test 35556 4 (by kernel_check_true)

private theorem tile35560 : Holds test 35560 35564 :=
  @tile test 35560 4 (by kernel_check_true)

private theorem tile35564 : Holds test 35564 35568 :=
  @tile test 35564 4 (by kernel_check_true)

private theorem tile35568 : Holds test 35568 35572 :=
  @tile test 35568 4 (by kernel_check_true)

private theorem tile35572 : Holds test 35572 35576 :=
  @tile test 35572 4 (by kernel_check_true)

private theorem tile35576 : Holds test 35576 35580 :=
  @tile test 35576 4 (by kernel_check_true)

private theorem tile35580 : Holds test 35580 35584 :=
  @tile test 35580 4 (by kernel_check_true)

theorem rows35328 : Holds test 35328 35584 :=
  (join (join (join (join (join (join tile35328 tile35332) (join tile35336 tile35340)) (join (join tile35344 tile35348) (join tile35352 tile35356))) (join (join (join tile35360 tile35364) (join tile35368 tile35372)) (join (join tile35376 tile35380) (join tile35384 tile35388)))) (join (join (join (join tile35392 tile35396) (join tile35400 tile35404)) (join (join tile35408 tile35412) (join tile35416 tile35420))) (join (join (join tile35424 tile35428) (join tile35432 tile35436)) (join (join tile35440 tile35444) (join tile35448 tile35452))))) (join (join (join (join (join tile35456 tile35460) (join tile35464 tile35468)) (join (join tile35472 tile35476) (join tile35480 tile35484))) (join (join (join tile35488 tile35492) (join tile35496 tile35500)) (join (join tile35504 tile35508) (join tile35512 tile35516)))) (join (join (join (join tile35520 tile35524) (join tile35528 tile35532)) (join (join tile35536 tile35540) (join tile35544 tile35548))) (join (join (join tile35552 tile35556) (join tile35560 tile35564)) (join (join tile35568 tile35572) (join tile35576 tile35580))))))

end Levine.RankThreeLowModel
