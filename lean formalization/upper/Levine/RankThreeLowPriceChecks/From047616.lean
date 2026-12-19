import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile47616 : Holds test 47616 47620 :=
  @tile test 47616 4 (by kernel_check_true)

private theorem tile47620 : Holds test 47620 47624 :=
  @tile test 47620 4 (by kernel_check_true)

private theorem tile47624 : Holds test 47624 47628 :=
  @tile test 47624 4 (by kernel_check_true)

private theorem tile47628 : Holds test 47628 47632 :=
  @tile test 47628 4 (by kernel_check_true)

private theorem tile47632 : Holds test 47632 47636 :=
  @tile test 47632 4 (by kernel_check_true)

private theorem tile47636 : Holds test 47636 47640 :=
  @tile test 47636 4 (by kernel_check_true)

private theorem tile47640 : Holds test 47640 47644 :=
  @tile test 47640 4 (by kernel_check_true)

private theorem tile47644 : Holds test 47644 47648 :=
  @tile test 47644 4 (by kernel_check_true)

private theorem tile47648 : Holds test 47648 47652 :=
  @tile test 47648 4 (by kernel_check_true)

private theorem tile47652 : Holds test 47652 47656 :=
  @tile test 47652 4 (by kernel_check_true)

private theorem tile47656 : Holds test 47656 47660 :=
  @tile test 47656 4 (by kernel_check_true)

private theorem tile47660 : Holds test 47660 47664 :=
  @tile test 47660 4 (by kernel_check_true)

private theorem tile47664 : Holds test 47664 47668 :=
  @tile test 47664 4 (by kernel_check_true)

private theorem tile47668 : Holds test 47668 47672 :=
  @tile test 47668 4 (by kernel_check_true)

private theorem tile47672 : Holds test 47672 47676 :=
  @tile test 47672 4 (by kernel_check_true)

private theorem tile47676 : Holds test 47676 47680 :=
  @tile test 47676 4 (by kernel_check_true)

private theorem tile47680 : Holds test 47680 47684 :=
  @tile test 47680 4 (by kernel_check_true)

private theorem tile47684 : Holds test 47684 47688 :=
  @tile test 47684 4 (by kernel_check_true)

private theorem tile47688 : Holds test 47688 47692 :=
  @tile test 47688 4 (by kernel_check_true)

private theorem tile47692 : Holds test 47692 47696 :=
  @tile test 47692 4 (by kernel_check_true)

private theorem tile47696 : Holds test 47696 47700 :=
  @tile test 47696 4 (by kernel_check_true)

private theorem tile47700 : Holds test 47700 47704 :=
  @tile test 47700 4 (by kernel_check_true)

private theorem tile47704 : Holds test 47704 47708 :=
  @tile test 47704 4 (by kernel_check_true)

private theorem tile47708 : Holds test 47708 47712 :=
  @tile test 47708 4 (by kernel_check_true)

private theorem tile47712 : Holds test 47712 47716 :=
  @tile test 47712 4 (by kernel_check_true)

private theorem tile47716 : Holds test 47716 47720 :=
  @tile test 47716 4 (by kernel_check_true)

private theorem tile47720 : Holds test 47720 47724 :=
  @tile test 47720 4 (by kernel_check_true)

private theorem tile47724 : Holds test 47724 47728 :=
  @tile test 47724 4 (by kernel_check_true)

private theorem tile47728 : Holds test 47728 47732 :=
  @tile test 47728 4 (by kernel_check_true)

private theorem tile47732 : Holds test 47732 47736 :=
  @tile test 47732 4 (by kernel_check_true)

private theorem tile47736 : Holds test 47736 47740 :=
  @tile test 47736 4 (by kernel_check_true)

private theorem tile47740 : Holds test 47740 47744 :=
  @tile test 47740 4 (by kernel_check_true)

private theorem tile47744 : Holds test 47744 47748 :=
  @tile test 47744 4 (by kernel_check_true)

private theorem tile47748 : Holds test 47748 47752 :=
  @tile test 47748 4 (by kernel_check_true)

private theorem tile47752 : Holds test 47752 47756 :=
  @tile test 47752 4 (by kernel_check_true)

private theorem tile47756 : Holds test 47756 47760 :=
  @tile test 47756 4 (by kernel_check_true)

private theorem tile47760 : Holds test 47760 47764 :=
  @tile test 47760 4 (by kernel_check_true)

