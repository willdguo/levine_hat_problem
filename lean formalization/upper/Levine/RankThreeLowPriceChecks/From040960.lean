import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile40960 : Holds test 40960 40964 :=
  @tile test 40960 4 (by kernel_check_true)

private theorem tile40964 : Holds test 40964 40968 :=
  @tile test 40964 4 (by kernel_check_true)

private theorem tile40968 : Holds test 40968 40972 :=
  @tile test 40968 4 (by kernel_check_true)

private theorem tile40972 : Holds test 40972 40976 :=
  @tile test 40972 4 (by kernel_check_true)

private theorem tile40976 : Holds test 40976 40980 :=
  @tile test 40976 4 (by kernel_check_true)

private theorem tile40980 : Holds test 40980 40984 :=
  @tile test 40980 4 (by kernel_check_true)

private theorem tile40984 : Holds test 40984 40988 :=
  @tile test 40984 4 (by kernel_check_true)

private theorem tile40988 : Holds test 40988 40992 :=
  @tile test 40988 4 (by kernel_check_true)

private theorem tile40992 : Holds test 40992 40996 :=
  @tile test 40992 4 (by kernel_check_true)

private theorem tile40996 : Holds test 40996 41000 :=
  @tile test 40996 4 (by kernel_check_true)

private theorem tile41000 : Holds test 41000 41004 :=
  @tile test 41000 4 (by kernel_check_true)

private theorem tile41004 : Holds test 41004 41008 :=
  @tile test 41004 4 (by kernel_check_true)

private theorem tile41008 : Holds test 41008 41012 :=
  @tile test 41008 4 (by kernel_check_true)

private theorem tile41012 : Holds test 41012 41016 :=
  @tile test 41012 4 (by kernel_check_true)

private theorem tile41016 : Holds test 41016 41020 :=
  @tile test 41016 4 (by kernel_check_true)

private theorem tile41020 : Holds test 41020 41024 :=
  @tile test 41020 4 (by kernel_check_true)

private theorem tile41024 : Holds test 41024 41028 :=
  @tile test 41024 4 (by kernel_check_true)

private theorem tile41028 : Holds test 41028 41032 :=
  @tile test 41028 4 (by kernel_check_true)

private theorem tile41032 : Holds test 41032 41036 :=
  @tile test 41032 4 (by kernel_check_true)

private theorem tile41036 : Holds test 41036 41040 :=
  @tile test 41036 4 (by kernel_check_true)

private theorem tile41040 : Holds test 41040 41044 :=
  @tile test 41040 4 (by kernel_check_true)

private theorem tile41044 : Holds test 41044 41048 :=
  @tile test 41044 4 (by kernel_check_true)

private theorem tile41048 : Holds test 41048 41052 :=
  @tile test 41048 4 (by kernel_check_true)

private theorem tile41052 : Holds test 41052 41056 :=
  @tile test 41052 4 (by kernel_check_true)

private theorem tile41056 : Holds test 41056 41060 :=
  @tile test 41056 4 (by kernel_check_true)

private theorem tile41060 : Holds test 41060 41064 :=
  @tile test 41060 4 (by kernel_check_true)

private theorem tile41064 : Holds test 41064 41068 :=
  @tile test 41064 4 (by kernel_check_true)

private theorem tile41068 : Holds test 41068 41072 :=
  @tile test 41068 4 (by kernel_check_true)

private theorem tile41072 : Holds test 41072 41076 :=
  @tile test 41072 4 (by kernel_check_true)

private theorem tile41076 : Holds test 41076 41080 :=
  @tile test 41076 4 (by kernel_check_true)

private theorem tile41080 : Holds test 41080 41084 :=
  @tile test 41080 4 (by kernel_check_true)

private theorem tile41084 : Holds test 41084 41088 :=
  @tile test 41084 4 (by kernel_check_true)

private theorem tile41088 : Holds test 41088 41092 :=
  @tile test 41088 4 (by kernel_check_true)

private theorem tile41092 : Holds test 41092 41096 :=
  @tile test 41092 4 (by kernel_check_true)

private theorem tile41096 : Holds test 41096 41100 :=
  @tile test 41096 4 (by kernel_check_true)

private theorem tile41100 : Holds test 41100 41104 :=
  @tile test 41100 4 (by kernel_check_true)

private theorem tile41104 : Holds test 41104 41108 :=
  @tile test 41104 4 (by kernel_check_true)

