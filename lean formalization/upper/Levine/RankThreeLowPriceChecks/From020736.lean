import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile20736 : Holds test 20736 20740 :=
  @tile test 20736 4 (by kernel_check_true)

private theorem tile20740 : Holds test 20740 20744 :=
  @tile test 20740 4 (by kernel_check_true)

private theorem tile20744 : Holds test 20744 20748 :=
  @tile test 20744 4 (by kernel_check_true)

private theorem tile20748 : Holds test 20748 20752 :=
  @tile test 20748 4 (by kernel_check_true)

private theorem tile20752 : Holds test 20752 20756 :=
  @tile test 20752 4 (by kernel_check_true)

private theorem tile20756 : Holds test 20756 20760 :=
  @tile test 20756 4 (by kernel_check_true)

private theorem tile20760 : Holds test 20760 20764 :=
  @tile test 20760 4 (by kernel_check_true)

private theorem tile20764 : Holds test 20764 20768 :=
  @tile test 20764 4 (by kernel_check_true)

private theorem tile20768 : Holds test 20768 20772 :=
  @tile test 20768 4 (by kernel_check_true)

private theorem tile20772 : Holds test 20772 20776 :=
  @tile test 20772 4 (by kernel_check_true)

private theorem tile20776 : Holds test 20776 20780 :=
  @tile test 20776 4 (by kernel_check_true)

private theorem tile20780 : Holds test 20780 20784 :=
  @tile test 20780 4 (by kernel_check_true)

private theorem tile20784 : Holds test 20784 20788 :=
  @tile test 20784 4 (by kernel_check_true)

private theorem tile20788 : Holds test 20788 20792 :=
  @tile test 20788 4 (by kernel_check_true)

private theorem tile20792 : Holds test 20792 20796 :=
  @tile test 20792 4 (by kernel_check_true)

private theorem tile20796 : Holds test 20796 20800 :=
  @tile test 20796 4 (by kernel_check_true)

private theorem tile20800 : Holds test 20800 20804 :=
  @tile test 20800 4 (by kernel_check_true)

private theorem tile20804 : Holds test 20804 20808 :=
  @tile test 20804 4 (by kernel_check_true)

private theorem tile20808 : Holds test 20808 20812 :=
  @tile test 20808 4 (by kernel_check_true)

private theorem tile20812 : Holds test 20812 20816 :=
  @tile test 20812 4 (by kernel_check_true)

private theorem tile20816 : Holds test 20816 20820 :=
  @tile test 20816 4 (by kernel_check_true)

private theorem tile20820 : Holds test 20820 20824 :=
  @tile test 20820 4 (by kernel_check_true)

private theorem tile20824 : Holds test 20824 20828 :=
  @tile test 20824 4 (by kernel_check_true)

private theorem tile20828 : Holds test 20828 20832 :=
  @tile test 20828 4 (by kernel_check_true)

private theorem tile20832 : Holds test 20832 20836 :=
  @tile test 20832 4 (by kernel_check_true)

private theorem tile20836 : Holds test 20836 20840 :=
  @tile test 20836 4 (by kernel_check_true)

private theorem tile20840 : Holds test 20840 20844 :=
  @tile test 20840 4 (by kernel_check_true)

private theorem tile20844 : Holds test 20844 20848 :=
  @tile test 20844 4 (by kernel_check_true)

private theorem tile20848 : Holds test 20848 20852 :=
  @tile test 20848 4 (by kernel_check_true)

private theorem tile20852 : Holds test 20852 20856 :=
  @tile test 20852 4 (by kernel_check_true)

private theorem tile20856 : Holds test 20856 20860 :=
  @tile test 20856 4 (by kernel_check_true)

private theorem tile20860 : Holds test 20860 20864 :=
  @tile test 20860 4 (by kernel_check_true)

private theorem tile20864 : Holds test 20864 20868 :=
  @tile test 20864 4 (by kernel_check_true)

private theorem tile20868 : Holds test 20868 20872 :=
  @tile test 20868 4 (by kernel_check_true)

private theorem tile20872 : Holds test 20872 20876 :=
  @tile test 20872 4 (by kernel_check_true)

private theorem tile20876 : Holds test 20876 20880 :=
  @tile test 20876 4 (by kernel_check_true)

private theorem tile20880 : Holds test 20880 20884 :=
  @tile test 20880 4 (by kernel_check_true)

