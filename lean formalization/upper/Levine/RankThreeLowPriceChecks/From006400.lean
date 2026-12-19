import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile6400 : Holds test 6400 6404 :=
  @tile test 6400 4 (by kernel_check_true)

private theorem tile6404 : Holds test 6404 6408 :=
  @tile test 6404 4 (by kernel_check_true)

private theorem tile6408 : Holds test 6408 6412 :=
  @tile test 6408 4 (by kernel_check_true)

private theorem tile6412 : Holds test 6412 6416 :=
  @tile test 6412 4 (by kernel_check_true)

private theorem tile6416 : Holds test 6416 6420 :=
  @tile test 6416 4 (by kernel_check_true)

private theorem tile6420 : Holds test 6420 6424 :=
  @tile test 6420 4 (by kernel_check_true)

private theorem tile6424 : Holds test 6424 6428 :=
  @tile test 6424 4 (by kernel_check_true)

private theorem tile6428 : Holds test 6428 6432 :=
  @tile test 6428 4 (by kernel_check_true)

private theorem tile6432 : Holds test 6432 6436 :=
  @tile test 6432 4 (by kernel_check_true)

private theorem tile6436 : Holds test 6436 6440 :=
  @tile test 6436 4 (by kernel_check_true)

private theorem tile6440 : Holds test 6440 6444 :=
  @tile test 6440 4 (by kernel_check_true)

private theorem tile6444 : Holds test 6444 6448 :=
  @tile test 6444 4 (by kernel_check_true)

private theorem tile6448 : Holds test 6448 6452 :=
  @tile test 6448 4 (by kernel_check_true)

private theorem tile6452 : Holds test 6452 6456 :=
  @tile test 6452 4 (by kernel_check_true)

private theorem tile6456 : Holds test 6456 6460 :=
  @tile test 6456 4 (by kernel_check_true)

private theorem tile6460 : Holds test 6460 6464 :=
  @tile test 6460 4 (by kernel_check_true)

private theorem tile6464 : Holds test 6464 6468 :=
  @tile test 6464 4 (by kernel_check_true)

private theorem tile6468 : Holds test 6468 6472 :=
  @tile test 6468 4 (by kernel_check_true)

private theorem tile6472 : Holds test 6472 6476 :=
  @tile test 6472 4 (by kernel_check_true)

private theorem tile6476 : Holds test 6476 6480 :=
  @tile test 6476 4 (by kernel_check_true)

private theorem tile6480 : Holds test 6480 6484 :=
  @tile test 6480 4 (by kernel_check_true)

private theorem tile6484 : Holds test 6484 6488 :=
  @tile test 6484 4 (by kernel_check_true)

private theorem tile6488 : Holds test 6488 6492 :=
  @tile test 6488 4 (by kernel_check_true)

private theorem tile6492 : Holds test 6492 6496 :=
  @tile test 6492 4 (by kernel_check_true)

private theorem tile6496 : Holds test 6496 6500 :=
  @tile test 6496 4 (by kernel_check_true)

private theorem tile6500 : Holds test 6500 6504 :=
  @tile test 6500 4 (by kernel_check_true)

private theorem tile6504 : Holds test 6504 6508 :=
  @tile test 6504 4 (by kernel_check_true)

private theorem tile6508 : Holds test 6508 6512 :=
  @tile test 6508 4 (by kernel_check_true)

private theorem tile6512 : Holds test 6512 6516 :=
  @tile test 6512 4 (by kernel_check_true)

private theorem tile6516 : Holds test 6516 6520 :=
  @tile test 6516 4 (by kernel_check_true)

private theorem tile6520 : Holds test 6520 6524 :=
  @tile test 6520 4 (by kernel_check_true)

private theorem tile6524 : Holds test 6524 6528 :=
  @tile test 6524 4 (by kernel_check_true)

private theorem tile6528 : Holds test 6528 6532 :=
  @tile test 6528 4 (by kernel_check_true)

private theorem tile6532 : Holds test 6532 6536 :=
  @tile test 6532 4 (by kernel_check_true)

private theorem tile6536 : Holds test 6536 6540 :=
  @tile test 6536 4 (by kernel_check_true)

private theorem tile6540 : Holds test 6540 6544 :=
  @tile test 6540 4 (by kernel_check_true)

private theorem tile6544 : Holds test 6544 6548 :=
  @tile test 6544 4 (by kernel_check_true)

