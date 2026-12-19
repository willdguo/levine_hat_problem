import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile30464 : Holds test 30464 30468 :=
  @tile test 30464 4 (by kernel_check_true)

private theorem tile30468 : Holds test 30468 30472 :=
  @tile test 30468 4 (by kernel_check_true)

private theorem tile30472 : Holds test 30472 30476 :=
  @tile test 30472 4 (by kernel_check_true)

private theorem tile30476 : Holds test 30476 30480 :=
  @tile test 30476 4 (by kernel_check_true)

private theorem tile30480 : Holds test 30480 30484 :=
  @tile test 30480 4 (by kernel_check_true)

private theorem tile30484 : Holds test 30484 30488 :=
  @tile test 30484 4 (by kernel_check_true)

private theorem tile30488 : Holds test 30488 30492 :=
  @tile test 30488 4 (by kernel_check_true)

private theorem tile30492 : Holds test 30492 30496 :=
  @tile test 30492 4 (by kernel_check_true)

private theorem tile30496 : Holds test 30496 30500 :=
  @tile test 30496 4 (by kernel_check_true)

private theorem tile30500 : Holds test 30500 30504 :=
  @tile test 30500 4 (by kernel_check_true)

private theorem tile30504 : Holds test 30504 30508 :=
  @tile test 30504 4 (by kernel_check_true)

private theorem tile30508 : Holds test 30508 30512 :=
  @tile test 30508 4 (by kernel_check_true)

private theorem tile30512 : Holds test 30512 30516 :=
  @tile test 30512 4 (by kernel_check_true)

private theorem tile30516 : Holds test 30516 30520 :=
  @tile test 30516 4 (by kernel_check_true)

private theorem tile30520 : Holds test 30520 30524 :=
  @tile test 30520 4 (by kernel_check_true)

private theorem tile30524 : Holds test 30524 30528 :=
  @tile test 30524 4 (by kernel_check_true)

private theorem tile30528 : Holds test 30528 30532 :=
  @tile test 30528 4 (by kernel_check_true)

private theorem tile30532 : Holds test 30532 30536 :=
  @tile test 30532 4 (by kernel_check_true)

private theorem tile30536 : Holds test 30536 30540 :=
  @tile test 30536 4 (by kernel_check_true)

private theorem tile30540 : Holds test 30540 30544 :=
  @tile test 30540 4 (by kernel_check_true)

private theorem tile30544 : Holds test 30544 30548 :=
  @tile test 30544 4 (by kernel_check_true)

private theorem tile30548 : Holds test 30548 30552 :=
  @tile test 30548 4 (by kernel_check_true)

private theorem tile30552 : Holds test 30552 30556 :=
  @tile test 30552 4 (by kernel_check_true)

private theorem tile30556 : Holds test 30556 30560 :=
  @tile test 30556 4 (by kernel_check_true)

private theorem tile30560 : Holds test 30560 30564 :=
  @tile test 30560 4 (by kernel_check_true)

private theorem tile30564 : Holds test 30564 30568 :=
  @tile test 30564 4 (by kernel_check_true)

private theorem tile30568 : Holds test 30568 30572 :=
  @tile test 30568 4 (by kernel_check_true)

private theorem tile30572 : Holds test 30572 30576 :=
  @tile test 30572 4 (by kernel_check_true)

private theorem tile30576 : Holds test 30576 30580 :=
  @tile test 30576 4 (by kernel_check_true)

private theorem tile30580 : Holds test 30580 30584 :=
  @tile test 30580 4 (by kernel_check_true)

private theorem tile30584 : Holds test 30584 30588 :=
  @tile test 30584 4 (by kernel_check_true)

private theorem tile30588 : Holds test 30588 30592 :=
  @tile test 30588 4 (by kernel_check_true)

private theorem tile30592 : Holds test 30592 30596 :=
  @tile test 30592 4 (by kernel_check_true)

private theorem tile30596 : Holds test 30596 30600 :=
  @tile test 30596 4 (by kernel_check_true)

private theorem tile30600 : Holds test 30600 30604 :=
  @tile test 30600 4 (by kernel_check_true)

private theorem tile30604 : Holds test 30604 30608 :=
  @tile test 30604 4 (by kernel_check_true)

private theorem tile30608 : Holds test 30608 30612 :=
  @tile test 30608 4 (by kernel_check_true)

