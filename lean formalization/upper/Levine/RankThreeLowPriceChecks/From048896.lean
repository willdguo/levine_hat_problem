import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile48896 : Holds test 48896 48900 :=
  @tile test 48896 4 (by kernel_check_true)

private theorem tile48900 : Holds test 48900 48904 :=
  @tile test 48900 4 (by kernel_check_true)

private theorem tile48904 : Holds test 48904 48908 :=
  @tile test 48904 4 (by kernel_check_true)

private theorem tile48908 : Holds test 48908 48912 :=
  @tile test 48908 4 (by kernel_check_true)

private theorem tile48912 : Holds test 48912 48916 :=
  @tile test 48912 4 (by kernel_check_true)

private theorem tile48916 : Holds test 48916 48920 :=
  @tile test 48916 4 (by kernel_check_true)

private theorem tile48920 : Holds test 48920 48924 :=
  @tile test 48920 4 (by kernel_check_true)

private theorem tile48924 : Holds test 48924 48928 :=
  @tile test 48924 4 (by kernel_check_true)

private theorem tile48928 : Holds test 48928 48932 :=
  @tile test 48928 4 (by kernel_check_true)

private theorem tile48932 : Holds test 48932 48936 :=
  @tile test 48932 4 (by kernel_check_true)

private theorem tile48936 : Holds test 48936 48940 :=
  @tile test 48936 4 (by kernel_check_true)

private theorem tile48940 : Holds test 48940 48944 :=
  @tile test 48940 4 (by kernel_check_true)

private theorem tile48944 : Holds test 48944 48948 :=
  @tile test 48944 4 (by kernel_check_true)

private theorem tile48948 : Holds test 48948 48952 :=
  @tile test 48948 4 (by kernel_check_true)

private theorem tile48952 : Holds test 48952 48956 :=
  @tile test 48952 4 (by kernel_check_true)

private theorem tile48956 : Holds test 48956 48960 :=
  @tile test 48956 4 (by kernel_check_true)

private theorem tile48960 : Holds test 48960 48964 :=
  @tile test 48960 4 (by kernel_check_true)

private theorem tile48964 : Holds test 48964 48968 :=
  @tile test 48964 4 (by kernel_check_true)

private theorem tile48968 : Holds test 48968 48972 :=
  @tile test 48968 4 (by kernel_check_true)

private theorem tile48972 : Holds test 48972 48976 :=
  @tile test 48972 4 (by kernel_check_true)

private theorem tile48976 : Holds test 48976 48980 :=
  @tile test 48976 4 (by kernel_check_true)

private theorem tile48980 : Holds test 48980 48984 :=
  @tile test 48980 4 (by kernel_check_true)

private theorem tile48984 : Holds test 48984 48988 :=
  @tile test 48984 4 (by kernel_check_true)

private theorem tile48988 : Holds test 48988 48992 :=
  @tile test 48988 4 (by kernel_check_true)

private theorem tile48992 : Holds test 48992 48996 :=
  @tile test 48992 4 (by kernel_check_true)

private theorem tile48996 : Holds test 48996 49000 :=
  @tile test 48996 4 (by kernel_check_true)

private theorem tile49000 : Holds test 49000 49004 :=
  @tile test 49000 4 (by kernel_check_true)

private theorem tile49004 : Holds test 49004 49008 :=
  @tile test 49004 4 (by kernel_check_true)

private theorem tile49008 : Holds test 49008 49012 :=
  @tile test 49008 4 (by kernel_check_true)

private theorem tile49012 : Holds test 49012 49016 :=
  @tile test 49012 4 (by kernel_check_true)

private theorem tile49016 : Holds test 49016 49020 :=
  @tile test 49016 4 (by kernel_check_true)

private theorem tile49020 : Holds test 49020 49024 :=
  @tile test 49020 4 (by kernel_check_true)

private theorem tile49024 : Holds test 49024 49028 :=
  @tile test 49024 4 (by kernel_check_true)

private theorem tile49028 : Holds test 49028 49032 :=
  @tile test 49028 4 (by kernel_check_true)

private theorem tile49032 : Holds test 49032 49036 :=
  @tile test 49032 4 (by kernel_check_true)

private theorem tile49036 : Holds test 49036 49040 :=
  @tile test 49036 4 (by kernel_check_true)

private theorem tile49040 : Holds test 49040 49044 :=
  @tile test 49040 4 (by kernel_check_true)

