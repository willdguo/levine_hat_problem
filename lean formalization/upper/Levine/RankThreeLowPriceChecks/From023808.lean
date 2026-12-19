import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile23808 : Holds test 23808 23812 :=
  @tile test 23808 4 (by kernel_check_true)

private theorem tile23812 : Holds test 23812 23816 :=
  @tile test 23812 4 (by kernel_check_true)

private theorem tile23816 : Holds test 23816 23820 :=
  @tile test 23816 4 (by kernel_check_true)

private theorem tile23820 : Holds test 23820 23824 :=
  @tile test 23820 4 (by kernel_check_true)

private theorem tile23824 : Holds test 23824 23828 :=
  @tile test 23824 4 (by kernel_check_true)

private theorem tile23828 : Holds test 23828 23832 :=
  @tile test 23828 4 (by kernel_check_true)

private theorem tile23832 : Holds test 23832 23836 :=
  @tile test 23832 4 (by kernel_check_true)

private theorem tile23836 : Holds test 23836 23840 :=
  @tile test 23836 4 (by kernel_check_true)

private theorem tile23840 : Holds test 23840 23844 :=
  @tile test 23840 4 (by kernel_check_true)

private theorem tile23844 : Holds test 23844 23848 :=
  @tile test 23844 4 (by kernel_check_true)

private theorem tile23848 : Holds test 23848 23852 :=
  @tile test 23848 4 (by kernel_check_true)

private theorem tile23852 : Holds test 23852 23856 :=
  @tile test 23852 4 (by kernel_check_true)

private theorem tile23856 : Holds test 23856 23860 :=
  @tile test 23856 4 (by kernel_check_true)

private theorem tile23860 : Holds test 23860 23864 :=
  @tile test 23860 4 (by kernel_check_true)

private theorem tile23864 : Holds test 23864 23868 :=
  @tile test 23864 4 (by kernel_check_true)

private theorem tile23868 : Holds test 23868 23872 :=
  @tile test 23868 4 (by kernel_check_true)

private theorem tile23872 : Holds test 23872 23876 :=
  @tile test 23872 4 (by kernel_check_true)

private theorem tile23876 : Holds test 23876 23880 :=
  @tile test 23876 4 (by kernel_check_true)

private theorem tile23880 : Holds test 23880 23884 :=
  @tile test 23880 4 (by kernel_check_true)

private theorem tile23884 : Holds test 23884 23888 :=
  @tile test 23884 4 (by kernel_check_true)

private theorem tile23888 : Holds test 23888 23892 :=
  @tile test 23888 4 (by kernel_check_true)

private theorem tile23892 : Holds test 23892 23896 :=
  @tile test 23892 4 (by kernel_check_true)

private theorem tile23896 : Holds test 23896 23900 :=
  @tile test 23896 4 (by kernel_check_true)

private theorem tile23900 : Holds test 23900 23904 :=
  @tile test 23900 4 (by kernel_check_true)

private theorem tile23904 : Holds test 23904 23908 :=
  @tile test 23904 4 (by kernel_check_true)

private theorem tile23908 : Holds test 23908 23912 :=
  @tile test 23908 4 (by kernel_check_true)

private theorem tile23912 : Holds test 23912 23916 :=
  @tile test 23912 4 (by kernel_check_true)

private theorem tile23916 : Holds test 23916 23920 :=
  @tile test 23916 4 (by kernel_check_true)

private theorem tile23920 : Holds test 23920 23924 :=
  @tile test 23920 4 (by kernel_check_true)

private theorem tile23924 : Holds test 23924 23928 :=
  @tile test 23924 4 (by kernel_check_true)

private theorem tile23928 : Holds test 23928 23932 :=
  @tile test 23928 4 (by kernel_check_true)

private theorem tile23932 : Holds test 23932 23936 :=
  @tile test 23932 4 (by kernel_check_true)

private theorem tile23936 : Holds test 23936 23940 :=
  @tile test 23936 4 (by kernel_check_true)

private theorem tile23940 : Holds test 23940 23944 :=
  @tile test 23940 4 (by kernel_check_true)

private theorem tile23944 : Holds test 23944 23948 :=
  @tile test 23944 4 (by kernel_check_true)

private theorem tile23948 : Holds test 23948 23952 :=
  @tile test 23948 4 (by kernel_check_true)

private theorem tile23952 : Holds test 23952 23956 :=
  @tile test 23952 4 (by kernel_check_true)