private theorem tile30612 : Holds test 30612 30616 :=
  @tile test 30612 4 (by kernel_check_true)

private theorem tile30616 : Holds test 30616 30620 :=
  @tile test 30616 4 (by kernel_check_true)

private theorem tile30620 : Holds test 30620 30624 :=
  @tile test 30620 4 (by kernel_check_true)

private theorem tile30624 : Holds test 30624 30628 :=
  @tile test 30624 4 (by kernel_check_true)

private theorem tile30628 : Holds test 30628 30632 :=
  @tile test 30628 4 (by kernel_check_true)

private theorem tile30632 : Holds test 30632 30636 :=
  @tile test 30632 4 (by kernel_check_true)

private theorem tile30636 : Holds test 30636 30640 :=
  @tile test 30636 4 (by kernel_check_true)

private theorem tile30640 : Holds test 30640 30644 :=
  @tile test 30640 4 (by kernel_check_true)

private theorem tile30644 : Holds test 30644 30648 :=
  @tile test 30644 4 (by kernel_check_true)

private theorem tile30648 : Holds test 30648 30652 :=
  @tile test 30648 4 (by kernel_check_true)

private theorem tile30652 : Holds test 30652 30656 :=
  @tile test 30652 4 (by kernel_check_true)

private theorem tile30656 : Holds test 30656 30660 :=
  @tile test 30656 4 (by kernel_check_true)

private theorem tile30660 : Holds test 30660 30664 :=
  @tile test 30660 4 (by kernel_check_true)

private theorem tile30664 : Holds test 30664 30668 :=
  @tile test 30664 4 (by kernel_check_true)

private theorem tile30668 : Holds test 30668 30672 :=
  @tile test 30668 4 (by kernel_check_true)

private theorem tile30672 : Holds test 30672 30676 :=
  @tile test 30672 4 (by kernel_check_true)

private theorem tile30676 : Holds test 30676 30680 :=
  @tile test 30676 4 (by kernel_check_true)

private theorem tile30680 : Holds test 30680 30684 :=
  @tile test 30680 4 (by kernel_check_true)

private theorem tile30684 : Holds test 30684 30688 :=
  @tile test 30684 4 (by kernel_check_true)

private theorem tile30688 : Holds test 30688 30692 :=
  @tile test 30688 4 (by kernel_check_true)

private theorem tile30692 : Holds test 30692 30696 :=
  @tile test 30692 4 (by kernel_check_true)

private theorem tile30696 : Holds test 30696 30700 :=
  @tile test 30696 4 (by kernel_check_true)

private theorem tile30700 : Holds test 30700 30704 :=
  @tile test 30700 4 (by kernel_check_true)

private theorem tile30704 : Holds test 30704 30708 :=
  @tile test 30704 4 (by kernel_check_true)

private theorem tile30708 : Holds test 30708 30712 :=
  @tile test 30708 4 (by kernel_check_true)

private theorem tile30712 : Holds test 30712 30716 :=
  @tile test 30712 4 (by kernel_check_true)

private theorem tile30716 : Holds test 30716 30720 :=
  @tile test 30716 4 (by kernel_check_true)

theorem rows30464 : Holds test 30464 30720 :=
  (join (join (join (join (join (join tile30464 tile30468) (join tile30472 tile30476)) (join (join tile30480 tile30484) (join tile30488 tile30492))) (join (join (join tile30496 tile30500) (join tile30504 tile30508)) (join (join tile30512 tile30516) (join tile30520 tile30524)))) (join (join (join (join tile30528 tile30532) (join tile30536 tile30540)) (join (join tile30544 tile30548) (join tile30552 tile30556))) (join (join (join tile30560 tile30564) (join tile30568 tile30572)) (join (join tile30576 tile30580) (join tile30584 tile30588))))) (join (join (join (join (join tile30592 tile30596) (join tile30600 tile30604)) (join (join tile30608 tile30612) (join tile30616 tile30620))) (join (join (join tile30624 tile30628) (join tile30632 tile30636)) (join (join tile30640 tile30644) (join tile30648 tile30652)))) (join (join (join (join tile30656 tile30660) (join tile30664 tile30668)) (join (join tile30672 tile30676) (join tile30680 tile30684))) (join (join (join tile30688 tile30692) (join tile30696 tile30700)) (join (join tile30704 tile30708) (join tile30712 tile30716))))))

end Levine.RankThreeLowModel
