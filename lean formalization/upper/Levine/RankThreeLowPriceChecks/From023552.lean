import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile23552 : Holds test 23552 23556 :=
  @tile test 23552 4 (by kernel_check_true)

private theorem tile23556 : Holds test 23556 23560 :=
  @tile test 23556 4 (by kernel_check_true)

private theorem tile23560 : Holds test 23560 23564 :=
  @tile test 23560 4 (by kernel_check_true)

private theorem tile23564 : Holds test 23564 23568 :=
  @tile test 23564 4 (by kernel_check_true)

private theorem tile23568 : Holds test 23568 23572 :=
  @tile test 23568 4 (by kernel_check_true)

private theorem tile23572 : Holds test 23572 23576 :=
  @tile test 23572 4 (by kernel_check_true)

private theorem tile23576 : Holds test 23576 23580 :=
  @tile test 23576 4 (by kernel_check_true)

private theorem tile23580 : Holds test 23580 23584 :=
  @tile test 23580 4 (by kernel_check_true)

private theorem tile23584 : Holds test 23584 23588 :=
  @tile test 23584 4 (by kernel_check_true)

private theorem tile23588 : Holds test 23588 23592 :=
  @tile test 23588 4 (by kernel_check_true)

private theorem tile23592 : Holds test 23592 23596 :=
  @tile test 23592 4 (by kernel_check_true)

private theorem tile23596 : Holds test 23596 23600 :=
  @tile test 23596 4 (by kernel_check_true)

private theorem tile23600 : Holds test 23600 23604 :=
  @tile test 23600 4 (by kernel_check_true)

private theorem tile23604 : Holds test 23604 23608 :=
  @tile test 23604 4 (by kernel_check_true)

private theorem tile23608 : Holds test 23608 23612 :=
  @tile test 23608 4 (by kernel_check_true)

private theorem tile23612 : Holds test 23612 23616 :=
  @tile test 23612 4 (by kernel_check_true)

private theorem tile23616 : Holds test 23616 23620 :=
  @tile test 23616 4 (by kernel_check_true)

private theorem tile23620 : Holds test 23620 23624 :=
  @tile test 23620 4 (by kernel_check_true)

private theorem tile23624 : Holds test 23624 23628 :=
  @tile test 23624 4 (by kernel_check_true)

private theorem tile23628 : Holds test 23628 23632 :=
  @tile test 23628 4 (by kernel_check_true)

private theorem tile23632 : Holds test 23632 23636 :=
  @tile test 23632 4 (by kernel_check_true)

private theorem tile23636 : Holds test 23636 23640 :=
  @tile test 23636 4 (by kernel_check_true)

private theorem tile23640 : Holds test 23640 23644 :=
  @tile test 23640 4 (by kernel_check_true)

private theorem tile23644 : Holds test 23644 23648 :=
  @tile test 23644 4 (by kernel_check_true)

private theorem tile23648 : Holds test 23648 23652 :=
  @tile test 23648 4 (by kernel_check_true)

private theorem tile23652 : Holds test 23652 23656 :=
  @tile test 23652 4 (by kernel_check_true)

private theorem tile23656 : Holds test 23656 23660 :=
  @tile test 23656 4 (by kernel_check_true)

private theorem tile23660 : Holds test 23660 23664 :=
  @tile test 23660 4 (by kernel_check_true)

private theorem tile23664 : Holds test 23664 23668 :=
  @tile test 23664 4 (by kernel_check_true)

private theorem tile23668 : Holds test 23668 23672 :=
  @tile test 23668 4 (by kernel_check_true)

private theorem tile23672 : Holds test 23672 23676 :=
  @tile test 23672 4 (by kernel_check_true)

private theorem tile23676 : Holds test 23676 23680 :=
  @tile test 23676 4 (by kernel_check_true)

private theorem tile23680 : Holds test 23680 23684 :=
  @tile test 23680 4 (by kernel_check_true)

private theorem tile23684 : Holds test 23684 23688 :=
  @tile test 23684 4 (by kernel_check_true)

private theorem tile23688 : Holds test 23688 23692 :=
  @tile test 23688 4 (by kernel_check_true)

private theorem tile23692 : Holds test 23692 23696 :=
  @tile test 23692 4 (by kernel_check_true)

private theorem tile23696 : Holds test 23696 23700 :=
  @tile test 23696 4 (by kernel_check_true)

