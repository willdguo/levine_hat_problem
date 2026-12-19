import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile34560 : Holds test 34560 34564 :=
  @tile test 34560 4 (by kernel_check_true)

private theorem tile34564 : Holds test 34564 34568 :=
  @tile test 34564 4 (by kernel_check_true)

private theorem tile34568 : Holds test 34568 34572 :=
  @tile test 34568 4 (by kernel_check_true)

private theorem tile34572 : Holds test 34572 34576 :=
  @tile test 34572 4 (by kernel_check_true)

private theorem tile34576 : Holds test 34576 34580 :=
  @tile test 34576 4 (by kernel_check_true)

private theorem tile34580 : Holds test 34580 34584 :=
  @tile test 34580 4 (by kernel_check_true)

private theorem tile34584 : Holds test 34584 34588 :=
  @tile test 34584 4 (by kernel_check_true)

private theorem tile34588 : Holds test 34588 34592 :=
  @tile test 34588 4 (by kernel_check_true)

private theorem tile34592 : Holds test 34592 34596 :=
  @tile test 34592 4 (by kernel_check_true)

private theorem tile34596 : Holds test 34596 34600 :=
  @tile test 34596 4 (by kernel_check_true)

private theorem tile34600 : Holds test 34600 34604 :=
  @tile test 34600 4 (by kernel_check_true)

private theorem tile34604 : Holds test 34604 34608 :=
  @tile test 34604 4 (by kernel_check_true)

private theorem tile34608 : Holds test 34608 34612 :=
  @tile test 34608 4 (by kernel_check_true)

private theorem tile34612 : Holds test 34612 34616 :=
  @tile test 34612 4 (by kernel_check_true)

private theorem tile34616 : Holds test 34616 34620 :=
  @tile test 34616 4 (by kernel_check_true)

private theorem tile34620 : Holds test 34620 34624 :=
  @tile test 34620 4 (by kernel_check_true)

private theorem tile34624 : Holds test 34624 34628 :=
  @tile test 34624 4 (by kernel_check_true)

private theorem tile34628 : Holds test 34628 34632 :=
  @tile test 34628 4 (by kernel_check_true)

private theorem tile34632 : Holds test 34632 34636 :=
  @tile test 34632 4 (by kernel_check_true)

private theorem tile34636 : Holds test 34636 34640 :=
  @tile test 34636 4 (by kernel_check_true)

private theorem tile34640 : Holds test 34640 34644 :=
  @tile test 34640 4 (by kernel_check_true)

private theorem tile34644 : Holds test 34644 34648 :=
  @tile test 34644 4 (by kernel_check_true)

private theorem tile34648 : Holds test 34648 34652 :=
  @tile test 34648 4 (by kernel_check_true)

private theorem tile34652 : Holds test 34652 34656 :=
  @tile test 34652 4 (by kernel_check_true)

private theorem tile34656 : Holds test 34656 34660 :=
  @tile test 34656 4 (by kernel_check_true)

private theorem tile34660 : Holds test 34660 34664 :=
  @tile test 34660 4 (by kernel_check_true)

private theorem tile34664 : Holds test 34664 34668 :=
  @tile test 34664 4 (by kernel_check_true)

private theorem tile34668 : Holds test 34668 34672 :=
  @tile test 34668 4 (by kernel_check_true)

private theorem tile34672 : Holds test 34672 34676 :=
  @tile test 34672 4 (by kernel_check_true)

private theorem tile34676 : Holds test 34676 34680 :=
  @tile test 34676 4 (by kernel_check_true)

private theorem tile34680 : Holds test 34680 34684 :=
  @tile test 34680 4 (by kernel_check_true)

private theorem tile34684 : Holds test 34684 34688 :=
  @tile test 34684 4 (by kernel_check_true)

private theorem tile34688 : Holds test 34688 34692 :=
  @tile test 34688 4 (by kernel_check_true)

private theorem tile34692 : Holds test 34692 34696 :=
  @tile test 34692 4 (by kernel_check_true)

private theorem tile34696 : Holds test 34696 34700 :=
  @tile test 34696 4 (by kernel_check_true)

private theorem tile34700 : Holds test 34700 34704 :=
  @tile test 34700 4 (by kernel_check_true)

private theorem tile34704 : Holds test 34704 34708 :=
  @tile test 34704 4 (by kernel_check_true)

