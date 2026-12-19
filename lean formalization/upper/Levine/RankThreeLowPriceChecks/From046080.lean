import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile46080 : Holds test 46080 46084 :=
  @tile test 46080 4 (by kernel_check_true)

private theorem tile46084 : Holds test 46084 46088 :=
  @tile test 46084 4 (by kernel_check_true)

private theorem tile46088 : Holds test 46088 46092 :=
  @tile test 46088 4 (by kernel_check_true)

private theorem tile46092 : Holds test 46092 46096 :=
  @tile test 46092 4 (by kernel_check_true)

private theorem tile46096 : Holds test 46096 46100 :=
  @tile test 46096 4 (by kernel_check_true)

private theorem tile46100 : Holds test 46100 46104 :=
  @tile test 46100 4 (by kernel_check_true)

private theorem tile46104 : Holds test 46104 46108 :=
  @tile test 46104 4 (by kernel_check_true)

private theorem tile46108 : Holds test 46108 46112 :=
  @tile test 46108 4 (by kernel_check_true)

private theorem tile46112 : Holds test 46112 46116 :=
  @tile test 46112 4 (by kernel_check_true)

private theorem tile46116 : Holds test 46116 46120 :=
  @tile test 46116 4 (by kernel_check_true)

private theorem tile46120 : Holds test 46120 46124 :=
  @tile test 46120 4 (by kernel_check_true)

private theorem tile46124 : Holds test 46124 46128 :=
  @tile test 46124 4 (by kernel_check_true)

private theorem tile46128 : Holds test 46128 46132 :=
  @tile test 46128 4 (by kernel_check_true)

private theorem tile46132 : Holds test 46132 46136 :=
  @tile test 46132 4 (by kernel_check_true)

private theorem tile46136 : Holds test 46136 46140 :=
  @tile test 46136 4 (by kernel_check_true)

private theorem tile46140 : Holds test 46140 46144 :=
  @tile test 46140 4 (by kernel_check_true)

private theorem tile46144 : Holds test 46144 46148 :=
  @tile test 46144 4 (by kernel_check_true)

private theorem tile46148 : Holds test 46148 46152 :=
  @tile test 46148 4 (by kernel_check_true)

private theorem tile46152 : Holds test 46152 46156 :=
  @tile test 46152 4 (by kernel_check_true)

private theorem tile46156 : Holds test 46156 46160 :=
  @tile test 46156 4 (by kernel_check_true)

private theorem tile46160 : Holds test 46160 46164 :=
  @tile test 46160 4 (by kernel_check_true)

private theorem tile46164 : Holds test 46164 46168 :=
  @tile test 46164 4 (by kernel_check_true)

private theorem tile46168 : Holds test 46168 46172 :=
  @tile test 46168 4 (by kernel_check_true)

private theorem tile46172 : Holds test 46172 46176 :=
  @tile test 46172 4 (by kernel_check_true)

private theorem tile46176 : Holds test 46176 46180 :=
  @tile test 46176 4 (by kernel_check_true)

private theorem tile46180 : Holds test 46180 46184 :=
  @tile test 46180 4 (by kernel_check_true)

private theorem tile46184 : Holds test 46184 46188 :=
  @tile test 46184 4 (by kernel_check_true)

private theorem tile46188 : Holds test 46188 46192 :=
  @tile test 46188 4 (by kernel_check_true)

private theorem tile46192 : Holds test 46192 46196 :=
  @tile test 46192 4 (by kernel_check_true)

private theorem tile46196 : Holds test 46196 46200 :=
  @tile test 46196 4 (by kernel_check_true)

private theorem tile46200 : Holds test 46200 46204 :=
  @tile test 46200 4 (by kernel_check_true)

private theorem tile46204 : Holds test 46204 46208 :=
  @tile test 46204 4 (by kernel_check_true)

private theorem tile46208 : Holds test 46208 46212 :=
  @tile test 46208 4 (by kernel_check_true)

private theorem tile46212 : Holds test 46212 46216 :=
  @tile test 46212 4 (by kernel_check_true)

private theorem tile46216 : Holds test 46216 46220 :=
  @tile test 46216 4 (by kernel_check_true)

private theorem tile46220 : Holds test 46220 46224 :=
  @tile test 46220 4 (by kernel_check_true)

private theorem tile46224 : Holds test 46224 46228 :=
  @tile test 46224 4 (by kernel_check_true)