private theorem tile49044 : Holds test 49044 49048 :=
  @tile test 49044 4 (by kernel_check_true)

private theorem tile49048 : Holds test 49048 49052 :=
  @tile test 49048 4 (by kernel_check_true)

private theorem tile49052 : Holds test 49052 49056 :=
  @tile test 49052 4 (by kernel_check_true)

private theorem tile49056 : Holds test 49056 49060 :=
  @tile test 49056 4 (by kernel_check_true)

private theorem tile49060 : Holds test 49060 49064 :=
  @tile test 49060 4 (by kernel_check_true)

private theorem tile49064 : Holds test 49064 49068 :=
  @tile test 49064 4 (by kernel_check_true)

private theorem tile49068 : Holds test 49068 49072 :=
  @tile test 49068 4 (by kernel_check_true)

private theorem tile49072 : Holds test 49072 49076 :=
  @tile test 49072 4 (by kernel_check_true)

private theorem tile49076 : Holds test 49076 49080 :=
  @tile test 49076 4 (by kernel_check_true)

private theorem tile49080 : Holds test 49080 49084 :=
  @tile test 49080 4 (by kernel_check_true)

private theorem tile49084 : Holds test 49084 49088 :=
  @tile test 49084 4 (by kernel_check_true)

private theorem tile49088 : Holds test 49088 49092 :=
  @tile test 49088 4 (by kernel_check_true)

private theorem tile49092 : Holds test 49092 49096 :=
  @tile test 49092 4 (by kernel_check_true)

private theorem tile49096 : Holds test 49096 49100 :=
  @tile test 49096 4 (by kernel_check_true)

private theorem tile49100 : Holds test 49100 49104 :=
  @tile test 49100 4 (by kernel_check_true)

private theorem tile49104 : Holds test 49104 49108 :=
  @tile test 49104 4 (by kernel_check_true)

private theorem tile49108 : Holds test 49108 49112 :=
  @tile test 49108 4 (by kernel_check_true)

private theorem tile49112 : Holds test 49112 49116 :=
  @tile test 49112 4 (by kernel_check_true)

private theorem tile49116 : Holds test 49116 49120 :=
  @tile test 49116 4 (by kernel_check_true)

private theorem tile49120 : Holds test 49120 49124 :=
  @tile test 49120 4 (by kernel_check_true)

private theorem tile49124 : Holds test 49124 49128 :=
  @tile test 49124 4 (by kernel_check_true)

private theorem tile49128 : Holds test 49128 49132 :=
  @tile test 49128 4 (by kernel_check_true)

private theorem tile49132 : Holds test 49132 49136 :=
  @tile test 49132 4 (by kernel_check_true)

private theorem tile49136 : Holds test 49136 49140 :=
  @tile test 49136 4 (by kernel_check_true)

private theorem tile49140 : Holds test 49140 49144 :=
  @tile test 49140 4 (by kernel_check_true)

private theorem tile49144 : Holds test 49144 49148 :=
  @tile test 49144 4 (by kernel_check_true)

private theorem tile49148 : Holds test 49148 49152 :=
  @tile test 49148 4 (by kernel_check_true)

theorem rows48896 : Holds test 48896 49152 :=
  (join (join (join (join (join (join tile48896 tile48900) (join tile48904 tile48908)) (join (join tile48912 tile48916) (join tile48920 tile48924))) (join (join (join tile48928 tile48932) (join tile48936 tile48940)) (join (join tile48944 tile48948) (join tile48952 tile48956)))) (join (join (join (join tile48960 tile48964) (join tile48968 tile48972)) (join (join tile48976 tile48980) (join tile48984 tile48988))) (join (join (join tile48992 tile48996) (join tile49000 tile49004)) (join (join tile49008 tile49012) (join tile49016 tile49020))))) (join (join (join (join (join tile49024 tile49028) (join tile49032 tile49036)) (join (join tile49040 tile49044) (join tile49048 tile49052))) (join (join (join tile49056 tile49060) (join tile49064 tile49068)) (join (join tile49072 tile49076) (join tile49080 tile49084)))) (join (join (join (join tile49088 tile49092) (join tile49096 tile49100)) (join (join tile49104 tile49108) (join tile49112 tile49116))) (join (join (join tile49120 tile49124) (join tile49128 tile49132)) (join (join tile49136 tile49140) (join tile49144 tile49148))))))

end Levine.RankThreeLowModel
