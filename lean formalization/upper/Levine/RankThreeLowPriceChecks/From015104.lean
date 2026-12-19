import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile15104 : Holds test 15104 15108 :=
  @tile test 15104 4 (by kernel_check_true)

private theorem tile15108 : Holds test 15108 15112 :=
  @tile test 15108 4 (by kernel_check_true)

private theorem tile15112 : Holds test 15112 15116 :=
  @tile test 15112 4 (by kernel_check_true)

private theorem tile15116 : Holds test 15116 15120 :=
  @tile test 15116 4 (by kernel_check_true)

private theorem tile15120 : Holds test 15120 15124 :=
  @tile test 15120 4 (by kernel_check_true)

private theorem tile15124 : Holds test 15124 15128 :=
  @tile test 15124 4 (by kernel_check_true)

private theorem tile15128 : Holds test 15128 15132 :=
  @tile test 15128 4 (by kernel_check_true)

private theorem tile15132 : Holds test 15132 15136 :=
  @tile test 15132 4 (by kernel_check_true)

private theorem tile15136 : Holds test 15136 15140 :=
  @tile test 15136 4 (by kernel_check_true)

private theorem tile15140 : Holds test 15140 15144 :=
  @tile test 15140 4 (by kernel_check_true)

private theorem tile15144 : Holds test 15144 15148 :=
  @tile test 15144 4 (by kernel_check_true)

private theorem tile15148 : Holds test 15148 15152 :=
  @tile test 15148 4 (by kernel_check_true)

private theorem tile15152 : Holds test 15152 15156 :=
  @tile test 15152 4 (by kernel_check_true)

private theorem tile15156 : Holds test 15156 15160 :=
  @tile test 15156 4 (by kernel_check_true)

private theorem tile15160 : Holds test 15160 15164 :=
  @tile test 15160 4 (by kernel_check_true)

private theorem tile15164 : Holds test 15164 15168 :=
  @tile test 15164 4 (by kernel_check_true)

private theorem tile15168 : Holds test 15168 15172 :=
  @tile test 15168 4 (by kernel_check_true)

private theorem tile15172 : Holds test 15172 15176 :=
  @tile test 15172 4 (by kernel_check_true)

private theorem tile15176 : Holds test 15176 15180 :=
  @tile test 15176 4 (by kernel_check_true)

private theorem tile15180 : Holds test 15180 15184 :=
  @tile test 15180 4 (by kernel_check_true)

private theorem tile15184 : Holds test 15184 15188 :=
  @tile test 15184 4 (by kernel_check_true)

private theorem tile15188 : Holds test 15188 15192 :=
  @tile test 15188 4 (by kernel_check_true)

private theorem tile15192 : Holds test 15192 15196 :=
  @tile test 15192 4 (by kernel_check_true)

private theorem tile15196 : Holds test 15196 15200 :=
  @tile test 15196 4 (by kernel_check_true)

private theorem tile15200 : Holds test 15200 15204 :=
  @tile test 15200 4 (by kernel_check_true)

private theorem tile15204 : Holds test 15204 15208 :=
  @tile test 15204 4 (by kernel_check_true)

private theorem tile15208 : Holds test 15208 15212 :=
  @tile test 15208 4 (by kernel_check_true)

private theorem tile15212 : Holds test 15212 15216 :=
  @tile test 15212 4 (by kernel_check_true)

private theorem tile15216 : Holds test 15216 15220 :=
  @tile test 15216 4 (by kernel_check_true)

private theorem tile15220 : Holds test 15220 15224 :=
  @tile test 15220 4 (by kernel_check_true)

private theorem tile15224 : Holds test 15224 15228 :=
  @tile test 15224 4 (by kernel_check_true)

private theorem tile15228 : Holds test 15228 15232 :=
  @tile test 15228 4 (by kernel_check_true)

private theorem tile15232 : Holds test 15232 15236 :=
  @tile test 15232 4 (by kernel_check_true)

private theorem tile15236 : Holds test 15236 15240 :=
  @tile test 15236 4 (by kernel_check_true)

private theorem tile15240 : Holds test 15240 15244 :=
  @tile test 15240 4 (by kernel_check_true)

private theorem tile15244 : Holds test 15244 15248 :=
  @tile test 15244 4 (by kernel_check_true)

private theorem tile15248 : Holds test 15248 15252 :=
  @tile test 15248 4 (by kernel_check_true)

