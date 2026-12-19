import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile25344 : Holds test 25344 25348 :=
  @tile test 25344 4 (by kernel_check_true)

private theorem tile25348 : Holds test 25348 25352 :=
  @tile test 25348 4 (by kernel_check_true)

private theorem tile25352 : Holds test 25352 25356 :=
  @tile test 25352 4 (by kernel_check_true)

private theorem tile25356 : Holds test 25356 25360 :=
  @tile test 25356 4 (by kernel_check_true)

private theorem tile25360 : Holds test 25360 25364 :=
  @tile test 25360 4 (by kernel_check_true)

private theorem tile25364 : Holds test 25364 25368 :=
  @tile test 25364 4 (by kernel_check_true)

private theorem tile25368 : Holds test 25368 25372 :=
  @tile test 25368 4 (by kernel_check_true)

private theorem tile25372 : Holds test 25372 25376 :=
  @tile test 25372 4 (by kernel_check_true)

private theorem tile25376 : Holds test 25376 25380 :=
  @tile test 25376 4 (by kernel_check_true)

private theorem tile25380 : Holds test 25380 25384 :=
  @tile test 25380 4 (by kernel_check_true)

private theorem tile25384 : Holds test 25384 25388 :=
  @tile test 25384 4 (by kernel_check_true)

private theorem tile25388 : Holds test 25388 25392 :=
  @tile test 25388 4 (by kernel_check_true)

private theorem tile25392 : Holds test 25392 25396 :=
  @tile test 25392 4 (by kernel_check_true)

private theorem tile25396 : Holds test 25396 25400 :=
  @tile test 25396 4 (by kernel_check_true)

private theorem tile25400 : Holds test 25400 25404 :=
  @tile test 25400 4 (by kernel_check_true)

private theorem tile25404 : Holds test 25404 25408 :=
  @tile test 25404 4 (by kernel_check_true)

private theorem tile25408 : Holds test 25408 25412 :=
  @tile test 25408 4 (by kernel_check_true)

private theorem tile25412 : Holds test 25412 25416 :=
  @tile test 25412 4 (by kernel_check_true)

private theorem tile25416 : Holds test 25416 25420 :=
  @tile test 25416 4 (by kernel_check_true)

private theorem tile25420 : Holds test 25420 25424 :=
  @tile test 25420 4 (by kernel_check_true)

private theorem tile25424 : Holds test 25424 25428 :=
  @tile test 25424 4 (by kernel_check_true)

private theorem tile25428 : Holds test 25428 25432 :=
  @tile test 25428 4 (by kernel_check_true)

private theorem tile25432 : Holds test 25432 25436 :=
  @tile test 25432 4 (by kernel_check_true)

private theorem tile25436 : Holds test 25436 25440 :=
  @tile test 25436 4 (by kernel_check_true)

private theorem tile25440 : Holds test 25440 25444 :=
  @tile test 25440 4 (by kernel_check_true)

private theorem tile25444 : Holds test 25444 25448 :=
  @tile test 25444 4 (by kernel_check_true)

private theorem tile25448 : Holds test 25448 25452 :=
  @tile test 25448 4 (by kernel_check_true)

private theorem tile25452 : Holds test 25452 25456 :=
  @tile test 25452 4 (by kernel_check_true)

private theorem tile25456 : Holds test 25456 25460 :=
  @tile test 25456 4 (by kernel_check_true)

private theorem tile25460 : Holds test 25460 25464 :=
  @tile test 25460 4 (by kernel_check_true)

private theorem tile25464 : Holds test 25464 25468 :=
  @tile test 25464 4 (by kernel_check_true)

private theorem tile25468 : Holds test 25468 25472 :=
  @tile test 25468 4 (by kernel_check_true)

private theorem tile25472 : Holds test 25472 25476 :=
  @tile test 25472 4 (by kernel_check_true)

private theorem tile25476 : Holds test 25476 25480 :=
  @tile test 25476 4 (by kernel_check_true)

private theorem tile25480 : Holds test 25480 25484 :=
  @tile test 25480 4 (by kernel_check_true)

private theorem tile25484 : Holds test 25484 25488 :=
  @tile test 25484 4 (by kernel_check_true)

private theorem tile25488 : Holds test 25488 25492 :=
  @tile test 25488 4 (by kernel_check_true)