private theorem tile46228 : Holds test 46228 46232 :=
  @tile test 46228 4 (by kernel_check_true)

private theorem tile46232 : Holds test 46232 46236 :=
  @tile test 46232 4 (by kernel_check_true)

private theorem tile46236 : Holds test 46236 46240 :=
  @tile test 46236 4 (by kernel_check_true)

private theorem tile46240 : Holds test 46240 46244 :=
  @tile test 46240 4 (by kernel_check_true)

private theorem tile46244 : Holds test 46244 46248 :=
  @tile test 46244 4 (by kernel_check_true)

private theorem tile46248 : Holds test 46248 46252 :=
  @tile test 46248 4 (by kernel_check_true)

private theorem tile46252 : Holds test 46252 46256 :=
  @tile test 46252 4 (by kernel_check_true)

private theorem tile46256 : Holds test 46256 46260 :=
  @tile test 46256 4 (by kernel_check_true)

private theorem tile46260 : Holds test 46260 46264 :=
  @tile test 46260 4 (by kernel_check_true)

private theorem tile46264 : Holds test 46264 46268 :=
  @tile test 46264 4 (by kernel_check_true)

private theorem tile46268 : Holds test 46268 46272 :=
  @tile test 46268 4 (by kernel_check_true)

private theorem tile46272 : Holds test 46272 46276 :=
  @tile test 46272 4 (by kernel_check_true)

private theorem tile46276 : Holds test 46276 46280 :=
  @tile test 46276 4 (by kernel_check_true)

private theorem tile46280 : Holds test 46280 46284 :=
  @tile test 46280 4 (by kernel_check_true)

private theorem tile46284 : Holds test 46284 46288 :=
  @tile test 46284 4 (by kernel_check_true)

private theorem tile46288 : Holds test 46288 46292 :=
  @tile test 46288 4 (by kernel_check_true)

private theorem tile46292 : Holds test 46292 46296 :=
  @tile test 46292 4 (by kernel_check_true)

private theorem tile46296 : Holds test 46296 46300 :=
  @tile test 46296 4 (by kernel_check_true)

private theorem tile46300 : Holds test 46300 46304 :=
  @tile test 46300 4 (by kernel_check_true)

private theorem tile46304 : Holds test 46304 46308 :=
  @tile test 46304 4 (by kernel_check_true)

private theorem tile46308 : Holds test 46308 46312 :=
  @tile test 46308 4 (by kernel_check_true)

private theorem tile46312 : Holds test 46312 46316 :=
  @tile test 46312 4 (by kernel_check_true)

private theorem tile46316 : Holds test 46316 46320 :=
  @tile test 46316 4 (by kernel_check_true)

private theorem tile46320 : Holds test 46320 46324 :=
  @tile test 46320 4 (by kernel_check_true)

private theorem tile46324 : Holds test 46324 46328 :=
  @tile test 46324 4 (by kernel_check_true)

private theorem tile46328 : Holds test 46328 46332 :=
  @tile test 46328 4 (by kernel_check_true)

private theorem tile46332 : Holds test 46332 46336 :=
  @tile test 46332 4 (by kernel_check_true)

theorem rows46080 : Holds test 46080 46336 :=
  (join (join (join (join (join (join tile46080 tile46084) (join tile46088 tile46092)) (join (join tile46096 tile46100) (join tile46104 tile46108))) (join (join (join tile46112 tile46116) (join tile46120 tile46124)) (join (join tile46128 tile46132) (join tile46136 tile46140)))) (join (join (join (join tile46144 tile46148) (join tile46152 tile46156)) (join (join tile46160 tile46164) (join tile46168 tile46172))) (join (join (join tile46176 tile46180) (join tile46184 tile46188)) (join (join tile46192 tile46196) (join tile46200 tile46204))))) (join (join (join (join (join tile46208 tile46212) (join tile46216 tile46220)) (join (join tile46224 tile46228) (join tile46232 tile46236))) (join (join (join tile46240 tile46244) (join tile46248 tile46252)) (join (join tile46256 tile46260) (join tile46264 tile46268)))) (join (join (join (join tile46272 tile46276) (join tile46280 tile46284)) (join (join tile46288 tile46292) (join tile46296 tile46300))) (join (join (join tile46304 tile46308) (join tile46312 tile46316)) (join (join tile46320 tile46324) (join tile46328 tile46332))))))

end Levine.RankThreeLowModel