private theorem tile15252 : Holds test 15252 15256 :=
  @tile test 15252 4 (by kernel_check_true)

private theorem tile15256 : Holds test 15256 15260 :=
  @tile test 15256 4 (by kernel_check_true)

private theorem tile15260 : Holds test 15260 15264 :=
  @tile test 15260 4 (by kernel_check_true)

private theorem tile15264 : Holds test 15264 15268 :=
  @tile test 15264 4 (by kernel_check_true)

private theorem tile15268 : Holds test 15268 15272 :=
  @tile test 15268 4 (by kernel_check_true)

private theorem tile15272 : Holds test 15272 15276 :=
  @tile test 15272 4 (by kernel_check_true)

private theorem tile15276 : Holds test 15276 15280 :=
  @tile test 15276 4 (by kernel_check_true)

private theorem tile15280 : Holds test 15280 15284 :=
  @tile test 15280 4 (by kernel_check_true)

private theorem tile15284 : Holds test 15284 15288 :=
  @tile test 15284 4 (by kernel_check_true)

private theorem tile15288 : Holds test 15288 15292 :=
  @tile test 15288 4 (by kernel_check_true)

private theorem tile15292 : Holds test 15292 15296 :=
  @tile test 15292 4 (by kernel_check_true)

private theorem tile15296 : Holds test 15296 15300 :=
  @tile test 15296 4 (by kernel_check_true)

private theorem tile15300 : Holds test 15300 15304 :=
  @tile test 15300 4 (by kernel_check_true)

private theorem tile15304 : Holds test 15304 15308 :=
  @tile test 15304 4 (by kernel_check_true)

private theorem tile15308 : Holds test 15308 15312 :=
  @tile test 15308 4 (by kernel_check_true)

private theorem tile15312 : Holds test 15312 15316 :=
  @tile test 15312 4 (by kernel_check_true)

private theorem tile15316 : Holds test 15316 15320 :=
  @tile test 15316 4 (by kernel_check_true)

private theorem tile15320 : Holds test 15320 15324 :=
  @tile test 15320 4 (by kernel_check_true)

private theorem tile15324 : Holds test 15324 15328 :=
  @tile test 15324 4 (by kernel_check_true)

private theorem tile15328 : Holds test 15328 15332 :=
  @tile test 15328 4 (by kernel_check_true)

private theorem tile15332 : Holds test 15332 15336 :=
  @tile test 15332 4 (by kernel_check_true)

private theorem tile15336 : Holds test 15336 15340 :=
  @tile test 15336 4 (by kernel_check_true)

private theorem tile15340 : Holds test 15340 15344 :=
  @tile test 15340 4 (by kernel_check_true)

private theorem tile15344 : Holds test 15344 15348 :=
  @tile test 15344 4 (by kernel_check_true)

private theorem tile15348 : Holds test 15348 15352 :=
  @tile test 15348 4 (by kernel_check_true)

private theorem tile15352 : Holds test 15352 15356 :=
  @tile test 15352 4 (by kernel_check_true)

private theorem tile15356 : Holds test 15356 15360 :=
  @tile test 15356 4 (by kernel_check_true)

theorem rows15104 : Holds test 15104 15360 :=
  (join (join (join (join (join (join tile15104 tile15108) (join tile15112 tile15116)) (join (join tile15120 tile15124) (join tile15128 tile15132))) (join (join (join tile15136 tile15140) (join tile15144 tile15148)) (join (join tile15152 tile15156) (join tile15160 tile15164)))) (join (join (join (join tile15168 tile15172) (join tile15176 tile15180)) (join (join tile15184 tile15188) (join tile15192 tile15196))) (join (join (join tile15200 tile15204) (join tile15208 tile15212)) (join (join tile15216 tile15220) (join tile15224 tile15228))))) (join (join (join (join (join tile15232 tile15236) (join tile15240 tile15244)) (join (join tile15248 tile15252) (join tile15256 tile15260))) (join (join (join tile15264 tile15268) (join tile15272 tile15276)) (join (join tile15280 tile15284) (join tile15288 tile15292)))) (join (join (join (join tile15296 tile15300) (join tile15304 tile15308)) (join (join tile15312 tile15316) (join tile15320 tile15324))) (join (join (join tile15328 tile15332) (join tile15336 tile15340)) (join (join tile15344 tile15348) (join tile15352 tile15356))))))

end Levine.RankThreeLowModel
