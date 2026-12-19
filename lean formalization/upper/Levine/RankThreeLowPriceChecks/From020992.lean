import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile20992 : Holds test 20992 20996 :=
  @tile test 20992 4 (by kernel_check_true)

private theorem tile20996 : Holds test 20996 21000 :=
  @tile test 20996 4 (by kernel_check_true)

private theorem tile21000 : Holds test 21000 21004 :=
  @tile test 21000 4 (by kernel_check_true)

private theorem tile21004 : Holds test 21004 21008 :=
  @tile test 21004 4 (by kernel_check_true)

private theorem tile21008 : Holds test 21008 21012 :=
  @tile test 21008 4 (by kernel_check_true)

private theorem tile21012 : Holds test 21012 21016 :=
  @tile test 21012 4 (by kernel_check_true)

private theorem tile21016 : Holds test 21016 21020 :=
  @tile test 21016 4 (by kernel_check_true)

private theorem tile21020 : Holds test 21020 21024 :=
  @tile test 21020 4 (by kernel_check_true)

private theorem tile21024 : Holds test 21024 21028 :=
  @tile test 21024 4 (by kernel_check_true)

private theorem tile21028 : Holds test 21028 21032 :=
  @tile test 21028 4 (by kernel_check_true)

private theorem tile21032 : Holds test 21032 21036 :=
  @tile test 21032 4 (by kernel_check_true)

private theorem tile21036 : Holds test 21036 21040 :=
  @tile test 21036 4 (by kernel_check_true)

private theorem tile21040 : Holds test 21040 21044 :=
  @tile test 21040 4 (by kernel_check_true)

private theorem tile21044 : Holds test 21044 21048 :=
  @tile test 21044 4 (by kernel_check_true)

private theorem tile21048 : Holds test 21048 21052 :=
  @tile test 21048 4 (by kernel_check_true)

private theorem tile21052 : Holds test 21052 21056 :=
  @tile test 21052 4 (by kernel_check_true)

private theorem tile21056 : Holds test 21056 21060 :=
  @tile test 21056 4 (by kernel_check_true)

private theorem tile21060 : Holds test 21060 21064 :=
  @tile test 21060 4 (by kernel_check_true)

private theorem tile21064 : Holds test 21064 21068 :=
  @tile test 21064 4 (by kernel_check_true)

private theorem tile21068 : Holds test 21068 21072 :=
  @tile test 21068 4 (by kernel_check_true)

private theorem tile21072 : Holds test 21072 21076 :=
  @tile test 21072 4 (by kernel_check_true)

private theorem tile21076 : Holds test 21076 21080 :=
  @tile test 21076 4 (by kernel_check_true)

private theorem tile21080 : Holds test 21080 21084 :=
  @tile test 21080 4 (by kernel_check_true)

private theorem tile21084 : Holds test 21084 21088 :=
  @tile test 21084 4 (by kernel_check_true)

private theorem tile21088 : Holds test 21088 21092 :=
  @tile test 21088 4 (by kernel_check_true)

private theorem tile21092 : Holds test 21092 21096 :=
  @tile test 21092 4 (by kernel_check_true)

private theorem tile21096 : Holds test 21096 21100 :=
  @tile test 21096 4 (by kernel_check_true)

private theorem tile21100 : Holds test 21100 21104 :=
  @tile test 21100 4 (by kernel_check_true)

private theorem tile21104 : Holds test 21104 21108 :=
  @tile test 21104 4 (by kernel_check_true)

private theorem tile21108 : Holds test 21108 21112 :=
  @tile test 21108 4 (by kernel_check_true)

private theorem tile21112 : Holds test 21112 21116 :=
  @tile test 21112 4 (by kernel_check_true)

private theorem tile21116 : Holds test 21116 21120 :=
  @tile test 21116 4 (by kernel_check_true)

private theorem tile21120 : Holds test 21120 21124 :=
  @tile test 21120 4 (by kernel_check_true)

private theorem tile21124 : Holds test 21124 21128 :=
  @tile test 21124 4 (by kernel_check_true)

private theorem tile21128 : Holds test 21128 21132 :=
  @tile test 21128 4 (by kernel_check_true)

private theorem tile21132 : Holds test 21132 21136 :=
  @tile test 21132 4 (by kernel_check_true)

private theorem tile21136 : Holds test 21136 21140 :=
  @tile test 21136 4 (by kernel_check_true)