private theorem tile20884 : Holds test 20884 20888 :=
  @tile test 20884 4 (by kernel_check_true)

private theorem tile20888 : Holds test 20888 20892 :=
  @tile test 20888 4 (by kernel_check_true)

private theorem tile20892 : Holds test 20892 20896 :=
  @tile test 20892 4 (by kernel_check_true)

private theorem tile20896 : Holds test 20896 20900 :=
  @tile test 20896 4 (by kernel_check_true)

private theorem tile20900 : Holds test 20900 20904 :=
  @tile test 20900 4 (by kernel_check_true)

private theorem tile20904 : Holds test 20904 20908 :=
  @tile test 20904 4 (by kernel_check_true)

private theorem tile20908 : Holds test 20908 20912 :=
  @tile test 20908 4 (by kernel_check_true)

private theorem tile20912 : Holds test 20912 20916 :=
  @tile test 20912 4 (by kernel_check_true)

private theorem tile20916 : Holds test 20916 20920 :=
  @tile test 20916 4 (by kernel_check_true)

private theorem tile20920 : Holds test 20920 20924 :=
  @tile test 20920 4 (by kernel_check_true)

private theorem tile20924 : Holds test 20924 20928 :=
  @tile test 20924 4 (by kernel_check_true)

private theorem tile20928 : Holds test 20928 20932 :=
  @tile test 20928 4 (by kernel_check_true)

private theorem tile20932 : Holds test 20932 20936 :=
  @tile test 20932 4 (by kernel_check_true)

private theorem tile20936 : Holds test 20936 20940 :=
  @tile test 20936 4 (by kernel_check_true)

private theorem tile20940 : Holds test 20940 20944 :=
  @tile test 20940 4 (by kernel_check_true)

private theorem tile20944 : Holds test 20944 20948 :=
  @tile test 20944 4 (by kernel_check_true)

private theorem tile20948 : Holds test 20948 20952 :=
  @tile test 20948 4 (by kernel_check_true)

private theorem tile20952 : Holds test 20952 20956 :=
  @tile test 20952 4 (by kernel_check_true)

private theorem tile20956 : Holds test 20956 20960 :=
  @tile test 20956 4 (by kernel_check_true)

private theorem tile20960 : Holds test 20960 20964 :=
  @tile test 20960 4 (by kernel_check_true)

private theorem tile20964 : Holds test 20964 20968 :=
  @tile test 20964 4 (by kernel_check_true)

private theorem tile20968 : Holds test 20968 20972 :=
  @tile test 20968 4 (by kernel_check_true)

private theorem tile20972 : Holds test 20972 20976 :=
  @tile test 20972 4 (by kernel_check_true)

private theorem tile20976 : Holds test 20976 20980 :=
  @tile test 20976 4 (by kernel_check_true)

private theorem tile20980 : Holds test 20980 20984 :=
  @tile test 20980 4 (by kernel_check_true)

private theorem tile20984 : Holds test 20984 20988 :=
  @tile test 20984 4 (by kernel_check_true)

private theorem tile20988 : Holds test 20988 20992 :=
  @tile test 20988 4 (by kernel_check_true)

theorem rows20736 : Holds test 20736 20992 :=
  (join (join (join (join (join (join tile20736 tile20740) (join tile20744 tile20748)) (join (join tile20752 tile20756) (join tile20760 tile20764))) (join (join (join tile20768 tile20772) (join tile20776 tile20780)) (join (join tile20784 tile20788) (join tile20792 tile20796)))) (join (join (join (join tile20800 tile20804) (join tile20808 tile20812)) (join (join tile20816 tile20820) (join tile20824 tile20828))) (join (join (join tile20832 tile20836) (join tile20840 tile20844)) (join (join tile20848 tile20852) (join tile20856 tile20860))))) (join (join (join (join (join tile20864 tile20868) (join tile20872 tile20876)) (join (join tile20880 tile20884) (join tile20888 tile20892))) (join (join (join tile20896 tile20900) (join tile20904 tile20908)) (join (join tile20912 tile20916) (join tile20920 tile20924)))) (join (join (join (join tile20928 tile20932) (join tile20936 tile20940)) (join (join tile20944 tile20948) (join tile20952 tile20956))) (join (join (join tile20960 tile20964) (join tile20968 tile20972)) (join (join tile20976 tile20980) (join tile20984 tile20988))))))

end Levine.RankThreeLowModel