private theorem tile6548 : Holds test 6548 6552 :=
  @tile test 6548 4 (by kernel_check_true)

private theorem tile6552 : Holds test 6552 6556 :=
  @tile test 6552 4 (by kernel_check_true)

private theorem tile6556 : Holds test 6556 6560 :=
  @tile test 6556 4 (by kernel_check_true)

private theorem tile6560 : Holds test 6560 6564 :=
  @tile test 6560 4 (by kernel_check_true)

private theorem tile6564 : Holds test 6564 6568 :=
  @tile test 6564 4 (by kernel_check_true)

private theorem tile6568 : Holds test 6568 6572 :=
  @tile test 6568 4 (by kernel_check_true)

private theorem tile6572 : Holds test 6572 6576 :=
  @tile test 6572 4 (by kernel_check_true)

private theorem tile6576 : Holds test 6576 6580 :=
  @tile test 6576 4 (by kernel_check_true)

private theorem tile6580 : Holds test 6580 6584 :=
  @tile test 6580 4 (by kernel_check_true)

private theorem tile6584 : Holds test 6584 6588 :=
  @tile test 6584 4 (by kernel_check_true)

private theorem tile6588 : Holds test 6588 6592 :=
  @tile test 6588 4 (by kernel_check_true)

private theorem tile6592 : Holds test 6592 6596 :=
  @tile test 6592 4 (by kernel_check_true)

private theorem tile6596 : Holds test 6596 6600 :=
  @tile test 6596 4 (by kernel_check_true)

private theorem tile6600 : Holds test 6600 6604 :=
  @tile test 6600 4 (by kernel_check_true)

private theorem tile6604 : Holds test 6604 6608 :=
  @tile test 6604 4 (by kernel_check_true)

private theorem tile6608 : Holds test 6608 6612 :=
  @tile test 6608 4 (by kernel_check_true)

private theorem tile6612 : Holds test 6612 6616 :=
  @tile test 6612 4 (by kernel_check_true)

private theorem tile6616 : Holds test 6616 6620 :=
  @tile test 6616 4 (by kernel_check_true)

private theorem tile6620 : Holds test 6620 6624 :=
  @tile test 6620 4 (by kernel_check_true)

private theorem tile6624 : Holds test 6624 6628 :=
  @tile test 6624 4 (by kernel_check_true)

private theorem tile6628 : Holds test 6628 6632 :=
  @tile test 6628 4 (by kernel_check_true)

private theorem tile6632 : Holds test 6632 6636 :=
  @tile test 6632 4 (by kernel_check_true)

private theorem tile6636 : Holds test 6636 6640 :=
  @tile test 6636 4 (by kernel_check_true)

private theorem tile6640 : Holds test 6640 6644 :=
  @tile test 6640 4 (by kernel_check_true)

private theorem tile6644 : Holds test 6644 6648 :=
  @tile test 6644 4 (by kernel_check_true)

private theorem tile6648 : Holds test 6648 6652 :=
  @tile test 6648 4 (by kernel_check_true)

private theorem tile6652 : Holds test 6652 6656 :=
  @tile test 6652 4 (by kernel_check_true)

theorem rows6400 : Holds test 6400 6656 :=
  (join (join (join (join (join (join tile6400 tile6404) (join tile6408 tile6412)) (join (join tile6416 tile6420) (join tile6424 tile6428))) (join (join (join tile6432 tile6436) (join tile6440 tile6444)) (join (join tile6448 tile6452) (join tile6456 tile6460)))) (join (join (join (join tile6464 tile6468) (join tile6472 tile6476)) (join (join tile6480 tile6484) (join tile6488 tile6492))) (join (join (join tile6496 tile6500) (join tile6504 tile6508)) (join (join tile6512 tile6516) (join tile6520 tile6524))))) (join (join (join (join (join tile6528 tile6532) (join tile6536 tile6540)) (join (join tile6544 tile6548) (join tile6552 tile6556))) (join (join (join tile6560 tile6564) (join tile6568 tile6572)) (join (join tile6576 tile6580) (join tile6584 tile6588)))) (join (join (join (join tile6592 tile6596) (join tile6600 tile6604)) (join (join tile6608 tile6612) (join tile6616 tile6620))) (join (join (join tile6624 tile6628) (join tile6632 tile6636)) (join (join tile6640 tile6644) (join tile6648 tile6652))))))

end Levine.RankThreeLowModel
