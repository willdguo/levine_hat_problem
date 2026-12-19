import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile48128 : Holds test 48128 48132 :=
  @tile test 48128 4 (by kernel_check_true)

private theorem tile48132 : Holds test 48132 48136 :=
  @tile test 48132 4 (by kernel_check_true)

private theorem tile48136 : Holds test 48136 48140 :=
  @tile test 48136 4 (by kernel_check_true)

private theorem tile48140 : Holds test 48140 48144 :=
  @tile test 48140 4 (by kernel_check_true)

private theorem tile48144 : Holds test 48144 48148 :=
  @tile test 48144 4 (by kernel_check_true)

private theorem tile48148 : Holds test 48148 48152 :=
  @tile test 48148 4 (by kernel_check_true)

private theorem tile48152 : Holds test 48152 48156 :=
  @tile test 48152 4 (by kernel_check_true)

private theorem tile48156 : Holds test 48156 48160 :=
  @tile test 48156 4 (by kernel_check_true)

private theorem tile48160 : Holds test 48160 48164 :=
  @tile test 48160 4 (by kernel_check_true)

private theorem tile48164 : Holds test 48164 48168 :=
  @tile test 48164 4 (by kernel_check_true)

private theorem tile48168 : Holds test 48168 48172 :=
  @tile test 48168 4 (by kernel_check_true)

private theorem tile48172 : Holds test 48172 48176 :=
  @tile test 48172 4 (by kernel_check_true)

private theorem tile48176 : Holds test 48176 48180 :=
  @tile test 48176 4 (by kernel_check_true)

private theorem tile48180 : Holds test 48180 48184 :=
  @tile test 48180 4 (by kernel_check_true)

private theorem tile48184 : Holds test 48184 48188 :=
  @tile test 48184 4 (by kernel_check_true)

private theorem tile48188 : Holds test 48188 48192 :=
  @tile test 48188 4 (by kernel_check_true)

private theorem tile48192 : Holds test 48192 48196 :=
  @tile test 48192 4 (by kernel_check_true)

private theorem tile48196 : Holds test 48196 48200 :=
  @tile test 48196 4 (by kernel_check_true)

private theorem tile48200 : Holds test 48200 48204 :=
  @tile test 48200 4 (by kernel_check_true)

private theorem tile48204 : Holds test 48204 48208 :=
  @tile test 48204 4 (by kernel_check_true)

private theorem tile48208 : Holds test 48208 48212 :=
  @tile test 48208 4 (by kernel_check_true)

private theorem tile48212 : Holds test 48212 48216 :=
  @tile test 48212 4 (by kernel_check_true)

private theorem tile48216 : Holds test 48216 48220 :=
  @tile test 48216 4 (by kernel_check_true)

private theorem tile48220 : Holds test 48220 48224 :=
  @tile test 48220 4 (by kernel_check_true)

private theorem tile48224 : Holds test 48224 48228 :=
  @tile test 48224 4 (by kernel_check_true)

private theorem tile48228 : Holds test 48228 48232 :=
  @tile test 48228 4 (by kernel_check_true)

private theorem tile48232 : Holds test 48232 48236 :=
  @tile test 48232 4 (by kernel_check_true)

private theorem tile48236 : Holds test 48236 48240 :=
  @tile test 48236 4 (by kernel_check_true)

private theorem tile48240 : Holds test 48240 48244 :=
  @tile test 48240 4 (by kernel_check_true)

private theorem tile48244 : Holds test 48244 48248 :=
  @tile test 48244 4 (by kernel_check_true)

private theorem tile48248 : Holds test 48248 48252 :=
  @tile test 48248 4 (by kernel_check_true)

private theorem tile48252 : Holds test 48252 48256 :=
  @tile test 48252 4 (by kernel_check_true)

private theorem tile48256 : Holds test 48256 48260 :=
  @tile test 48256 4 (by kernel_check_true)

private theorem tile48260 : Holds test 48260 48264 :=
  @tile test 48260 4 (by kernel_check_true)

private theorem tile48264 : Holds test 48264 48268 :=
  @tile test 48264 4 (by kernel_check_true)

private theorem tile48268 : Holds test 48268 48272 :=
  @tile test 48268 4 (by kernel_check_true)

private theorem tile48272 : Holds test 48272 48276 :=
  @tile test 48272 4 (by kernel_check_true)

