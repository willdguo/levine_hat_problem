import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile16128 : Holds test 16128 16132 :=
  @tile test 16128 4 (by kernel_check_true)

private theorem tile16132 : Holds test 16132 16136 :=
  @tile test 16132 4 (by kernel_check_true)

private theorem tile16136 : Holds test 16136 16140 :=
  @tile test 16136 4 (by kernel_check_true)

private theorem tile16140 : Holds test 16140 16144 :=
  @tile test 16140 4 (by kernel_check_true)

private theorem tile16144 : Holds test 16144 16148 :=
  @tile test 16144 4 (by kernel_check_true)

private theorem tile16148 : Holds test 16148 16152 :=
  @tile test 16148 4 (by kernel_check_true)

private theorem tile16152 : Holds test 16152 16156 :=
  @tile test 16152 4 (by kernel_check_true)

private theorem tile16156 : Holds test 16156 16160 :=
  @tile test 16156 4 (by kernel_check_true)

private theorem tile16160 : Holds test 16160 16164 :=
  @tile test 16160 4 (by kernel_check_true)

private theorem tile16164 : Holds test 16164 16168 :=
  @tile test 16164 4 (by kernel_check_true)

private theorem tile16168 : Holds test 16168 16172 :=
  @tile test 16168 4 (by kernel_check_true)

private theorem tile16172 : Holds test 16172 16176 :=
  @tile test 16172 4 (by kernel_check_true)

private theorem tile16176 : Holds test 16176 16180 :=
  @tile test 16176 4 (by kernel_check_true)

private theorem tile16180 : Holds test 16180 16184 :=
  @tile test 16180 4 (by kernel_check_true)

private theorem tile16184 : Holds test 16184 16188 :=
  @tile test 16184 4 (by kernel_check_true)

private theorem tile16188 : Holds test 16188 16192 :=
  @tile test 16188 4 (by kernel_check_true)

private theorem tile16192 : Holds test 16192 16196 :=
  @tile test 16192 4 (by kernel_check_true)

private theorem tile16196 : Holds test 16196 16200 :=
  @tile test 16196 4 (by kernel_check_true)

private theorem tile16200 : Holds test 16200 16204 :=
  @tile test 16200 4 (by kernel_check_true)

private theorem tile16204 : Holds test 16204 16208 :=
  @tile test 16204 4 (by kernel_check_true)

private theorem tile16208 : Holds test 16208 16212 :=
  @tile test 16208 4 (by kernel_check_true)

private theorem tile16212 : Holds test 16212 16216 :=
  @tile test 16212 4 (by kernel_check_true)

private theorem tile16216 : Holds test 16216 16220 :=
  @tile test 16216 4 (by kernel_check_true)

private theorem tile16220 : Holds test 16220 16224 :=
  @tile test 16220 4 (by kernel_check_true)

private theorem tile16224 : Holds test 16224 16228 :=
  @tile test 16224 4 (by kernel_check_true)

private theorem tile16228 : Holds test 16228 16232 :=
  @tile test 16228 4 (by kernel_check_true)

private theorem tile16232 : Holds test 16232 16236 :=
  @tile test 16232 4 (by kernel_check_true)

private theorem tile16236 : Holds test 16236 16240 :=
  @tile test 16236 4 (by kernel_check_true)

private theorem tile16240 : Holds test 16240 16244 :=
  @tile test 16240 4 (by kernel_check_true)

private theorem tile16244 : Holds test 16244 16248 :=
  @tile test 16244 4 (by kernel_check_true)

private theorem tile16248 : Holds test 16248 16252 :=
  @tile test 16248 4 (by kernel_check_true)

private theorem tile16252 : Holds test 16252 16256 :=
  @tile test 16252 4 (by kernel_check_true)

private theorem tile16256 : Holds test 16256 16260 :=
  @tile test 16256 4 (by kernel_check_true)

private theorem tile16260 : Holds test 16260 16264 :=
  @tile test 16260 4 (by kernel_check_true)

private theorem tile16264 : Holds test 16264 16268 :=
  @tile test 16264 4 (by kernel_check_true)

private theorem tile16268 : Holds test 16268 16272 :=
  @tile test 16268 4 (by kernel_check_true)

private theorem tile16272 : Holds test 16272 16276 :=
  @tile test 16272 4 (by kernel_check_true)

