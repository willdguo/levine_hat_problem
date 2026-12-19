import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile35584 : Holds test 35584 35588 :=
  @tile test 35584 4 (by kernel_check_true)

private theorem tile35588 : Holds test 35588 35592 :=
  @tile test 35588 4 (by kernel_check_true)

private theorem tile35592 : Holds test 35592 35596 :=
  @tile test 35592 4 (by kernel_check_true)

private theorem tile35596 : Holds test 35596 35600 :=
  @tile test 35596 4 (by kernel_check_true)

private theorem tile35600 : Holds test 35600 35604 :=
  @tile test 35600 4 (by kernel_check_true)

private theorem tile35604 : Holds test 35604 35608 :=
  @tile test 35604 4 (by kernel_check_true)

private theorem tile35608 : Holds test 35608 35612 :=
  @tile test 35608 4 (by kernel_check_true)

private theorem tile35612 : Holds test 35612 35616 :=
  @tile test 35612 4 (by kernel_check_true)

private theorem tile35616 : Holds test 35616 35620 :=
  @tile test 35616 4 (by kernel_check_true)

private theorem tile35620 : Holds test 35620 35624 :=
  @tile test 35620 4 (by kernel_check_true)

private theorem tile35624 : Holds test 35624 35628 :=
  @tile test 35624 4 (by kernel_check_true)

private theorem tile35628 : Holds test 35628 35632 :=
  @tile test 35628 4 (by kernel_check_true)

private theorem tile35632 : Holds test 35632 35636 :=
  @tile test 35632 4 (by kernel_check_true)

private theorem tile35636 : Holds test 35636 35640 :=
  @tile test 35636 4 (by kernel_check_true)

private theorem tile35640 : Holds test 35640 35644 :=
  @tile test 35640 4 (by kernel_check_true)

private theorem tile35644 : Holds test 35644 35648 :=
  @tile test 35644 4 (by kernel_check_true)

private theorem tile35648 : Holds test 35648 35652 :=
  @tile test 35648 4 (by kernel_check_true)

private theorem tile35652 : Holds test 35652 35656 :=
  @tile test 35652 4 (by kernel_check_true)

private theorem tile35656 : Holds test 35656 35660 :=
  @tile test 35656 4 (by kernel_check_true)

private theorem tile35660 : Holds test 35660 35664 :=
  @tile test 35660 4 (by kernel_check_true)

private theorem tile35664 : Holds test 35664 35668 :=
  @tile test 35664 4 (by kernel_check_true)

private theorem tile35668 : Holds test 35668 35672 :=
  @tile test 35668 4 (by kernel_check_true)

private theorem tile35672 : Holds test 35672 35676 :=
  @tile test 35672 4 (by kernel_check_true)

private theorem tile35676 : Holds test 35676 35680 :=
  @tile test 35676 4 (by kernel_check_true)

private theorem tile35680 : Holds test 35680 35684 :=
  @tile test 35680 4 (by kernel_check_true)

private theorem tile35684 : Holds test 35684 35688 :=
  @tile test 35684 4 (by kernel_check_true)

private theorem tile35688 : Holds test 35688 35692 :=
  @tile test 35688 4 (by kernel_check_true)

private theorem tile35692 : Holds test 35692 35696 :=
  @tile test 35692 4 (by kernel_check_true)

private theorem tile35696 : Holds test 35696 35700 :=
  @tile test 35696 4 (by kernel_check_true)

private theorem tile35700 : Holds test 35700 35704 :=
  @tile test 35700 4 (by kernel_check_true)

private theorem tile35704 : Holds test 35704 35708 :=
  @tile test 35704 4 (by kernel_check_true)

private theorem tile35708 : Holds test 35708 35712 :=
  @tile test 35708 4 (by kernel_check_true)

private theorem tile35712 : Holds test 35712 35716 :=
  @tile test 35712 4 (by kernel_check_true)

private theorem tile35716 : Holds test 35716 35720 :=
  @tile test 35716 4 (by kernel_check_true)

private theorem tile35720 : Holds test 35720 35724 :=
  @tile test 35720 4 (by kernel_check_true)

private theorem tile35724 : Holds test 35724 35728 :=
  @tile test 35724 4 (by kernel_check_true)

private theorem tile35728 : Holds test 35728 35732 :=
  @tile test 35728 4 (by kernel_check_true)