private theorem tile23700 : Holds test 23700 23704 :=
  @tile test 23700 4 (by kernel_check_true)

private theorem tile23704 : Holds test 23704 23708 :=
  @tile test 23704 4 (by kernel_check_true)

private theorem tile23708 : Holds test 23708 23712 :=
  @tile test 23708 4 (by kernel_check_true)

private theorem tile23712 : Holds test 23712 23716 :=
  @tile test 23712 4 (by kernel_check_true)

private theorem tile23716 : Holds test 23716 23720 :=
  @tile test 23716 4 (by kernel_check_true)

private theorem tile23720 : Holds test 23720 23724 :=
  @tile test 23720 4 (by kernel_check_true)

private theorem tile23724 : Holds test 23724 23728 :=
  @tile test 23724 4 (by kernel_check_true)

private theorem tile23728 : Holds test 23728 23732 :=
  @tile test 23728 4 (by kernel_check_true)

private theorem tile23732 : Holds test 23732 23736 :=
  @tile test 23732 4 (by kernel_check_true)

private theorem tile23736 : Holds test 23736 23740 :=
  @tile test 23736 4 (by kernel_check_true)

private theorem tile23740 : Holds test 23740 23744 :=
  @tile test 23740 4 (by kernel_check_true)

private theorem tile23744 : Holds test 23744 23748 :=
  @tile test 23744 4 (by kernel_check_true)

private theorem tile23748 : Holds test 23748 23752 :=
  @tile test 23748 4 (by kernel_check_true)

private theorem tile23752 : Holds test 23752 23756 :=
  @tile test 23752 4 (by kernel_check_true)

private theorem tile23756 : Holds test 23756 23760 :=
  @tile test 23756 4 (by kernel_check_true)

private theorem tile23760 : Holds test 23760 23764 :=
  @tile test 23760 4 (by kernel_check_true)

private theorem tile23764 : Holds test 23764 23768 :=
  @tile test 23764 4 (by kernel_check_true)

private theorem tile23768 : Holds test 23768 23772 :=
  @tile test 23768 4 (by kernel_check_true)

private theorem tile23772 : Holds test 23772 23776 :=
  @tile test 23772 4 (by kernel_check_true)

private theorem tile23776 : Holds test 23776 23780 :=
  @tile test 23776 4 (by kernel_check_true)

private theorem tile23780 : Holds test 23780 23784 :=
  @tile test 23780 4 (by kernel_check_true)

private theorem tile23784 : Holds test 23784 23788 :=
  @tile test 23784 4 (by kernel_check_true)

private theorem tile23788 : Holds test 23788 23792 :=
  @tile test 23788 4 (by kernel_check_true)

private theorem tile23792 : Holds test 23792 23796 :=
  @tile test 23792 4 (by kernel_check_true)

private theorem tile23796 : Holds test 23796 23800 :=
  @tile test 23796 4 (by kernel_check_true)

private theorem tile23800 : Holds test 23800 23804 :=
  @tile test 23800 4 (by kernel_check_true)

private theorem tile23804 : Holds test 23804 23808 :=
  @tile test 23804 4 (by kernel_check_true)

theorem rows23552 : Holds test 23552 23808 :=
  (join (join (join (join (join (join tile23552 tile23556) (join tile23560 tile23564)) (join (join tile23568 tile23572) (join tile23576 tile23580))) (join (join (join tile23584 tile23588) (join tile23592 tile23596)) (join (join tile23600 tile23604) (join tile23608 tile23612)))) (join (join (join (join tile23616 tile23620) (join tile23624 tile23628)) (join (join tile23632 tile23636) (join tile23640 tile23644))) (join (join (join tile23648 tile23652) (join tile23656 tile23660)) (join (join tile23664 tile23668) (join tile23672 tile23676))))) (join (join (join (join (join tile23680 tile23684) (join tile23688 tile23692)) (join (join tile23696 tile23700) (join tile23704 tile23708))) (join (join (join tile23712 tile23716) (join tile23720 tile23724)) (join (join tile23728 tile23732) (join tile23736 tile23740)))) (join (join (join (join tile23744 tile23748) (join tile23752 tile23756)) (join (join tile23760 tile23764) (join tile23768 tile23772))) (join (join (join tile23776 tile23780) (join tile23784 tile23788)) (join (join tile23792 tile23796) (join tile23800 tile23804))))))

end Levine.RankThreeLowModel
