import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile46848 : Holds test 46848 46852 :=
  @tile test 46848 4 (by kernel_check_true)

private theorem tile46852 : Holds test 46852 46856 :=
  @tile test 46852 4 (by kernel_check_true)

private theorem tile46856 : Holds test 46856 46860 :=
  @tile test 46856 4 (by kernel_check_true)

private theorem tile46860 : Holds test 46860 46864 :=
  @tile test 46860 4 (by kernel_check_true)

private theorem tile46864 : Holds test 46864 46868 :=
  @tile test 46864 4 (by kernel_check_true)

private theorem tile46868 : Holds test 46868 46872 :=
  @tile test 46868 4 (by kernel_check_true)

private theorem tile46872 : Holds test 46872 46876 :=
  @tile test 46872 4 (by kernel_check_true)

private theorem tile46876 : Holds test 46876 46880 :=
  @tile test 46876 4 (by kernel_check_true)

private theorem tile46880 : Holds test 46880 46884 :=
  @tile test 46880 4 (by kernel_check_true)

private theorem tile46884 : Holds test 46884 46888 :=
  @tile test 46884 4 (by kernel_check_true)

private theorem tile46888 : Holds test 46888 46892 :=
  @tile test 46888 4 (by kernel_check_true)

private theorem tile46892 : Holds test 46892 46896 :=
  @tile test 46892 4 (by kernel_check_true)

private theorem tile46896 : Holds test 46896 46900 :=
  @tile test 46896 4 (by kernel_check_true)

private theorem tile46900 : Holds test 46900 46904 :=
  @tile test 46900 4 (by kernel_check_true)

private theorem tile46904 : Holds test 46904 46908 :=
  @tile test 46904 4 (by kernel_check_true)

private theorem tile46908 : Holds test 46908 46912 :=
  @tile test 46908 4 (by kernel_check_true)

private theorem tile46912 : Holds test 46912 46916 :=
  @tile test 46912 4 (by kernel_check_true)

private theorem tile46916 : Holds test 46916 46920 :=
  @tile test 46916 4 (by kernel_check_true)

private theorem tile46920 : Holds test 46920 46924 :=
  @tile test 46920 4 (by kernel_check_true)

private theorem tile46924 : Holds test 46924 46928 :=
  @tile test 46924 4 (by kernel_check_true)

private theorem tile46928 : Holds test 46928 46932 :=
  @tile test 46928 4 (by kernel_check_true)

private theorem tile46932 : Holds test 46932 46936 :=
  @tile test 46932 4 (by kernel_check_true)

private theorem tile46936 : Holds test 46936 46940 :=
  @tile test 46936 4 (by kernel_check_true)

private theorem tile46940 : Holds test 46940 46944 :=
  @tile test 46940 4 (by kernel_check_true)

private theorem tile46944 : Holds test 46944 46948 :=
  @tile test 46944 4 (by kernel_check_true)

private theorem tile46948 : Holds test 46948 46952 :=
  @tile test 46948 4 (by kernel_check_true)

private theorem tile46952 : Holds test 46952 46956 :=
  @tile test 46952 4 (by kernel_check_true)

private theorem tile46956 : Holds test 46956 46960 :=
  @tile test 46956 4 (by kernel_check_true)

private theorem tile46960 : Holds test 46960 46964 :=
  @tile test 46960 4 (by kernel_check_true)

private theorem tile46964 : Holds test 46964 46968 :=
  @tile test 46964 4 (by kernel_check_true)

private theorem tile46968 : Holds test 46968 46972 :=
  @tile test 46968 4 (by kernel_check_true)

private theorem tile46972 : Holds test 46972 46976 :=
  @tile test 46972 4 (by kernel_check_true)

private theorem tile46976 : Holds test 46976 46980 :=
  @tile test 46976 4 (by kernel_check_true)

private theorem tile46980 : Holds test 46980 46984 :=
  @tile test 46980 4 (by kernel_check_true)

private theorem tile46984 : Holds test 46984 46988 :=
  @tile test 46984 4 (by kernel_check_true)

private theorem tile46988 : Holds test 46988 46992 :=
  @tile test 46988 4 (by kernel_check_true)

private theorem tile46992 : Holds test 46992 46996 :=
  @tile test 46992 4 (by kernel_check_true)

private theorem tile46996 : Holds test 46996 47000 :=
  @tile test 46996 4 (by kernel_check_true)

