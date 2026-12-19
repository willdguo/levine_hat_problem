import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile34048 : Holds test 34048 34052 :=
  @tile test 34048 4 (by kernel_check_true)

private theorem tile34052 : Holds test 34052 34056 :=
  @tile test 34052 4 (by kernel_check_true)

private theorem tile34056 : Holds test 34056 34060 :=
  @tile test 34056 4 (by kernel_check_true)

private theorem tile34060 : Holds test 34060 34064 :=
  @tile test 34060 4 (by kernel_check_true)

private theorem tile34064 : Holds test 34064 34068 :=
  @tile test 34064 4 (by kernel_check_true)

private theorem tile34068 : Holds test 34068 34072 :=
  @tile test 34068 4 (by kernel_check_true)

private theorem tile34072 : Holds test 34072 34076 :=
  @tile test 34072 4 (by kernel_check_true)

private theorem tile34076 : Holds test 34076 34080 :=
  @tile test 34076 4 (by kernel_check_true)

private theorem tile34080 : Holds test 34080 34084 :=
  @tile test 34080 4 (by kernel_check_true)

private theorem tile34084 : Holds test 34084 34088 :=
  @tile test 34084 4 (by kernel_check_true)

private theorem tile34088 : Holds test 34088 34092 :=
  @tile test 34088 4 (by kernel_check_true)

private theorem tile34092 : Holds test 34092 34096 :=
  @tile test 34092 4 (by kernel_check_true)

private theorem tile34096 : Holds test 34096 34100 :=
  @tile test 34096 4 (by kernel_check_true)

private theorem tile34100 : Holds test 34100 34104 :=
  @tile test 34100 4 (by kernel_check_true)

private theorem tile34104 : Holds test 34104 34108 :=
  @tile test 34104 4 (by kernel_check_true)

private theorem tile34108 : Holds test 34108 34112 :=
  @tile test 34108 4 (by kernel_check_true)

private theorem tile34112 : Holds test 34112 34116 :=
  @tile test 34112 4 (by kernel_check_true)

private theorem tile34116 : Holds test 34116 34120 :=
  @tile test 34116 4 (by kernel_check_true)

private theorem tile34120 : Holds test 34120 34124 :=
  @tile test 34120 4 (by kernel_check_true)

private theorem tile34124 : Holds test 34124 34128 :=
  @tile test 34124 4 (by kernel_check_true)

private theorem tile34128 : Holds test 34128 34132 :=
  @tile test 34128 4 (by kernel_check_true)

private theorem tile34132 : Holds test 34132 34136 :=
  @tile test 34132 4 (by kernel_check_true)

private theorem tile34136 : Holds test 34136 34140 :=
  @tile test 34136 4 (by kernel_check_true)

private theorem tile34140 : Holds test 34140 34144 :=
  @tile test 34140 4 (by kernel_check_true)

private theorem tile34144 : Holds test 34144 34148 :=
  @tile test 34144 4 (by kernel_check_true)

private theorem tile34148 : Holds test 34148 34152 :=
  @tile test 34148 4 (by kernel_check_true)

private theorem tile34152 : Holds test 34152 34156 :=
  @tile test 34152 4 (by kernel_check_true)

private theorem tile34156 : Holds test 34156 34160 :=
  @tile test 34156 4 (by kernel_check_true)

private theorem tile34160 : Holds test 34160 34164 :=
  @tile test 34160 4 (by kernel_check_true)

private theorem tile34164 : Holds test 34164 34168 :=
  @tile test 34164 4 (by kernel_check_true)

private theorem tile34168 : Holds test 34168 34172 :=
  @tile test 34168 4 (by kernel_check_true)

private theorem tile34172 : Holds test 34172 34176 :=
  @tile test 34172 4 (by kernel_check_true)

private theorem tile34176 : Holds test 34176 34180 :=
  @tile test 34176 4 (by kernel_check_true)

private theorem tile34180 : Holds test 34180 34184 :=
  @tile test 34180 4 (by kernel_check_true)

private theorem tile34184 : Holds test 34184 34188 :=
  @tile test 34184 4 (by kernel_check_true)

private theorem tile34188 : Holds test 34188 34192 :=
  @tile test 34188 4 (by kernel_check_true)

private theorem tile34192 : Holds test 34192 34196 :=
  @tile test 34192 4 (by kernel_check_true)

