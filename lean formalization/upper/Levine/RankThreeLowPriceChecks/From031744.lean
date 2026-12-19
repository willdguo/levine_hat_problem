import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile31744 : Holds test 31744 31748 :=
  @tile test 31744 4 (by kernel_check_true)

private theorem tile31748 : Holds test 31748 31752 :=
  @tile test 31748 4 (by kernel_check_true)

private theorem tile31752 : Holds test 31752 31756 :=
  @tile test 31752 4 (by kernel_check_true)

private theorem tile31756 : Holds test 31756 31760 :=
  @tile test 31756 4 (by kernel_check_true)

private theorem tile31760 : Holds test 31760 31764 :=
  @tile test 31760 4 (by kernel_check_true)

private theorem tile31764 : Holds test 31764 31768 :=
  @tile test 31764 4 (by kernel_check_true)

private theorem tile31768 : Holds test 31768 31772 :=
  @tile test 31768 4 (by kernel_check_true)

private theorem tile31772 : Holds test 31772 31776 :=
  @tile test 31772 4 (by kernel_check_true)

private theorem tile31776 : Holds test 31776 31780 :=
  @tile test 31776 4 (by kernel_check_true)

private theorem tile31780 : Holds test 31780 31784 :=
  @tile test 31780 4 (by kernel_check_true)

private theorem tile31784 : Holds test 31784 31788 :=
  @tile test 31784 4 (by kernel_check_true)

private theorem tile31788 : Holds test 31788 31792 :=
  @tile test 31788 4 (by kernel_check_true)

private theorem tile31792 : Holds test 31792 31796 :=
  @tile test 31792 4 (by kernel_check_true)

private theorem tile31796 : Holds test 31796 31800 :=
  @tile test 31796 4 (by kernel_check_true)

private theorem tile31800 : Holds test 31800 31804 :=
  @tile test 31800 4 (by kernel_check_true)

private theorem tile31804 : Holds test 31804 31808 :=
  @tile test 31804 4 (by kernel_check_true)

private theorem tile31808 : Holds test 31808 31812 :=
  @tile test 31808 4 (by kernel_check_true)

private theorem tile31812 : Holds test 31812 31816 :=
  @tile test 31812 4 (by kernel_check_true)

private theorem tile31816 : Holds test 31816 31820 :=
  @tile test 31816 4 (by kernel_check_true)

private theorem tile31820 : Holds test 31820 31824 :=
  @tile test 31820 4 (by kernel_check_true)

private theorem tile31824 : Holds test 31824 31828 :=
  @tile test 31824 4 (by kernel_check_true)

private theorem tile31828 : Holds test 31828 31832 :=
  @tile test 31828 4 (by kernel_check_true)

private theorem tile31832 : Holds test 31832 31836 :=
  @tile test 31832 4 (by kernel_check_true)

private theorem tile31836 : Holds test 31836 31840 :=
  @tile test 31836 4 (by kernel_check_true)

private theorem tile31840 : Holds test 31840 31844 :=
  @tile test 31840 4 (by kernel_check_true)

private theorem tile31844 : Holds test 31844 31848 :=
  @tile test 31844 4 (by kernel_check_true)

private theorem tile31848 : Holds test 31848 31852 :=
  @tile test 31848 4 (by kernel_check_true)

private theorem tile31852 : Holds test 31852 31856 :=
  @tile test 31852 4 (by kernel_check_true)

private theorem tile31856 : Holds test 31856 31860 :=
  @tile test 31856 4 (by kernel_check_true)

private theorem tile31860 : Holds test 31860 31864 :=
  @tile test 31860 4 (by kernel_check_true)

private theorem tile31864 : Holds test 31864 31868 :=
  @tile test 31864 4 (by kernel_check_true)

private theorem tile31868 : Holds test 31868 31872 :=
  @tile test 31868 4 (by kernel_check_true)

private theorem tile31872 : Holds test 31872 31876 :=
  @tile test 31872 4 (by kernel_check_true)

private theorem tile31876 : Holds test 31876 31880 :=
  @tile test 31876 4 (by kernel_check_true)

private theorem tile31880 : Holds test 31880 31884 :=
  @tile test 31880 4 (by kernel_check_true)

private theorem tile31884 : Holds test 31884 31888 :=
  @tile test 31884 4 (by kernel_check_true)

private theorem tile31888 : Holds test 31888 31892 :=
  @tile test 31888 4 (by kernel_check_true)