private theorem tile25492 : Holds test 25492 25496 :=
  @tile test 25492 4 (by kernel_check_true)

private theorem tile25496 : Holds test 25496 25500 :=
  @tile test 25496 4 (by kernel_check_true)

private theorem tile25500 : Holds test 25500 25504 :=
  @tile test 25500 4 (by kernel_check_true)

private theorem tile25504 : Holds test 25504 25508 :=
  @tile test 25504 4 (by kernel_check_true)

private theorem tile25508 : Holds test 25508 25512 :=
  @tile test 25508 4 (by kernel_check_true)

private theorem tile25512 : Holds test 25512 25516 :=
  @tile test 25512 4 (by kernel_check_true)

private theorem tile25516 : Holds test 25516 25520 :=
  @tile test 25516 4 (by kernel_check_true)

private theorem tile25520 : Holds test 25520 25524 :=
  @tile test 25520 4 (by kernel_check_true)

private theorem tile25524 : Holds test 25524 25528 :=
  @tile test 25524 4 (by kernel_check_true)

private theorem tile25528 : Holds test 25528 25532 :=
  @tile test 25528 4 (by kernel_check_true)

private theorem tile25532 : Holds test 25532 25536 :=
  @tile test 25532 4 (by kernel_check_true)

private theorem tile25536 : Holds test 25536 25540 :=
  @tile test 25536 4 (by kernel_check_true)

private theorem tile25540 : Holds test 25540 25544 :=
  @tile test 25540 4 (by kernel_check_true)

private theorem tile25544 : Holds test 25544 25548 :=
  @tile test 25544 4 (by kernel_check_true)

private theorem tile25548 : Holds test 25548 25552 :=
  @tile test 25548 4 (by kernel_check_true)

private theorem tile25552 : Holds test 25552 25556 :=
  @tile test 25552 4 (by kernel_check_true)

private theorem tile25556 : Holds test 25556 25560 :=
  @tile test 25556 4 (by kernel_check_true)

private theorem tile25560 : Holds test 25560 25564 :=
  @tile test 25560 4 (by kernel_check_true)

private theorem tile25564 : Holds test 25564 25568 :=
  @tile test 25564 4 (by kernel_check_true)

private theorem tile25568 : Holds test 25568 25572 :=
  @tile test 25568 4 (by kernel_check_true)

private theorem tile25572 : Holds test 25572 25576 :=
  @tile test 25572 4 (by kernel_check_true)

private theorem tile25576 : Holds test 25576 25580 :=
  @tile test 25576 4 (by kernel_check_true)

private theorem tile25580 : Holds test 25580 25584 :=
  @tile test 25580 4 (by kernel_check_true)

private theorem tile25584 : Holds test 25584 25588 :=
  @tile test 25584 4 (by kernel_check_true)

private theorem tile25588 : Holds test 25588 25592 :=
  @tile test 25588 4 (by kernel_check_true)

private theorem tile25592 : Holds test 25592 25596 :=
  @tile test 25592 4 (by kernel_check_true)

private theorem tile25596 : Holds test 25596 25600 :=
  @tile test 25596 4 (by kernel_check_true)

theorem rows25344 : Holds test 25344 25600 :=
  (join (join (join (join (join (join tile25344 tile25348) (join tile25352 tile25356)) (join (join tile25360 tile25364) (join tile25368 tile25372))) (join (join (join tile25376 tile25380) (join tile25384 tile25388)) (join (join tile25392 tile25396) (join tile25400 tile25404)))) (join (join (join (join tile25408 tile25412) (join tile25416 tile25420)) (join (join tile25424 tile25428) (join tile25432 tile25436))) (join (join (join tile25440 tile25444) (join tile25448 tile25452)) (join (join tile25456 tile25460) (join tile25464 tile25468))))) (join (join (join (join (join tile25472 tile25476) (join tile25480 tile25484)) (join (join tile25488 tile25492) (join tile25496 tile25500))) (join (join (join tile25504 tile25508) (join tile25512 tile25516)) (join (join tile25520 tile25524) (join tile25528 tile25532)))) (join (join (join (join tile25536 tile25540) (join tile25544 tile25548)) (join (join tile25552 tile25556) (join tile25560 tile25564))) (join (join (join tile25568 tile25572) (join tile25576 tile25580)) (join (join tile25584 tile25588) (join tile25592 tile25596))))))

end Levine.RankThreeLowModel
