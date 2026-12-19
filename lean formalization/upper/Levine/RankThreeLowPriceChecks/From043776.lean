import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile43776 : Holds test 43776 43780 :=
  @tile test 43776 4 (by kernel_check_true)

private theorem tile43780 : Holds test 43780 43784 :=
  @tile test 43780 4 (by kernel_check_true)

private theorem tile43784 : Holds test 43784 43788 :=
  @tile test 43784 4 (by kernel_check_true)

private theorem tile43788 : Holds test 43788 43792 :=
  @tile test 43788 4 (by kernel_check_true)

private theorem tile43792 : Holds test 43792 43796 :=
  @tile test 43792 4 (by kernel_check_true)

private theorem tile43796 : Holds test 43796 43800 :=
  @tile test 43796 4 (by kernel_check_true)

private theorem tile43800 : Holds test 43800 43804 :=
  @tile test 43800 4 (by kernel_check_true)

private theorem tile43804 : Holds test 43804 43808 :=
  @tile test 43804 4 (by kernel_check_true)

private theorem tile43808 : Holds test 43808 43812 :=
  @tile test 43808 4 (by kernel_check_true)

private theorem tile43812 : Holds test 43812 43816 :=
  @tile test 43812 4 (by kernel_check_true)

private theorem tile43816 : Holds test 43816 43820 :=
  @tile test 43816 4 (by kernel_check_true)

private theorem tile43820 : Holds test 43820 43824 :=
  @tile test 43820 4 (by kernel_check_true)

private theorem tile43824 : Holds test 43824 43828 :=
  @tile test 43824 4 (by kernel_check_true)

private theorem tile43828 : Holds test 43828 43832 :=
  @tile test 43828 4 (by kernel_check_true)

private theorem tile43832 : Holds test 43832 43836 :=
  @tile test 43832 4 (by kernel_check_true)

private theorem tile43836 : Holds test 43836 43840 :=
  @tile test 43836 4 (by kernel_check_true)

private theorem tile43840 : Holds test 43840 43844 :=
  @tile test 43840 4 (by kernel_check_true)

private theorem tile43844 : Holds test 43844 43848 :=
  @tile test 43844 4 (by kernel_check_true)

private theorem tile43848 : Holds test 43848 43852 :=
  @tile test 43848 4 (by kernel_check_true)

private theorem tile43852 : Holds test 43852 43856 :=
  @tile test 43852 4 (by kernel_check_true)

private theorem tile43856 : Holds test 43856 43860 :=
  @tile test 43856 4 (by kernel_check_true)

private theorem tile43860 : Holds test 43860 43864 :=
  @tile test 43860 4 (by kernel_check_true)

private theorem tile43864 : Holds test 43864 43868 :=
  @tile test 43864 4 (by kernel_check_true)

private theorem tile43868 : Holds test 43868 43872 :=
  @tile test 43868 4 (by kernel_check_true)

private theorem tile43872 : Holds test 43872 43876 :=
  @tile test 43872 4 (by kernel_check_true)

private theorem tile43876 : Holds test 43876 43880 :=
  @tile test 43876 4 (by kernel_check_true)

private theorem tile43880 : Holds test 43880 43884 :=
  @tile test 43880 4 (by kernel_check_true)

private theorem tile43884 : Holds test 43884 43888 :=
  @tile test 43884 4 (by kernel_check_true)

private theorem tile43888 : Holds test 43888 43892 :=
  @tile test 43888 4 (by kernel_check_true)

private theorem tile43892 : Holds test 43892 43896 :=
  @tile test 43892 4 (by kernel_check_true)

private theorem tile43896 : Holds test 43896 43900 :=
  @tile test 43896 4 (by kernel_check_true)

private theorem tile43900 : Holds test 43900 43904 :=
  @tile test 43900 4 (by kernel_check_true)

private theorem tile43904 : Holds test 43904 43908 :=
  @tile test 43904 4 (by kernel_check_true)

private theorem tile43908 : Holds test 43908 43912 :=
  @tile test 43908 4 (by kernel_check_true)

private theorem tile43912 : Holds test 43912 43916 :=
  @tile test 43912 4 (by kernel_check_true)

private theorem tile43916 : Holds test 43916 43920 :=
  @tile test 43916 4 (by kernel_check_true)

private theorem tile43920 : Holds test 43920 43924 :=
  @tile test 43920 4 (by kernel_check_true)