private theorem tile21140 : Holds test 21140 21144 :=
  @tile test 21140 4 (by kernel_check_true)

private theorem tile21144 : Holds test 21144 21148 :=
  @tile test 21144 4 (by kernel_check_true)

private theorem tile21148 : Holds test 21148 21152 :=
  @tile test 21148 4 (by kernel_check_true)

private theorem tile21152 : Holds test 21152 21156 :=
  @tile test 21152 4 (by kernel_check_true)

private theorem tile21156 : Holds test 21156 21160 :=
  @tile test 21156 4 (by kernel_check_true)

private theorem tile21160 : Holds test 21160 21164 :=
  @tile test 21160 4 (by kernel_check_true)

private theorem tile21164 : Holds test 21164 21168 :=
  @tile test 21164 4 (by kernel_check_true)

private theorem tile21168 : Holds test 21168 21172 :=
  @tile test 21168 4 (by kernel_check_true)

private theorem tile21172 : Holds test 21172 21176 :=
  @tile test 21172 4 (by kernel_check_true)

private theorem tile21176 : Holds test 21176 21180 :=
  @tile test 21176 4 (by kernel_check_true)

private theorem tile21180 : Holds test 21180 21184 :=
  @tile test 21180 4 (by kernel_check_true)

private theorem tile21184 : Holds test 21184 21188 :=
  @tile test 21184 4 (by kernel_check_true)

private theorem tile21188 : Holds test 21188 21192 :=
  @tile test 21188 4 (by kernel_check_true)

private theorem tile21192 : Holds test 21192 21196 :=
  @tile test 21192 4 (by kernel_check_true)

private theorem tile21196 : Holds test 21196 21200 :=
  @tile test 21196 4 (by kernel_check_true)

private theorem tile21200 : Holds test 21200 21204 :=
  @tile test 21200 4 (by kernel_check_true)

private theorem tile21204 : Holds test 21204 21208 :=
  @tile test 21204 4 (by kernel_check_true)

private theorem tile21208 : Holds test 21208 21212 :=
  @tile test 21208 4 (by kernel_check_true)

private theorem tile21212 : Holds test 21212 21216 :=
  @tile test 21212 4 (by kernel_check_true)

private theorem tile21216 : Holds test 21216 21220 :=
  @tile test 21216 4 (by kernel_check_true)

private theorem tile21220 : Holds test 21220 21224 :=
  @tile test 21220 4 (by kernel_check_true)

private theorem tile21224 : Holds test 21224 21228 :=
  @tile test 21224 4 (by kernel_check_true)

private theorem tile21228 : Holds test 21228 21232 :=
  @tile test 21228 4 (by kernel_check_true)

private theorem tile21232 : Holds test 21232 21236 :=
  @tile test 21232 4 (by kernel_check_true)

private theorem tile21236 : Holds test 21236 21240 :=
  @tile test 21236 4 (by kernel_check_true)

private theorem tile21240 : Holds test 21240 21244 :=
  @tile test 21240 4 (by kernel_check_true)

private theorem tile21244 : Holds test 21244 21248 :=
  @tile test 21244 4 (by kernel_check_true)

theorem rows20992 : Holds test 20992 21248 :=
  (join (join (join (join (join (join tile20992 tile20996) (join tile21000 tile21004)) (join (join tile21008 tile21012) (join tile21016 tile21020))) (join (join (join tile21024 tile21028) (join tile21032 tile21036)) (join (join tile21040 tile21044) (join tile21048 tile21052)))) (join (join (join (join tile21056 tile21060) (join tile21064 tile21068)) (join (join tile21072 tile21076) (join tile21080 tile21084))) (join (join (join tile21088 tile21092) (join tile21096 tile21100)) (join (join tile21104 tile21108) (join tile21112 tile21116))))) (join (join (join (join (join tile21120 tile21124) (join tile21128 tile21132)) (join (join tile21136 tile21140) (join tile21144 tile21148))) (join (join (join tile21152 tile21156) (join tile21160 tile21164)) (join (join tile21168 tile21172) (join tile21176 tile21180)))) (join (join (join (join tile21184 tile21188) (join tile21192 tile21196)) (join (join tile21200 tile21204) (join tile21208 tile21212))) (join (join (join tile21216 tile21220) (join tile21224 tile21228)) (join (join tile21232 tile21236) (join tile21240 tile21244))))))

end Levine.RankThreeLowModel