private theorem tile23956 : Holds test 23956 23960 :=
  @tile test 23956 4 (by kernel_check_true)

private theorem tile23960 : Holds test 23960 23964 :=
  @tile test 23960 4 (by kernel_check_true)

private theorem tile23964 : Holds test 23964 23968 :=
  @tile test 23964 4 (by kernel_check_true)

private theorem tile23968 : Holds test 23968 23972 :=
  @tile test 23968 4 (by kernel_check_true)

private theorem tile23972 : Holds test 23972 23976 :=
  @tile test 23972 4 (by kernel_check_true)

private theorem tile23976 : Holds test 23976 23980 :=
  @tile test 23976 4 (by kernel_check_true)

private theorem tile23980 : Holds test 23980 23984 :=
  @tile test 23980 4 (by kernel_check_true)

private theorem tile23984 : Holds test 23984 23988 :=
  @tile test 23984 4 (by kernel_check_true)

private theorem tile23988 : Holds test 23988 23992 :=
  @tile test 23988 4 (by kernel_check_true)

private theorem tile23992 : Holds test 23992 23996 :=
  @tile test 23992 4 (by kernel_check_true)

private theorem tile23996 : Holds test 23996 24000 :=
  @tile test 23996 4 (by kernel_check_true)

private theorem tile24000 : Holds test 24000 24004 :=
  @tile test 24000 4 (by kernel_check_true)

private theorem tile24004 : Holds test 24004 24008 :=
  @tile test 24004 4 (by kernel_check_true)

private theorem tile24008 : Holds test 24008 24012 :=
  @tile test 24008 4 (by kernel_check_true)

private theorem tile24012 : Holds test 24012 24016 :=
  @tile test 24012 4 (by kernel_check_true)

private theorem tile24016 : Holds test 24016 24020 :=
  @tile test 24016 4 (by kernel_check_true)

private theorem tile24020 : Holds test 24020 24024 :=
  @tile test 24020 4 (by kernel_check_true)

private theorem tile24024 : Holds test 24024 24028 :=
  @tile test 24024 4 (by kernel_check_true)

private theorem tile24028 : Holds test 24028 24032 :=
  @tile test 24028 4 (by kernel_check_true)

private theorem tile24032 : Holds test 24032 24036 :=
  @tile test 24032 4 (by kernel_check_true)

private theorem tile24036 : Holds test 24036 24040 :=
  @tile test 24036 4 (by kernel_check_true)

private theorem tile24040 : Holds test 24040 24044 :=
  @tile test 24040 4 (by kernel_check_true)

private theorem tile24044 : Holds test 24044 24048 :=
  @tile test 24044 4 (by kernel_check_true)

private theorem tile24048 : Holds test 24048 24052 :=
  @tile test 24048 4 (by kernel_check_true)

private theorem tile24052 : Holds test 24052 24056 :=
  @tile test 24052 4 (by kernel_check_true)

private theorem tile24056 : Holds test 24056 24060 :=
  @tile test 24056 4 (by kernel_check_true)

private theorem tile24060 : Holds test 24060 24064 :=
  @tile test 24060 4 (by kernel_check_true)

theorem rows23808 : Holds test 23808 24064 :=
  (join (join (join (join (join (join tile23808 tile23812) (join tile23816 tile23820)) (join (join tile23824 tile23828) (join tile23832 tile23836))) (join (join (join tile23840 tile23844) (join tile23848 tile23852)) (join (join tile23856 tile23860) (join tile23864 tile23868)))) (join (join (join (join tile23872 tile23876) (join tile23880 tile23884)) (join (join tile23888 tile23892) (join tile23896 tile23900))) (join (join (join tile23904 tile23908) (join tile23912 tile23916)) (join (join tile23920 tile23924) (join tile23928 tile23932))))) (join (join (join (join (join tile23936 tile23940) (join tile23944 tile23948)) (join (join tile23952 tile23956) (join tile23960 tile23964))) (join (join (join tile23968 tile23972) (join tile23976 tile23980)) (join (join tile23984 tile23988) (join tile23992 tile23996)))) (join (join (join (join tile24000 tile24004) (join tile24008 tile24012)) (join (join tile24016 tile24020) (join tile24024 tile24028))) (join (join (join tile24032 tile24036) (join tile24040 tile24044)) (join (join tile24048 tile24052) (join tile24056 tile24060))))))

end Levine.RankThreeLowModel