private theorem tile34196 : Holds test 34196 34200 :=
  @tile test 34196 4 (by kernel_check_true)

private theorem tile34200 : Holds test 34200 34204 :=
  @tile test 34200 4 (by kernel_check_true)

private theorem tile34204 : Holds test 34204 34208 :=
  @tile test 34204 4 (by kernel_check_true)

private theorem tile34208 : Holds test 34208 34212 :=
  @tile test 34208 4 (by kernel_check_true)

private theorem tile34212 : Holds test 34212 34216 :=
  @tile test 34212 4 (by kernel_check_true)

private theorem tile34216 : Holds test 34216 34220 :=
  @tile test 34216 4 (by kernel_check_true)

private theorem tile34220 : Holds test 34220 34224 :=
  @tile test 34220 4 (by kernel_check_true)

private theorem tile34224 : Holds test 34224 34228 :=
  @tile test 34224 4 (by kernel_check_true)

private theorem tile34228 : Holds test 34228 34232 :=
  @tile test 34228 4 (by kernel_check_true)

private theorem tile34232 : Holds test 34232 34236 :=
  @tile test 34232 4 (by kernel_check_true)

private theorem tile34236 : Holds test 34236 34240 :=
  @tile test 34236 4 (by kernel_check_true)

private theorem tile34240 : Holds test 34240 34244 :=
  @tile test 34240 4 (by kernel_check_true)

private theorem tile34244 : Holds test 34244 34248 :=
  @tile test 34244 4 (by kernel_check_true)

private theorem tile34248 : Holds test 34248 34252 :=
  @tile test 34248 4 (by kernel_check_true)

private theorem tile34252 : Holds test 34252 34256 :=
  @tile test 34252 4 (by kernel_check_true)

private theorem tile34256 : Holds test 34256 34260 :=
  @tile test 34256 4 (by kernel_check_true)

private theorem tile34260 : Holds test 34260 34264 :=
  @tile test 34260 4 (by kernel_check_true)

private theorem tile34264 : Holds test 34264 34268 :=
  @tile test 34264 4 (by kernel_check_true)

private theorem tile34268 : Holds test 34268 34272 :=
  @tile test 34268 4 (by kernel_check_true)

private theorem tile34272 : Holds test 34272 34276 :=
  @tile test 34272 4 (by kernel_check_true)

private theorem tile34276 : Holds test 34276 34280 :=
  @tile test 34276 4 (by kernel_check_true)

private theorem tile34280 : Holds test 34280 34284 :=
  @tile test 34280 4 (by kernel_check_true)

private theorem tile34284 : Holds test 34284 34288 :=
  @tile test 34284 4 (by kernel_check_true)

private theorem tile34288 : Holds test 34288 34292 :=
  @tile test 34288 4 (by kernel_check_true)

private theorem tile34292 : Holds test 34292 34296 :=
  @tile test 34292 4 (by kernel_check_true)

private theorem tile34296 : Holds test 34296 34300 :=
  @tile test 34296 4 (by kernel_check_true)

private theorem tile34300 : Holds test 34300 34304 :=
  @tile test 34300 4 (by kernel_check_true)

theorem rows34048 : Holds test 34048 34304 :=
  (join (join (join (join (join (join tile34048 tile34052) (join tile34056 tile34060)) (join (join tile34064 tile34068) (join tile34072 tile34076))) (join (join (join tile34080 tile34084) (join tile34088 tile34092)) (join (join tile34096 tile34100) (join tile34104 tile34108)))) (join (join (join (join tile34112 tile34116) (join tile34120 tile34124)) (join (join tile34128 tile34132) (join tile34136 tile34140))) (join (join (join tile34144 tile34148) (join tile34152 tile34156)) (join (join tile34160 tile34164) (join tile34168 tile34172))))) (join (join (join (join (join tile34176 tile34180) (join tile34184 tile34188)) (join (join tile34192 tile34196) (join tile34200 tile34204))) (join (join (join tile34208 tile34212) (join tile34216 tile34220)) (join (join tile34224 tile34228) (join tile34232 tile34236)))) (join (join (join (join tile34240 tile34244) (join tile34248 tile34252)) (join (join tile34256 tile34260) (join tile34264 tile34268))) (join (join (join tile34272 tile34276) (join tile34280 tile34284)) (join (join tile34288 tile34292) (join tile34296 tile34300))))))

end Levine.RankThreeLowModel
