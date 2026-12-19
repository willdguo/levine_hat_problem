import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile33024 : Holds test 33024 33028 :=
  @tile test 33024 4 (by kernel_check_true)

private theorem tile33028 : Holds test 33028 33032 :=
  @tile test 33028 4 (by kernel_check_true)

private theorem tile33032 : Holds test 33032 33036 :=
  @tile test 33032 4 (by kernel_check_true)

private theorem tile33036 : Holds test 33036 33040 :=
  @tile test 33036 4 (by kernel_check_true)

private theorem tile33040 : Holds test 33040 33044 :=
  @tile test 33040 4 (by kernel_check_true)

private theorem tile33044 : Holds test 33044 33048 :=
  @tile test 33044 4 (by kernel_check_true)

private theorem tile33048 : Holds test 33048 33052 :=
  @tile test 33048 4 (by kernel_check_true)

private theorem tile33052 : Holds test 33052 33056 :=
  @tile test 33052 4 (by kernel_check_true)

private theorem tile33056 : Holds test 33056 33060 :=
  @tile test 33056 4 (by kernel_check_true)

private theorem tile33060 : Holds test 33060 33064 :=
  @tile test 33060 4 (by kernel_check_true)

private theorem tile33064 : Holds test 33064 33068 :=
  @tile test 33064 4 (by kernel_check_true)

private theorem tile33068 : Holds test 33068 33072 :=
  @tile test 33068 4 (by kernel_check_true)

private theorem tile33072 : Holds test 33072 33076 :=
  @tile test 33072 4 (by kernel_check_true)

private theorem tile33076 : Holds test 33076 33080 :=
  @tile test 33076 4 (by kernel_check_true)

private theorem tile33080 : Holds test 33080 33084 :=
  @tile test 33080 4 (by kernel_check_true)

private theorem tile33084 : Holds test 33084 33088 :=
  @tile test 33084 4 (by kernel_check_true)

private theorem tile33088 : Holds test 33088 33092 :=
  @tile test 33088 4 (by kernel_check_true)

private theorem tile33092 : Holds test 33092 33096 :=
  @tile test 33092 4 (by kernel_check_true)

private theorem tile33096 : Holds test 33096 33100 :=
  @tile test 33096 4 (by kernel_check_true)

private theorem tile33100 : Holds test 33100 33104 :=
  @tile test 33100 4 (by kernel_check_true)

private theorem tile33104 : Holds test 33104 33108 :=
  @tile test 33104 4 (by kernel_check_true)

private theorem tile33108 : Holds test 33108 33112 :=
  @tile test 33108 4 (by kernel_check_true)

private theorem tile33112 : Holds test 33112 33116 :=
  @tile test 33112 4 (by kernel_check_true)

private theorem tile33116 : Holds test 33116 33120 :=
  @tile test 33116 4 (by kernel_check_true)

private theorem tile33120 : Holds test 33120 33124 :=
  @tile test 33120 4 (by kernel_check_true)

private theorem tile33124 : Holds test 33124 33128 :=
  @tile test 33124 4 (by kernel_check_true)

private theorem tile33128 : Holds test 33128 33132 :=
  @tile test 33128 4 (by kernel_check_true)

private theorem tile33132 : Holds test 33132 33136 :=
  @tile test 33132 4 (by kernel_check_true)

private theorem tile33136 : Holds test 33136 33140 :=
  @tile test 33136 4 (by kernel_check_true)

private theorem tile33140 : Holds test 33140 33144 :=
  @tile test 33140 4 (by kernel_check_true)

private theorem tile33144 : Holds test 33144 33148 :=
  @tile test 33144 4 (by kernel_check_true)

private theorem tile33148 : Holds test 33148 33152 :=
  @tile test 33148 4 (by kernel_check_true)

private theorem tile33152 : Holds test 33152 33156 :=
  @tile test 33152 4 (by kernel_check_true)

private theorem tile33156 : Holds test 33156 33160 :=
  @tile test 33156 4 (by kernel_check_true)

private theorem tile33160 : Holds test 33160 33164 :=
  @tile test 33160 4 (by kernel_check_true)

private theorem tile33164 : Holds test 33164 33168 :=
  @tile test 33164 4 (by kernel_check_true)

private theorem tile33168 : Holds test 33168 33172 :=
  @tile test 33168 4 (by kernel_check_true)