private theorem tile31892 : Holds test 31892 31896 :=
  @tile test 31892 4 (by kernel_check_true)

private theorem tile31896 : Holds test 31896 31900 :=
  @tile test 31896 4 (by kernel_check_true)

private theorem tile31900 : Holds test 31900 31904 :=
  @tile test 31900 4 (by kernel_check_true)

private theorem tile31904 : Holds test 31904 31908 :=
  @tile test 31904 4 (by kernel_check_true)

private theorem tile31908 : Holds test 31908 31912 :=
  @tile test 31908 4 (by kernel_check_true)

private theorem tile31912 : Holds test 31912 31916 :=
  @tile test 31912 4 (by kernel_check_true)

private theorem tile31916 : Holds test 31916 31920 :=
  @tile test 31916 4 (by kernel_check_true)

private theorem tile31920 : Holds test 31920 31924 :=
  @tile test 31920 4 (by kernel_check_true)

private theorem tile31924 : Holds test 31924 31928 :=
  @tile test 31924 4 (by kernel_check_true)

private theorem tile31928 : Holds test 31928 31932 :=
  @tile test 31928 4 (by kernel_check_true)

private theorem tile31932 : Holds test 31932 31936 :=
  @tile test 31932 4 (by kernel_check_true)

private theorem tile31936 : Holds test 31936 31940 :=
  @tile test 31936 4 (by kernel_check_true)

private theorem tile31940 : Holds test 31940 31944 :=
  @tile test 31940 4 (by kernel_check_true)

private theorem tile31944 : Holds test 31944 31948 :=
  @tile test 31944 4 (by kernel_check_true)

private theorem tile31948 : Holds test 31948 31952 :=
  @tile test 31948 4 (by kernel_check_true)

private theorem tile31952 : Holds test 31952 31956 :=
  @tile test 31952 4 (by kernel_check_true)

private theorem tile31956 : Holds test 31956 31960 :=
  @tile test 31956 4 (by kernel_check_true)

private theorem tile31960 : Holds test 31960 31964 :=
  @tile test 31960 4 (by kernel_check_true)

private theorem tile31964 : Holds test 31964 31968 :=
  @tile test 31964 4 (by kernel_check_true)

private theorem tile31968 : Holds test 31968 31972 :=
  @tile test 31968 4 (by kernel_check_true)

private theorem tile31972 : Holds test 31972 31976 :=
  @tile test 31972 4 (by kernel_check_true)

private theorem tile31976 : Holds test 31976 31980 :=
  @tile test 31976 4 (by kernel_check_true)

private theorem tile31980 : Holds test 31980 31984 :=
  @tile test 31980 4 (by kernel_check_true)

private theorem tile31984 : Holds test 31984 31988 :=
  @tile test 31984 4 (by kernel_check_true)

private theorem tile31988 : Holds test 31988 31992 :=
  @tile test 31988 4 (by kernel_check_true)

private theorem tile31992 : Holds test 31992 31996 :=
  @tile test 31992 4 (by kernel_check_true)

private theorem tile31996 : Holds test 31996 32000 :=
  @tile test 31996 4 (by kernel_check_true)

theorem rows31744 : Holds test 31744 32000 :=
  (join (join (join (join (join (join tile31744 tile31748) (join tile31752 tile31756)) (join (join tile31760 tile31764) (join tile31768 tile31772))) (join (join (join tile31776 tile31780) (join tile31784 tile31788)) (join (join tile31792 tile31796) (join tile31800 tile31804)))) (join (join (join (join tile31808 tile31812) (join tile31816 tile31820)) (join (join tile31824 tile31828) (join tile31832 tile31836))) (join (join (join tile31840 tile31844) (join tile31848 tile31852)) (join (join tile31856 tile31860) (join tile31864 tile31868))))) (join (join (join (join (join tile31872 tile31876) (join tile31880 tile31884)) (join (join tile31888 tile31892) (join tile31896 tile31900))) (join (join (join tile31904 tile31908) (join tile31912 tile31916)) (join (join tile31920 tile31924) (join tile31928 tile31932)))) (join (join (join (join tile31936 tile31940) (join tile31944 tile31948)) (join (join tile31952 tile31956) (join tile31960 tile31964))) (join (join (join tile31968 tile31972) (join tile31976 tile31980)) (join (join tile31984 tile31988) (join tile31992 tile31996))))))

end Levine.RankThreeLowModel