private theorem tile47000 : Holds test 47000 47004 :=
  @tile test 47000 4 (by kernel_check_true)

private theorem tile47004 : Holds test 47004 47008 :=
  @tile test 47004 4 (by kernel_check_true)

private theorem tile47008 : Holds test 47008 47012 :=
  @tile test 47008 4 (by kernel_check_true)

private theorem tile47012 : Holds test 47012 47016 :=
  @tile test 47012 4 (by kernel_check_true)

private theorem tile47016 : Holds test 47016 47020 :=
  @tile test 47016 4 (by kernel_check_true)

private theorem tile47020 : Holds test 47020 47024 :=
  @tile test 47020 4 (by kernel_check_true)

private theorem tile47024 : Holds test 47024 47028 :=
  @tile test 47024 4 (by kernel_check_true)

private theorem tile47028 : Holds test 47028 47032 :=
  @tile test 47028 4 (by kernel_check_true)

private theorem tile47032 : Holds test 47032 47036 :=
  @tile test 47032 4 (by kernel_check_true)

private theorem tile47036 : Holds test 47036 47040 :=
  @tile test 47036 4 (by kernel_check_true)

private theorem tile47040 : Holds test 47040 47044 :=
  @tile test 47040 4 (by kernel_check_true)

private theorem tile47044 : Holds test 47044 47048 :=
  @tile test 47044 4 (by kernel_check_true)

private theorem tile47048 : Holds test 47048 47052 :=
  @tile test 47048 4 (by kernel_check_true)

private theorem tile47052 : Holds test 47052 47056 :=
  @tile test 47052 4 (by kernel_check_true)

private theorem tile47056 : Holds test 47056 47060 :=
  @tile test 47056 4 (by kernel_check_true)

private theorem tile47060 : Holds test 47060 47064 :=
  @tile test 47060 4 (by kernel_check_true)

private theorem tile47064 : Holds test 47064 47068 :=
  @tile test 47064 4 (by kernel_check_true)

private theorem tile47068 : Holds test 47068 47072 :=
  @tile test 47068 4 (by kernel_check_true)

private theorem tile47072 : Holds test 47072 47076 :=
  @tile test 47072 4 (by kernel_check_true)

private theorem tile47076 : Holds test 47076 47080 :=
  @tile test 47076 4 (by kernel_check_true)

private theorem tile47080 : Holds test 47080 47084 :=
  @tile test 47080 4 (by kernel_check_true)

private theorem tile47084 : Holds test 47084 47088 :=
  @tile test 47084 4 (by kernel_check_true)

private theorem tile47088 : Holds test 47088 47092 :=
  @tile test 47088 4 (by kernel_check_true)

private theorem tile47092 : Holds test 47092 47096 :=
  @tile test 47092 4 (by kernel_check_true)

private theorem tile47096 : Holds test 47096 47100 :=
  @tile test 47096 4 (by kernel_check_true)

private theorem tile47100 : Holds test 47100 47104 :=
  @tile test 47100 4 (by kernel_check_true)

theorem rows46848 : Holds test 46848 47104 :=
  (join (join (join (join (join (join tile46848 tile46852) (join tile46856 tile46860)) (join (join tile46864 tile46868) (join tile46872 tile46876))) (join (join (join tile46880 tile46884) (join tile46888 tile46892)) (join (join tile46896 tile46900) (join tile46904 tile46908)))) (join (join (join (join tile46912 tile46916) (join tile46920 tile46924)) (join (join tile46928 tile46932) (join tile46936 tile46940))) (join (join (join tile46944 tile46948) (join tile46952 tile46956)) (join (join tile46960 tile46964) (join tile46968 tile46972))))) (join (join (join (join (join tile46976 tile46980) (join tile46984 tile46988)) (join (join tile46992 tile46996) (join tile47000 tile47004))) (join (join (join tile47008 tile47012) (join tile47016 tile47020)) (join (join tile47024 tile47028) (join tile47032 tile47036)))) (join (join (join (join tile47040 tile47044) (join tile47048 tile47052)) (join (join tile47056 tile47060) (join tile47064 tile47068))) (join (join (join tile47072 tile47076) (join tile47080 tile47084)) (join (join tile47088 tile47092) (join tile47096 tile47100))))))

end Levine.RankThreeLowModel
