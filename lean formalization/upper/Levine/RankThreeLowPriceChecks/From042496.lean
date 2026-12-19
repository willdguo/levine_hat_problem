import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile42496 : Holds test 42496 42500 :=
  @tile test 42496 4 (by kernel_check_true)

private theorem tile42500 : Holds test 42500 42504 :=
  @tile test 42500 4 (by kernel_check_true)

private theorem tile42504 : Holds test 42504 42508 :=
  @tile test 42504 4 (by kernel_check_true)

private theorem tile42508 : Holds test 42508 42512 :=
  @tile test 42508 4 (by kernel_check_true)

private theorem tile42512 : Holds test 42512 42516 :=
  @tile test 42512 4 (by kernel_check_true)

private theorem tile42516 : Holds test 42516 42520 :=
  @tile test 42516 4 (by kernel_check_true)

private theorem tile42520 : Holds test 42520 42524 :=
  @tile test 42520 4 (by kernel_check_true)

private theorem tile42524 : Holds test 42524 42528 :=
  @tile test 42524 4 (by kernel_check_true)

private theorem tile42528 : Holds test 42528 42532 :=
  @tile test 42528 4 (by kernel_check_true)

private theorem tile42532 : Holds test 42532 42536 :=
  @tile test 42532 4 (by kernel_check_true)

private theorem tile42536 : Holds test 42536 42540 :=
  @tile test 42536 4 (by kernel_check_true)

private theorem tile42540 : Holds test 42540 42544 :=
  @tile test 42540 4 (by kernel_check_true)

private theorem tile42544 : Holds test 42544 42548 :=
  @tile test 42544 4 (by kernel_check_true)

private theorem tile42548 : Holds test 42548 42552 :=
  @tile test 42548 4 (by kernel_check_true)

private theorem tile42552 : Holds test 42552 42556 :=
  @tile test 42552 4 (by kernel_check_true)

private theorem tile42556 : Holds test 42556 42560 :=
  @tile test 42556 4 (by kernel_check_true)

private theorem tile42560 : Holds test 42560 42564 :=
  @tile test 42560 4 (by kernel_check_true)

private theorem tile42564 : Holds test 42564 42568 :=
  @tile test 42564 4 (by kernel_check_true)

private theorem tile42568 : Holds test 42568 42572 :=
  @tile test 42568 4 (by kernel_check_true)

private theorem tile42572 : Holds test 42572 42576 :=
  @tile test 42572 4 (by kernel_check_true)

private theorem tile42576 : Holds test 42576 42580 :=
  @tile test 42576 4 (by kernel_check_true)

private theorem tile42580 : Holds test 42580 42584 :=
  @tile test 42580 4 (by kernel_check_true)

private theorem tile42584 : Holds test 42584 42588 :=
  @tile test 42584 4 (by kernel_check_true)

private theorem tile42588 : Holds test 42588 42592 :=
  @tile test 42588 4 (by kernel_check_true)

private theorem tile42592 : Holds test 42592 42596 :=
  @tile test 42592 4 (by kernel_check_true)

private theorem tile42596 : Holds test 42596 42600 :=
  @tile test 42596 4 (by kernel_check_true)

private theorem tile42600 : Holds test 42600 42604 :=
  @tile test 42600 4 (by kernel_check_true)

private theorem tile42604 : Holds test 42604 42608 :=
  @tile test 42604 4 (by kernel_check_true)

private theorem tile42608 : Holds test 42608 42612 :=
  @tile test 42608 4 (by kernel_check_true)

private theorem tile42612 : Holds test 42612 42616 :=
  @tile test 42612 4 (by kernel_check_true)

private theorem tile42616 : Holds test 42616 42620 :=
  @tile test 42616 4 (by kernel_check_true)

private theorem tile42620 : Holds test 42620 42624 :=
  @tile test 42620 4 (by kernel_check_true)

private theorem tile42624 : Holds test 42624 42628 :=
  @tile test 42624 4 (by kernel_check_true)

private theorem tile42628 : Holds test 42628 42632 :=
  @tile test 42628 4 (by kernel_check_true)

private theorem tile42632 : Holds test 42632 42636 :=
  @tile test 42632 4 (by kernel_check_true)

private theorem tile42636 : Holds test 42636 42640 :=
  @tile test 42636 4 (by kernel_check_true)

private theorem tile42640 : Holds test 42640 42644 :=
  @tile test 42640 4 (by kernel_check_true)