private theorem tile47764 : Holds test 47764 47768 :=
  @tile test 47764 4 (by kernel_check_true)

private theorem tile47768 : Holds test 47768 47772 :=
  @tile test 47768 4 (by kernel_check_true)

private theorem tile47772 : Holds test 47772 47776 :=
  @tile test 47772 4 (by kernel_check_true)

private theorem tile47776 : Holds test 47776 47780 :=
  @tile test 47776 4 (by kernel_check_true)

private theorem tile47780 : Holds test 47780 47784 :=
  @tile test 47780 4 (by kernel_check_true)

private theorem tile47784 : Holds test 47784 47788 :=
  @tile test 47784 4 (by kernel_check_true)

private theorem tile47788 : Holds test 47788 47792 :=
  @tile test 47788 4 (by kernel_check_true)

private theorem tile47792 : Holds test 47792 47796 :=
  @tile test 47792 4 (by kernel_check_true)

private theorem tile47796 : Holds test 47796 47800 :=
  @tile test 47796 4 (by kernel_check_true)

private theorem tile47800 : Holds test 47800 47804 :=
  @tile test 47800 4 (by kernel_check_true)

private theorem tile47804 : Holds test 47804 47808 :=
  @tile test 47804 4 (by kernel_check_true)

private theorem tile47808 : Holds test 47808 47812 :=
  @tile test 47808 4 (by kernel_check_true)

private theorem tile47812 : Holds test 47812 47816 :=
  @tile test 47812 4 (by kernel_check_true)

private theorem tile47816 : Holds test 47816 47820 :=
  @tile test 47816 4 (by kernel_check_true)

private theorem tile47820 : Holds test 47820 47824 :=
  @tile test 47820 4 (by kernel_check_true)

private theorem tile47824 : Holds test 47824 47828 :=
  @tile test 47824 4 (by kernel_check_true)

private theorem tile47828 : Holds test 47828 47832 :=
  @tile test 47828 4 (by kernel_check_true)

private theorem tile47832 : Holds test 47832 47836 :=
  @tile test 47832 4 (by kernel_check_true)

private theorem tile47836 : Holds test 47836 47840 :=
  @tile test 47836 4 (by kernel_check_true)

private theorem tile47840 : Holds test 47840 47844 :=
  @tile test 47840 4 (by kernel_check_true)

private theorem tile47844 : Holds test 47844 47848 :=
  @tile test 47844 4 (by kernel_check_true)

private theorem tile47848 : Holds test 47848 47852 :=
  @tile test 47848 4 (by kernel_check_true)

private theorem tile47852 : Holds test 47852 47856 :=
  @tile test 47852 4 (by kernel_check_true)

private theorem tile47856 : Holds test 47856 47860 :=
  @tile test 47856 4 (by kernel_check_true)

private theorem tile47860 : Holds test 47860 47864 :=
  @tile test 47860 4 (by kernel_check_true)

private theorem tile47864 : Holds test 47864 47868 :=
  @tile test 47864 4 (by kernel_check_true)

private theorem tile47868 : Holds test 47868 47872 :=
  @tile test 47868 4 (by kernel_check_true)

theorem rows47616 : Holds test 47616 47872 :=
  (join (join (join (join (join (join tile47616 tile47620) (join tile47624 tile47628)) (join (join tile47632 tile47636) (join tile47640 tile47644))) (join (join (join tile47648 tile47652) (join tile47656 tile47660)) (join (join tile47664 tile47668) (join tile47672 tile47676)))) (join (join (join (join tile47680 tile47684) (join tile47688 tile47692)) (join (join tile47696 tile47700) (join tile47704 tile47708))) (join (join (join tile47712 tile47716) (join tile47720 tile47724)) (join (join tile47728 tile47732) (join tile47736 tile47740))))) (join (join (join (join (join tile47744 tile47748) (join tile47752 tile47756)) (join (join tile47760 tile47764) (join tile47768 tile47772))) (join (join (join tile47776 tile47780) (join tile47784 tile47788)) (join (join tile47792 tile47796) (join tile47800 tile47804)))) (join (join (join (join tile47808 tile47812) (join tile47816 tile47820)) (join (join tile47824 tile47828) (join tile47832 tile47836))) (join (join (join tile47840 tile47844) (join tile47848 tile47852)) (join (join tile47856 tile47860) (join tile47864 tile47868))))))

end Levine.RankThreeLowModel