private theorem tile48276 : Holds test 48276 48280 :=
  @tile test 48276 4 (by kernel_check_true)

private theorem tile48280 : Holds test 48280 48284 :=
  @tile test 48280 4 (by kernel_check_true)

private theorem tile48284 : Holds test 48284 48288 :=
  @tile test 48284 4 (by kernel_check_true)

private theorem tile48288 : Holds test 48288 48292 :=
  @tile test 48288 4 (by kernel_check_true)

private theorem tile48292 : Holds test 48292 48296 :=
  @tile test 48292 4 (by kernel_check_true)

private theorem tile48296 : Holds test 48296 48300 :=
  @tile test 48296 4 (by kernel_check_true)

private theorem tile48300 : Holds test 48300 48304 :=
  @tile test 48300 4 (by kernel_check_true)

private theorem tile48304 : Holds test 48304 48308 :=
  @tile test 48304 4 (by kernel_check_true)

private theorem tile48308 : Holds test 48308 48312 :=
  @tile test 48308 4 (by kernel_check_true)

private theorem tile48312 : Holds test 48312 48316 :=
  @tile test 48312 4 (by kernel_check_true)

private theorem tile48316 : Holds test 48316 48320 :=
  @tile test 48316 4 (by kernel_check_true)

private theorem tile48320 : Holds test 48320 48324 :=
  @tile test 48320 4 (by kernel_check_true)

private theorem tile48324 : Holds test 48324 48328 :=
  @tile test 48324 4 (by kernel_check_true)

private theorem tile48328 : Holds test 48328 48332 :=
  @tile test 48328 4 (by kernel_check_true)

private theorem tile48332 : Holds test 48332 48336 :=
  @tile test 48332 4 (by kernel_check_true)

private theorem tile48336 : Holds test 48336 48340 :=
  @tile test 48336 4 (by kernel_check_true)

private theorem tile48340 : Holds test 48340 48344 :=
  @tile test 48340 4 (by kernel_check_true)

private theorem tile48344 : Holds test 48344 48348 :=
  @tile test 48344 4 (by kernel_check_true)

private theorem tile48348 : Holds test 48348 48352 :=
  @tile test 48348 4 (by kernel_check_true)

private theorem tile48352 : Holds test 48352 48356 :=
  @tile test 48352 4 (by kernel_check_true)

private theorem tile48356 : Holds test 48356 48360 :=
  @tile test 48356 4 (by kernel_check_true)

private theorem tile48360 : Holds test 48360 48364 :=
  @tile test 48360 4 (by kernel_check_true)

private theorem tile48364 : Holds test 48364 48368 :=
  @tile test 48364 4 (by kernel_check_true)

private theorem tile48368 : Holds test 48368 48372 :=
  @tile test 48368 4 (by kernel_check_true)

private theorem tile48372 : Holds test 48372 48376 :=
  @tile test 48372 4 (by kernel_check_true)

private theorem tile48376 : Holds test 48376 48380 :=
  @tile test 48376 4 (by kernel_check_true)

private theorem tile48380 : Holds test 48380 48384 :=
  @tile test 48380 4 (by kernel_check_true)

theorem rows48128 : Holds test 48128 48384 :=
  (join (join (join (join (join (join tile48128 tile48132) (join tile48136 tile48140)) (join (join tile48144 tile48148) (join tile48152 tile48156))) (join (join (join tile48160 tile48164) (join tile48168 tile48172)) (join (join tile48176 tile48180) (join tile48184 tile48188)))) (join (join (join (join tile48192 tile48196) (join tile48200 tile48204)) (join (join tile48208 tile48212) (join tile48216 tile48220))) (join (join (join tile48224 tile48228) (join tile48232 tile48236)) (join (join tile48240 tile48244) (join tile48248 tile48252))))) (join (join (join (join (join tile48256 tile48260) (join tile48264 tile48268)) (join (join tile48272 tile48276) (join tile48280 tile48284))) (join (join (join tile48288 tile48292) (join tile48296 tile48300)) (join (join tile48304 tile48308) (join tile48312 tile48316)))) (join (join (join (join tile48320 tile48324) (join tile48328 tile48332)) (join (join tile48336 tile48340) (join tile48344 tile48348))) (join (join (join tile48352 tile48356) (join tile48360 tile48364)) (join (join tile48368 tile48372) (join tile48376 tile48380))))))

end Levine.RankThreeLowModel