private theorem tile34708 : Holds test 34708 34712 :=
  @tile test 34708 4 (by kernel_check_true)

private theorem tile34712 : Holds test 34712 34716 :=
  @tile test 34712 4 (by kernel_check_true)

private theorem tile34716 : Holds test 34716 34720 :=
  @tile test 34716 4 (by kernel_check_true)

private theorem tile34720 : Holds test 34720 34724 :=
  @tile test 34720 4 (by kernel_check_true)

private theorem tile34724 : Holds test 34724 34728 :=
  @tile test 34724 4 (by kernel_check_true)

private theorem tile34728 : Holds test 34728 34732 :=
  @tile test 34728 4 (by kernel_check_true)

private theorem tile34732 : Holds test 34732 34736 :=
  @tile test 34732 4 (by kernel_check_true)

private theorem tile34736 : Holds test 34736 34740 :=
  @tile test 34736 4 (by kernel_check_true)

private theorem tile34740 : Holds test 34740 34744 :=
  @tile test 34740 4 (by kernel_check_true)

private theorem tile34744 : Holds test 34744 34748 :=
  @tile test 34744 4 (by kernel_check_true)

private theorem tile34748 : Holds test 34748 34752 :=
  @tile test 34748 4 (by kernel_check_true)

private theorem tile34752 : Holds test 34752 34756 :=
  @tile test 34752 4 (by kernel_check_true)

private theorem tile34756 : Holds test 34756 34760 :=
  @tile test 34756 4 (by kernel_check_true)

private theorem tile34760 : Holds test 34760 34764 :=
  @tile test 34760 4 (by kernel_check_true)

private theorem tile34764 : Holds test 34764 34768 :=
  @tile test 34764 4 (by kernel_check_true)

private theorem tile34768 : Holds test 34768 34772 :=
  @tile test 34768 4 (by kernel_check_true)

private theorem tile34772 : Holds test 34772 34776 :=
  @tile test 34772 4 (by kernel_check_true)

private theorem tile34776 : Holds test 34776 34780 :=
  @tile test 34776 4 (by kernel_check_true)

private theorem tile34780 : Holds test 34780 34784 :=
  @tile test 34780 4 (by kernel_check_true)

private theorem tile34784 : Holds test 34784 34788 :=
  @tile test 34784 4 (by kernel_check_true)

private theorem tile34788 : Holds test 34788 34792 :=
  @tile test 34788 4 (by kernel_check_true)

private theorem tile34792 : Holds test 34792 34796 :=
  @tile test 34792 4 (by kernel_check_true)

private theorem tile34796 : Holds test 34796 34800 :=
  @tile test 34796 4 (by kernel_check_true)

private theorem tile34800 : Holds test 34800 34804 :=
  @tile test 34800 4 (by kernel_check_true)

private theorem tile34804 : Holds test 34804 34808 :=
  @tile test 34804 4 (by kernel_check_true)

private theorem tile34808 : Holds test 34808 34812 :=
  @tile test 34808 4 (by kernel_check_true)

private theorem tile34812 : Holds test 34812 34816 :=
  @tile test 34812 4 (by kernel_check_true)

theorem rows34560 : Holds test 34560 34816 :=
  (join (join (join (join (join (join tile34560 tile34564) (join tile34568 tile34572)) (join (join tile34576 tile34580) (join tile34584 tile34588))) (join (join (join tile34592 tile34596) (join tile34600 tile34604)) (join (join tile34608 tile34612) (join tile34616 tile34620)))) (join (join (join (join tile34624 tile34628) (join tile34632 tile34636)) (join (join tile34640 tile34644) (join tile34648 tile34652))) (join (join (join tile34656 tile34660) (join tile34664 tile34668)) (join (join tile34672 tile34676) (join tile34680 tile34684))))) (join (join (join (join (join tile34688 tile34692) (join tile34696 tile34700)) (join (join tile34704 tile34708) (join tile34712 tile34716))) (join (join (join tile34720 tile34724) (join tile34728 tile34732)) (join (join tile34736 tile34740) (join tile34744 tile34748)))) (join (join (join (join tile34752 tile34756) (join tile34760 tile34764)) (join (join tile34768 tile34772) (join tile34776 tile34780))) (join (join (join tile34784 tile34788) (join tile34792 tile34796)) (join (join tile34800 tile34804) (join tile34808 tile34812))))))

end Levine.RankThreeLowModel