private theorem tile33172 : Holds test 33172 33176 :=
  @tile test 33172 4 (by kernel_check_true)

private theorem tile33176 : Holds test 33176 33180 :=
  @tile test 33176 4 (by kernel_check_true)

private theorem tile33180 : Holds test 33180 33184 :=
  @tile test 33180 4 (by kernel_check_true)

private theorem tile33184 : Holds test 33184 33188 :=
  @tile test 33184 4 (by kernel_check_true)

private theorem tile33188 : Holds test 33188 33192 :=
  @tile test 33188 4 (by kernel_check_true)

private theorem tile33192 : Holds test 33192 33196 :=
  @tile test 33192 4 (by kernel_check_true)

private theorem tile33196 : Holds test 33196 33200 :=
  @tile test 33196 4 (by kernel_check_true)

private theorem tile33200 : Holds test 33200 33204 :=
  @tile test 33200 4 (by kernel_check_true)

private theorem tile33204 : Holds test 33204 33208 :=
  @tile test 33204 4 (by kernel_check_true)

private theorem tile33208 : Holds test 33208 33212 :=
  @tile test 33208 4 (by kernel_check_true)

private theorem tile33212 : Holds test 33212 33216 :=
  @tile test 33212 4 (by kernel_check_true)

private theorem tile33216 : Holds test 33216 33220 :=
  @tile test 33216 4 (by kernel_check_true)

private theorem tile33220 : Holds test 33220 33224 :=
  @tile test 33220 4 (by kernel_check_true)

private theorem tile33224 : Holds test 33224 33228 :=
  @tile test 33224 4 (by kernel_check_true)

private theorem tile33228 : Holds test 33228 33232 :=
  @tile test 33228 4 (by kernel_check_true)

private theorem tile33232 : Holds test 33232 33236 :=
  @tile test 33232 4 (by kernel_check_true)

private theorem tile33236 : Holds test 33236 33240 :=
  @tile test 33236 4 (by kernel_check_true)

private theorem tile33240 : Holds test 33240 33244 :=
  @tile test 33240 4 (by kernel_check_true)

private theorem tile33244 : Holds test 33244 33248 :=
  @tile test 33244 4 (by kernel_check_true)

private theorem tile33248 : Holds test 33248 33252 :=
  @tile test 33248 4 (by kernel_check_true)

private theorem tile33252 : Holds test 33252 33256 :=
  @tile test 33252 4 (by kernel_check_true)

private theorem tile33256 : Holds test 33256 33260 :=
  @tile test 33256 4 (by kernel_check_true)

private theorem tile33260 : Holds test 33260 33264 :=
  @tile test 33260 4 (by kernel_check_true)

private theorem tile33264 : Holds test 33264 33268 :=
  @tile test 33264 4 (by kernel_check_true)

private theorem tile33268 : Holds test 33268 33272 :=
  @tile test 33268 4 (by kernel_check_true)

private theorem tile33272 : Holds test 33272 33276 :=
  @tile test 33272 4 (by kernel_check_true)

private theorem tile33276 : Holds test 33276 33280 :=
  @tile test 33276 4 (by kernel_check_true)

theorem rows33024 : Holds test 33024 33280 :=
  (join (join (join (join (join (join tile33024 tile33028) (join tile33032 tile33036)) (join (join tile33040 tile33044) (join tile33048 tile33052))) (join (join (join tile33056 tile33060) (join tile33064 tile33068)) (join (join tile33072 tile33076) (join tile33080 tile33084)))) (join (join (join (join tile33088 tile33092) (join tile33096 tile33100)) (join (join tile33104 tile33108) (join tile33112 tile33116))) (join (join (join tile33120 tile33124) (join tile33128 tile33132)) (join (join tile33136 tile33140) (join tile33144 tile33148))))) (join (join (join (join (join tile33152 tile33156) (join tile33160 tile33164)) (join (join tile33168 tile33172) (join tile33176 tile33180))) (join (join (join tile33184 tile33188) (join tile33192 tile33196)) (join (join tile33200 tile33204) (join tile33208 tile33212)))) (join (join (join (join tile33216 tile33220) (join tile33224 tile33228)) (join (join tile33232 tile33236) (join tile33240 tile33244))) (join (join (join tile33248 tile33252) (join tile33256 tile33260)) (join (join tile33264 tile33268) (join tile33272 tile33276))))))

end Levine.RankThreeLowModel