private theorem tile43924 : Holds test 43924 43928 :=
  @tile test 43924 4 (by kernel_check_true)

private theorem tile43928 : Holds test 43928 43932 :=
  @tile test 43928 4 (by kernel_check_true)

private theorem tile43932 : Holds test 43932 43936 :=
  @tile test 43932 4 (by kernel_check_true)

private theorem tile43936 : Holds test 43936 43940 :=
  @tile test 43936 4 (by kernel_check_true)

private theorem tile43940 : Holds test 43940 43944 :=
  @tile test 43940 4 (by kernel_check_true)

private theorem tile43944 : Holds test 43944 43948 :=
  @tile test 43944 4 (by kernel_check_true)

private theorem tile43948 : Holds test 43948 43952 :=
  @tile test 43948 4 (by kernel_check_true)

private theorem tile43952 : Holds test 43952 43956 :=
  @tile test 43952 4 (by kernel_check_true)

private theorem tile43956 : Holds test 43956 43960 :=
  @tile test 43956 4 (by kernel_check_true)

private theorem tile43960 : Holds test 43960 43964 :=
  @tile test 43960 4 (by kernel_check_true)

private theorem tile43964 : Holds test 43964 43968 :=
  @tile test 43964 4 (by kernel_check_true)

private theorem tile43968 : Holds test 43968 43972 :=
  @tile test 43968 4 (by kernel_check_true)

private theorem tile43972 : Holds test 43972 43976 :=
  @tile test 43972 4 (by kernel_check_true)

private theorem tile43976 : Holds test 43976 43980 :=
  @tile test 43976 4 (by kernel_check_true)

private theorem tile43980 : Holds test 43980 43984 :=
  @tile test 43980 4 (by kernel_check_true)

private theorem tile43984 : Holds test 43984 43988 :=
  @tile test 43984 4 (by kernel_check_true)

private theorem tile43988 : Holds test 43988 43992 :=
  @tile test 43988 4 (by kernel_check_true)

private theorem tile43992 : Holds test 43992 43996 :=
  @tile test 43992 4 (by kernel_check_true)

private theorem tile43996 : Holds test 43996 44000 :=
  @tile test 43996 4 (by kernel_check_true)

private theorem tile44000 : Holds test 44000 44004 :=
  @tile test 44000 4 (by kernel_check_true)

private theorem tile44004 : Holds test 44004 44008 :=
  @tile test 44004 4 (by kernel_check_true)

private theorem tile44008 : Holds test 44008 44012 :=
  @tile test 44008 4 (by kernel_check_true)

private theorem tile44012 : Holds test 44012 44016 :=
  @tile test 44012 4 (by kernel_check_true)

private theorem tile44016 : Holds test 44016 44020 :=
  @tile test 44016 4 (by kernel_check_true)

private theorem tile44020 : Holds test 44020 44024 :=
  @tile test 44020 4 (by kernel_check_true)

private theorem tile44024 : Holds test 44024 44028 :=
  @tile test 44024 4 (by kernel_check_true)

private theorem tile44028 : Holds test 44028 44032 :=
  @tile test 44028 4 (by kernel_check_true)

theorem rows43776 : Holds test 43776 44032 :=
  (join (join (join (join (join (join tile43776 tile43780) (join tile43784 tile43788)) (join (join tile43792 tile43796) (join tile43800 tile43804))) (join (join (join tile43808 tile43812) (join tile43816 tile43820)) (join (join tile43824 tile43828) (join tile43832 tile43836)))) (join (join (join (join tile43840 tile43844) (join tile43848 tile43852)) (join (join tile43856 tile43860) (join tile43864 tile43868))) (join (join (join tile43872 tile43876) (join tile43880 tile43884)) (join (join tile43888 tile43892) (join tile43896 tile43900))))) (join (join (join (join (join tile43904 tile43908) (join tile43912 tile43916)) (join (join tile43920 tile43924) (join tile43928 tile43932))) (join (join (join tile43936 tile43940) (join tile43944 tile43948)) (join (join tile43952 tile43956) (join tile43960 tile43964)))) (join (join (join (join tile43968 tile43972) (join tile43976 tile43980)) (join (join tile43984 tile43988) (join tile43992 tile43996))) (join (join (join tile44000 tile44004) (join tile44008 tile44012)) (join (join tile44016 tile44020) (join tile44024 tile44028))))))

end Levine.RankThreeLowModel