private theorem tile16276 : Holds test 16276 16280 :=
  @tile test 16276 4 (by kernel_check_true)

private theorem tile16280 : Holds test 16280 16284 :=
  @tile test 16280 4 (by kernel_check_true)

private theorem tile16284 : Holds test 16284 16288 :=
  @tile test 16284 4 (by kernel_check_true)

private theorem tile16288 : Holds test 16288 16292 :=
  @tile test 16288 4 (by kernel_check_true)

private theorem tile16292 : Holds test 16292 16296 :=
  @tile test 16292 4 (by kernel_check_true)

private theorem tile16296 : Holds test 16296 16300 :=
  @tile test 16296 4 (by kernel_check_true)

private theorem tile16300 : Holds test 16300 16304 :=
  @tile test 16300 4 (by kernel_check_true)

private theorem tile16304 : Holds test 16304 16308 :=
  @tile test 16304 4 (by kernel_check_true)

private theorem tile16308 : Holds test 16308 16312 :=
  @tile test 16308 4 (by kernel_check_true)

private theorem tile16312 : Holds test 16312 16316 :=
  @tile test 16312 4 (by kernel_check_true)

private theorem tile16316 : Holds test 16316 16320 :=
  @tile test 16316 4 (by kernel_check_true)

private theorem tile16320 : Holds test 16320 16324 :=
  @tile test 16320 4 (by kernel_check_true)

private theorem tile16324 : Holds test 16324 16328 :=
  @tile test 16324 4 (by kernel_check_true)

private theorem tile16328 : Holds test 16328 16332 :=
  @tile test 16328 4 (by kernel_check_true)

private theorem tile16332 : Holds test 16332 16336 :=
  @tile test 16332 4 (by kernel_check_true)

private theorem tile16336 : Holds test 16336 16340 :=
  @tile test 16336 4 (by kernel_check_true)

private theorem tile16340 : Holds test 16340 16344 :=
  @tile test 16340 4 (by kernel_check_true)

private theorem tile16344 : Holds test 16344 16348 :=
  @tile test 16344 4 (by kernel_check_true)

private theorem tile16348 : Holds test 16348 16352 :=
  @tile test 16348 4 (by kernel_check_true)

private theorem tile16352 : Holds test 16352 16356 :=
  @tile test 16352 4 (by kernel_check_true)

private theorem tile16356 : Holds test 16356 16360 :=
  @tile test 16356 4 (by kernel_check_true)

private theorem tile16360 : Holds test 16360 16364 :=
  @tile test 16360 4 (by kernel_check_true)

private theorem tile16364 : Holds test 16364 16368 :=
  @tile test 16364 4 (by kernel_check_true)

private theorem tile16368 : Holds test 16368 16372 :=
  @tile test 16368 4 (by kernel_check_true)

private theorem tile16372 : Holds test 16372 16376 :=
  @tile test 16372 4 (by kernel_check_true)

private theorem tile16376 : Holds test 16376 16380 :=
  @tile test 16376 4 (by kernel_check_true)

private theorem tile16380 : Holds test 16380 16384 :=
  @tile test 16380 4 (by kernel_check_true)

theorem rows16128 : Holds test 16128 16384 :=
  (join (join (join (join (join (join tile16128 tile16132) (join tile16136 tile16140)) (join (join tile16144 tile16148) (join tile16152 tile16156))) (join (join (join tile16160 tile16164) (join tile16168 tile16172)) (join (join tile16176 tile16180) (join tile16184 tile16188)))) (join (join (join (join tile16192 tile16196) (join tile16200 tile16204)) (join (join tile16208 tile16212) (join tile16216 tile16220))) (join (join (join tile16224 tile16228) (join tile16232 tile16236)) (join (join tile16240 tile16244) (join tile16248 tile16252))))) (join (join (join (join (join tile16256 tile16260) (join tile16264 tile16268)) (join (join tile16272 tile16276) (join tile16280 tile16284))) (join (join (join tile16288 tile16292) (join tile16296 tile16300)) (join (join tile16304 tile16308) (join tile16312 tile16316)))) (join (join (join (join tile16320 tile16324) (join tile16328 tile16332)) (join (join tile16336 tile16340) (join tile16344 tile16348))) (join (join (join tile16352 tile16356) (join tile16360 tile16364)) (join (join tile16368 tile16372) (join tile16376 tile16380))))))

end Levine.RankThreeLowModel