private theorem tile35732 : Holds test 35732 35736 :=
  @tile test 35732 4 (by kernel_check_true)

private theorem tile35736 : Holds test 35736 35740 :=
  @tile test 35736 4 (by kernel_check_true)

private theorem tile35740 : Holds test 35740 35744 :=
  @tile test 35740 4 (by kernel_check_true)

private theorem tile35744 : Holds test 35744 35748 :=
  @tile test 35744 4 (by kernel_check_true)

private theorem tile35748 : Holds test 35748 35752 :=
  @tile test 35748 4 (by kernel_check_true)

private theorem tile35752 : Holds test 35752 35756 :=
  @tile test 35752 4 (by kernel_check_true)

private theorem tile35756 : Holds test 35756 35760 :=
  @tile test 35756 4 (by kernel_check_true)

private theorem tile35760 : Holds test 35760 35764 :=
  @tile test 35760 4 (by kernel_check_true)

private theorem tile35764 : Holds test 35764 35768 :=
  @tile test 35764 4 (by kernel_check_true)

private theorem tile35768 : Holds test 35768 35772 :=
  @tile test 35768 4 (by kernel_check_true)

private theorem tile35772 : Holds test 35772 35776 :=
  @tile test 35772 4 (by kernel_check_true)

private theorem tile35776 : Holds test 35776 35780 :=
  @tile test 35776 4 (by kernel_check_true)

private theorem tile35780 : Holds test 35780 35784 :=
  @tile test 35780 4 (by kernel_check_true)

private theorem tile35784 : Holds test 35784 35788 :=
  @tile test 35784 4 (by kernel_check_true)

private theorem tile35788 : Holds test 35788 35792 :=
  @tile test 35788 4 (by kernel_check_true)

private theorem tile35792 : Holds test 35792 35796 :=
  @tile test 35792 4 (by kernel_check_true)

private theorem tile35796 : Holds test 35796 35800 :=
  @tile test 35796 4 (by kernel_check_true)

private theorem tile35800 : Holds test 35800 35804 :=
  @tile test 35800 4 (by kernel_check_true)

private theorem tile35804 : Holds test 35804 35808 :=
  @tile test 35804 4 (by kernel_check_true)

private theorem tile35808 : Holds test 35808 35812 :=
  @tile test 35808 4 (by kernel_check_true)

private theorem tile35812 : Holds test 35812 35816 :=
  @tile test 35812 4 (by kernel_check_true)

private theorem tile35816 : Holds test 35816 35820 :=
  @tile test 35816 4 (by kernel_check_true)

private theorem tile35820 : Holds test 35820 35824 :=
  @tile test 35820 4 (by kernel_check_true)

private theorem tile35824 : Holds test 35824 35828 :=
  @tile test 35824 4 (by kernel_check_true)

private theorem tile35828 : Holds test 35828 35832 :=
  @tile test 35828 4 (by kernel_check_true)

private theorem tile35832 : Holds test 35832 35836 :=
  @tile test 35832 4 (by kernel_check_true)

private theorem tile35836 : Holds test 35836 35840 :=
  @tile test 35836 4 (by kernel_check_true)

theorem rows35584 : Holds test 35584 35840 :=
  (join (join (join (join (join (join tile35584 tile35588) (join tile35592 tile35596)) (join (join tile35600 tile35604) (join tile35608 tile35612))) (join (join (join tile35616 tile35620) (join tile35624 tile35628)) (join (join tile35632 tile35636) (join tile35640 tile35644)))) (join (join (join (join tile35648 tile35652) (join tile35656 tile35660)) (join (join tile35664 tile35668) (join tile35672 tile35676))) (join (join (join tile35680 tile35684) (join tile35688 tile35692)) (join (join tile35696 tile35700) (join tile35704 tile35708))))) (join (join (join (join (join tile35712 tile35716) (join tile35720 tile35724)) (join (join tile35728 tile35732) (join tile35736 tile35740))) (join (join (join tile35744 tile35748) (join tile35752 tile35756)) (join (join tile35760 tile35764) (join tile35768 tile35772)))) (join (join (join (join tile35776 tile35780) (join tile35784 tile35788)) (join (join tile35792 tile35796) (join tile35800 tile35804))) (join (join (join tile35808 tile35812) (join tile35816 tile35820)) (join (join tile35824 tile35828) (join tile35832 tile35836))))))

end Levine.RankThreeLowModel
