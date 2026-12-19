import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile36608 : Holds test 36608 36612 :=
  @tile test 36608 4 (by kernel_check_true)

private theorem tile36612 : Holds test 36612 36616 :=
  @tile test 36612 4 (by kernel_check_true)

private theorem tile36616 : Holds test 36616 36620 :=
  @tile test 36616 4 (by kernel_check_true)

private theorem tile36620 : Holds test 36620 36624 :=
  @tile test 36620 4 (by kernel_check_true)

private theorem tile36624 : Holds test 36624 36628 :=
  @tile test 36624 4 (by kernel_check_true)

private theorem tile36628 : Holds test 36628 36632 :=
  @tile test 36628 4 (by kernel_check_true)

private theorem tile36632 : Holds test 36632 36636 :=
  @tile test 36632 4 (by kernel_check_true)

private theorem tile36636 : Holds test 36636 36640 :=
  @tile test 36636 4 (by kernel_check_true)

private theorem tile36640 : Holds test 36640 36644 :=
  @tile test 36640 4 (by kernel_check_true)

private theorem tile36644 : Holds test 36644 36648 :=
  @tile test 36644 4 (by kernel_check_true)

private theorem tile36648 : Holds test 36648 36652 :=
  @tile test 36648 4 (by kernel_check_true)

private theorem tile36652 : Holds test 36652 36656 :=
  @tile test 36652 4 (by kernel_check_true)

private theorem tile36656 : Holds test 36656 36660 :=
  @tile test 36656 4 (by kernel_check_true)

private theorem tile36660 : Holds test 36660 36664 :=
  @tile test 36660 4 (by kernel_check_true)

private theorem tile36664 : Holds test 36664 36668 :=
  @tile test 36664 4 (by kernel_check_true)

private theorem tile36668 : Holds test 36668 36672 :=
  @tile test 36668 4 (by kernel_check_true)

private theorem tile36672 : Holds test 36672 36676 :=
  @tile test 36672 4 (by kernel_check_true)

private theorem tile36676 : Holds test 36676 36680 :=
  @tile test 36676 4 (by kernel_check_true)

private theorem tile36680 : Holds test 36680 36684 :=
  @tile test 36680 4 (by kernel_check_true)

private theorem tile36684 : Holds test 36684 36688 :=
  @tile test 36684 4 (by kernel_check_true)

private theorem tile36688 : Holds test 36688 36692 :=
  @tile test 36688 4 (by kernel_check_true)

private theorem tile36692 : Holds test 36692 36696 :=
  @tile test 36692 4 (by kernel_check_true)

private theorem tile36696 : Holds test 36696 36700 :=
  @tile test 36696 4 (by kernel_check_true)

private theorem tile36700 : Holds test 36700 36704 :=
  @tile test 36700 4 (by kernel_check_true)

private theorem tile36704 : Holds test 36704 36708 :=
  @tile test 36704 4 (by kernel_check_true)

private theorem tile36708 : Holds test 36708 36712 :=
  @tile test 36708 4 (by kernel_check_true)

private theorem tile36712 : Holds test 36712 36716 :=
  @tile test 36712 4 (by kernel_check_true)

private theorem tile36716 : Holds test 36716 36720 :=
  @tile test 36716 4 (by kernel_check_true)

private theorem tile36720 : Holds test 36720 36724 :=
  @tile test 36720 4 (by kernel_check_true)

private theorem tile36724 : Holds test 36724 36728 :=
  @tile test 36724 4 (by kernel_check_true)

private theorem tile36728 : Holds test 36728 36732 :=
  @tile test 36728 4 (by kernel_check_true)

private theorem tile36732 : Holds test 36732 36736 :=
  @tile test 36732 4 (by kernel_check_true)

private theorem tile36736 : Holds test 36736 36740 :=
  @tile test 36736 4 (by kernel_check_true)

private theorem tile36740 : Holds test 36740 36744 :=
  @tile test 36740 4 (by kernel_check_true)

private theorem tile36744 : Holds test 36744 36748 :=
  @tile test 36744 4 (by kernel_check_true)

private theorem tile36748 : Holds test 36748 36752 :=
  @tile test 36748 4 (by kernel_check_true)

private theorem tile36752 : Holds test 36752 36756 :=
  @tile test 36752 4 (by kernel_check_true)