private theorem tile42644 : Holds test 42644 42648 :=
  @tile test 42644 4 (by kernel_check_true)

private theorem tile42648 : Holds test 42648 42652 :=
  @tile test 42648 4 (by kernel_check_true)

private theorem tile42652 : Holds test 42652 42656 :=
  @tile test 42652 4 (by kernel_check_true)

private theorem tile42656 : Holds test 42656 42660 :=
  @tile test 42656 4 (by kernel_check_true)

private theorem tile42660 : Holds test 42660 42664 :=
  @tile test 42660 4 (by kernel_check_true)

private theorem tile42664 : Holds test 42664 42668 :=
  @tile test 42664 4 (by kernel_check_true)

private theorem tile42668 : Holds test 42668 42672 :=
  @tile test 42668 4 (by kernel_check_true)

private theorem tile42672 : Holds test 42672 42676 :=
  @tile test 42672 4 (by kernel_check_true)

private theorem tile42676 : Holds test 42676 42680 :=
  @tile test 42676 4 (by kernel_check_true)

private theorem tile42680 : Holds test 42680 42684 :=
  @tile test 42680 4 (by kernel_check_true)

private theorem tile42684 : Holds test 42684 42688 :=
  @tile test 42684 4 (by kernel_check_true)

private theorem tile42688 : Holds test 42688 42692 :=
  @tile test 42688 4 (by kernel_check_true)

private theorem tile42692 : Holds test 42692 42696 :=
  @tile test 42692 4 (by kernel_check_true)

private theorem tile42696 : Holds test 42696 42700 :=
  @tile test 42696 4 (by kernel_check_true)

private theorem tile42700 : Holds test 42700 42704 :=
  @tile test 42700 4 (by kernel_check_true)

private theorem tile42704 : Holds test 42704 42708 :=
  @tile test 42704 4 (by kernel_check_true)

private theorem tile42708 : Holds test 42708 42712 :=
  @tile test 42708 4 (by kernel_check_true)

private theorem tile42712 : Holds test 42712 42716 :=
  @tile test 42712 4 (by kernel_check_true)

private theorem tile42716 : Holds test 42716 42720 :=
  @tile test 42716 4 (by kernel_check_true)

private theorem tile42720 : Holds test 42720 42724 :=
  @tile test 42720 4 (by kernel_check_true)

private theorem tile42724 : Holds test 42724 42728 :=
  @tile test 42724 4 (by kernel_check_true)

private theorem tile42728 : Holds test 42728 42732 :=
  @tile test 42728 4 (by kernel_check_true)

private theorem tile42732 : Holds test 42732 42736 :=
  @tile test 42732 4 (by kernel_check_true)

private theorem tile42736 : Holds test 42736 42740 :=
  @tile test 42736 4 (by kernel_check_true)

private theorem tile42740 : Holds test 42740 42744 :=
  @tile test 42740 4 (by kernel_check_true)

private theorem tile42744 : Holds test 42744 42748 :=
  @tile test 42744 4 (by kernel_check_true)

private theorem tile42748 : Holds test 42748 42752 :=
  @tile test 42748 4 (by kernel_check_true)

theorem rows42496 : Holds test 42496 42752 :=
  (join (join (join (join (join (join tile42496 tile42500) (join tile42504 tile42508)) (join (join tile42512 tile42516) (join tile42520 tile42524))) (join (join (join tile42528 tile42532) (join tile42536 tile42540)) (join (join tile42544 tile42548) (join tile42552 tile42556)))) (join (join (join (join tile42560 tile42564) (join tile42568 tile42572)) (join (join tile42576 tile42580) (join tile42584 tile42588))) (join (join (join tile42592 tile42596) (join tile42600 tile42604)) (join (join tile42608 tile42612) (join tile42616 tile42620))))) (join (join (join (join (join tile42624 tile42628) (join tile42632 tile42636)) (join (join tile42640 tile42644) (join tile42648 tile42652))) (join (join (join tile42656 tile42660) (join tile42664 tile42668)) (join (join tile42672 tile42676) (join tile42680 tile42684)))) (join (join (join (join tile42688 tile42692) (join tile42696 tile42700)) (join (join tile42704 tile42708) (join tile42712 tile42716))) (join (join (join tile42720 tile42724) (join tile42728 tile42732)) (join (join tile42736 tile42740) (join tile42744 tile42748))))))

end Levine.RankThreeLowModel