private theorem tile41108 : Holds test 41108 41112 :=
  @tile test 41108 4 (by kernel_check_true)

private theorem tile41112 : Holds test 41112 41116 :=
  @tile test 41112 4 (by kernel_check_true)

private theorem tile41116 : Holds test 41116 41120 :=
  @tile test 41116 4 (by kernel_check_true)

private theorem tile41120 : Holds test 41120 41124 :=
  @tile test 41120 4 (by kernel_check_true)

private theorem tile41124 : Holds test 41124 41128 :=
  @tile test 41124 4 (by kernel_check_true)

private theorem tile41128 : Holds test 41128 41132 :=
  @tile test 41128 4 (by kernel_check_true)

private theorem tile41132 : Holds test 41132 41136 :=
  @tile test 41132 4 (by kernel_check_true)

private theorem tile41136 : Holds test 41136 41140 :=
  @tile test 41136 4 (by kernel_check_true)

private theorem tile41140 : Holds test 41140 41144 :=
  @tile test 41140 4 (by kernel_check_true)

private theorem tile41144 : Holds test 41144 41148 :=
  @tile test 41144 4 (by kernel_check_true)

private theorem tile41148 : Holds test 41148 41152 :=
  @tile test 41148 4 (by kernel_check_true)

private theorem tile41152 : Holds test 41152 41156 :=
  @tile test 41152 4 (by kernel_check_true)

private theorem tile41156 : Holds test 41156 41160 :=
  @tile test 41156 4 (by kernel_check_true)

private theorem tile41160 : Holds test 41160 41164 :=
  @tile test 41160 4 (by kernel_check_true)

private theorem tile41164 : Holds test 41164 41168 :=
  @tile test 41164 4 (by kernel_check_true)

private theorem tile41168 : Holds test 41168 41172 :=
  @tile test 41168 4 (by kernel_check_true)

private theorem tile41172 : Holds test 41172 41176 :=
  @tile test 41172 4 (by kernel_check_true)

private theorem tile41176 : Holds test 41176 41180 :=
  @tile test 41176 4 (by kernel_check_true)

private theorem tile41180 : Holds test 41180 41184 :=
  @tile test 41180 4 (by kernel_check_true)

private theorem tile41184 : Holds test 41184 41188 :=
  @tile test 41184 4 (by kernel_check_true)

private theorem tile41188 : Holds test 41188 41192 :=
  @tile test 41188 4 (by kernel_check_true)

private theorem tile41192 : Holds test 41192 41196 :=
  @tile test 41192 4 (by kernel_check_true)

private theorem tile41196 : Holds test 41196 41200 :=
  @tile test 41196 4 (by kernel_check_true)

private theorem tile41200 : Holds test 41200 41204 :=
  @tile test 41200 4 (by kernel_check_true)

private theorem tile41204 : Holds test 41204 41208 :=
  @tile test 41204 4 (by kernel_check_true)

private theorem tile41208 : Holds test 41208 41212 :=
  @tile test 41208 4 (by kernel_check_true)

private theorem tile41212 : Holds test 41212 41216 :=
  @tile test 41212 4 (by kernel_check_true)

theorem rows40960 : Holds test 40960 41216 :=
  (join (join (join (join (join (join tile40960 tile40964) (join tile40968 tile40972)) (join (join tile40976 tile40980) (join tile40984 tile40988))) (join (join (join tile40992 tile40996) (join tile41000 tile41004)) (join (join tile41008 tile41012) (join tile41016 tile41020)))) (join (join (join (join tile41024 tile41028) (join tile41032 tile41036)) (join (join tile41040 tile41044) (join tile41048 tile41052))) (join (join (join tile41056 tile41060) (join tile41064 tile41068)) (join (join tile41072 tile41076) (join tile41080 tile41084))))) (join (join (join (join (join tile41088 tile41092) (join tile41096 tile41100)) (join (join tile41104 tile41108) (join tile41112 tile41116))) (join (join (join tile41120 tile41124) (join tile41128 tile41132)) (join (join tile41136 tile41140) (join tile41144 tile41148)))) (join (join (join (join tile41152 tile41156) (join tile41160 tile41164)) (join (join tile41168 tile41172) (join tile41176 tile41180))) (join (join (join tile41184 tile41188) (join tile41192 tile41196)) (join (join tile41200 tile41204) (join tile41208 tile41212))))))

end Levine.RankThreeLowModel