private theorem tile36756 : Holds test 36756 36760 :=
  @tile test 36756 4 (by kernel_check_true)

private theorem tile36760 : Holds test 36760 36764 :=
  @tile test 36760 4 (by kernel_check_true)

private theorem tile36764 : Holds test 36764 36768 :=
  @tile test 36764 4 (by kernel_check_true)

private theorem tile36768 : Holds test 36768 36772 :=
  @tile test 36768 4 (by kernel_check_true)

private theorem tile36772 : Holds test 36772 36776 :=
  @tile test 36772 4 (by kernel_check_true)

private theorem tile36776 : Holds test 36776 36780 :=
  @tile test 36776 4 (by kernel_check_true)

private theorem tile36780 : Holds test 36780 36784 :=
  @tile test 36780 4 (by kernel_check_true)

private theorem tile36784 : Holds test 36784 36788 :=
  @tile test 36784 4 (by kernel_check_true)

private theorem tile36788 : Holds test 36788 36792 :=
  @tile test 36788 4 (by kernel_check_true)

private theorem tile36792 : Holds test 36792 36796 :=
  @tile test 36792 4 (by kernel_check_true)

private theorem tile36796 : Holds test 36796 36800 :=
  @tile test 36796 4 (by kernel_check_true)

private theorem tile36800 : Holds test 36800 36804 :=
  @tile test 36800 4 (by kernel_check_true)

private theorem tile36804 : Holds test 36804 36808 :=
  @tile test 36804 4 (by kernel_check_true)

private theorem tile36808 : Holds test 36808 36812 :=
  @tile test 36808 4 (by kernel_check_true)

private theorem tile36812 : Holds test 36812 36816 :=
  @tile test 36812 4 (by kernel_check_true)

private theorem tile36816 : Holds test 36816 36820 :=
  @tile test 36816 4 (by kernel_check_true)

private theorem tile36820 : Holds test 36820 36824 :=
  @tile test 36820 4 (by kernel_check_true)

private theorem tile36824 : Holds test 36824 36828 :=
  @tile test 36824 4 (by kernel_check_true)

private theorem tile36828 : Holds test 36828 36832 :=
  @tile test 36828 4 (by kernel_check_true)

private theorem tile36832 : Holds test 36832 36836 :=
  @tile test 36832 4 (by kernel_check_true)

private theorem tile36836 : Holds test 36836 36840 :=
  @tile test 36836 4 (by kernel_check_true)

private theorem tile36840 : Holds test 36840 36844 :=
  @tile test 36840 4 (by kernel_check_true)

private theorem tile36844 : Holds test 36844 36848 :=
  @tile test 36844 4 (by kernel_check_true)

private theorem tile36848 : Holds test 36848 36852 :=
  @tile test 36848 4 (by kernel_check_true)

private theorem tile36852 : Holds test 36852 36856 :=
  @tile test 36852 4 (by kernel_check_true)

private theorem tile36856 : Holds test 36856 36860 :=
  @tile test 36856 4 (by kernel_check_true)

private theorem tile36860 : Holds test 36860 36864 :=
  @tile test 36860 4 (by kernel_check_true)

theorem rows36608 : Holds test 36608 36864 :=
  (join (join (join (join (join (join tile36608 tile36612) (join tile36616 tile36620)) (join (join tile36624 tile36628) (join tile36632 tile36636))) (join (join (join tile36640 tile36644) (join tile36648 tile36652)) (join (join tile36656 tile36660) (join tile36664 tile36668)))) (join (join (join (join tile36672 tile36676) (join tile36680 tile36684)) (join (join tile36688 tile36692) (join tile36696 tile36700))) (join (join (join tile36704 tile36708) (join tile36712 tile36716)) (join (join tile36720 tile36724) (join tile36728 tile36732))))) (join (join (join (join (join tile36736 tile36740) (join tile36744 tile36748)) (join (join tile36752 tile36756) (join tile36760 tile36764))) (join (join (join tile36768 tile36772) (join tile36776 tile36780)) (join (join tile36784 tile36788) (join tile36792 tile36796)))) (join (join (join (join tile36800 tile36804) (join tile36808 tile36812)) (join (join tile36816 tile36820) (join tile36824 tile36828))) (join (join (join tile36832 tile36836) (join tile36840 tile36844)) (join (join tile36848 tile36852) (join tile36856 tile36860))))))

end Levine.RankThreeLowModel
