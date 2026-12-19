import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile30208 : Holds test 30208 30212 :=
  @tile test 30208 4 (by kernel_check_true)

private theorem tile30212 : Holds test 30212 30216 :=
  @tile test 30212 4 (by kernel_check_true)

private theorem tile30216 : Holds test 30216 30220 :=
  @tile test 30216 4 (by kernel_check_true)

private theorem tile30220 : Holds test 30220 30224 :=
  @tile test 30220 4 (by kernel_check_true)

private theorem tile30224 : Holds test 30224 30228 :=
  @tile test 30224 4 (by kernel_check_true)

private theorem tile30228 : Holds test 30228 30232 :=
  @tile test 30228 4 (by kernel_check_true)

private theorem tile30232 : Holds test 30232 30236 :=
  @tile test 30232 4 (by kernel_check_true)

private theorem tile30236 : Holds test 30236 30240 :=
  @tile test 30236 4 (by kernel_check_true)

private theorem tile30240 : Holds test 30240 30244 :=
  @tile test 30240 4 (by kernel_check_true)

private theorem tile30244 : Holds test 30244 30248 :=
  @tile test 30244 4 (by kernel_check_true)

private theorem tile30248 : Holds test 30248 30252 :=
  @tile test 30248 4 (by kernel_check_true)

private theorem tile30252 : Holds test 30252 30256 :=
  @tile test 30252 4 (by kernel_check_true)

private theorem tile30256 : Holds test 30256 30260 :=
  @tile test 30256 4 (by kernel_check_true)

private theorem tile30260 : Holds test 30260 30264 :=
  @tile test 30260 4 (by kernel_check_true)

private theorem tile30264 : Holds test 30264 30268 :=
  @tile test 30264 4 (by kernel_check_true)

private theorem tile30268 : Holds test 30268 30272 :=
  @tile test 30268 4 (by kernel_check_true)

private theorem tile30272 : Holds test 30272 30276 :=
  @tile test 30272 4 (by kernel_check_true)

private theorem tile30276 : Holds test 30276 30280 :=
  @tile test 30276 4 (by kernel_check_true)

private theorem tile30280 : Holds test 30280 30284 :=
  @tile test 30280 4 (by kernel_check_true)

private theorem tile30284 : Holds test 30284 30288 :=
  @tile test 30284 4 (by kernel_check_true)

private theorem tile30288 : Holds test 30288 30292 :=
  @tile test 30288 4 (by kernel_check_true)

private theorem tile30292 : Holds test 30292 30296 :=
  @tile test 30292 4 (by kernel_check_true)

private theorem tile30296 : Holds test 30296 30300 :=
  @tile test 30296 4 (by kernel_check_true)

private theorem tile30300 : Holds test 30300 30304 :=
  @tile test 30300 4 (by kernel_check_true)

private theorem tile30304 : Holds test 30304 30308 :=
  @tile test 30304 4 (by kernel_check_true)

private theorem tile30308 : Holds test 30308 30312 :=
  @tile test 30308 4 (by kernel_check_true)

private theorem tile30312 : Holds test 30312 30316 :=
  @tile test 30312 4 (by kernel_check_true)

private theorem tile30316 : Holds test 30316 30320 :=
  @tile test 30316 4 (by kernel_check_true)

private theorem tile30320 : Holds test 30320 30324 :=
  @tile test 30320 4 (by kernel_check_true)

private theorem tile30324 : Holds test 30324 30328 :=
  @tile test 30324 4 (by kernel_check_true)

private theorem tile30328 : Holds test 30328 30332 :=
  @tile test 30328 4 (by kernel_check_true)

private theorem tile30332 : Holds test 30332 30336 :=
  @tile test 30332 4 (by kernel_check_true)

private theorem tile30336 : Holds test 30336 30340 :=
  @tile test 30336 4 (by kernel_check_true)

private theorem tile30340 : Holds test 30340 30344 :=
  @tile test 30340 4 (by kernel_check_true)

private theorem tile30344 : Holds test 30344 30348 :=
  @tile test 30344 4 (by kernel_check_true)

private theorem tile30348 : Holds test 30348 30352 :=
  @tile test 30348 4 (by kernel_check_true)

private theorem tile30352 : Holds test 30352 30356 :=
  @tile test 30352 4 (by kernel_check_true)

private theorem tile30356 : Holds test 30356 30360 :=
  @tile test 30356 4 (by kernel_check_true)

private theorem tile30360 : Holds test 30360 30364 :=
  @tile test 30360 4 (by kernel_check_true)

private theorem tile30364 : Holds test 30364 30368 :=
  @tile test 30364 4 (by kernel_check_true)

private theorem tile30368 : Holds test 30368 30372 :=
  @tile test 30368 4 (by kernel_check_true)

private theorem tile30372 : Holds test 30372 30376 :=
  @tile test 30372 4 (by kernel_check_true)

private theorem tile30376 : Holds test 30376 30380 :=
  @tile test 30376 4 (by kernel_check_true)

private theorem tile30380 : Holds test 30380 30384 :=
  @tile test 30380 4 (by kernel_check_true)

private theorem tile30384 : Holds test 30384 30388 :=
  @tile test 30384 4 (by kernel_check_true)

private theorem tile30388 : Holds test 30388 30392 :=
  @tile test 30388 4 (by kernel_check_true)

private theorem tile30392 : Holds test 30392 30396 :=
  @tile test 30392 4 (by kernel_check_true)

private theorem tile30396 : Holds test 30396 30400 :=
  @tile test 30396 4 (by kernel_check_true)

private theorem tile30400 : Holds test 30400 30404 :=
  @tile test 30400 4 (by kernel_check_true)

private theorem tile30404 : Holds test 30404 30408 :=
  @tile test 30404 4 (by kernel_check_true)

private theorem tile30408 : Holds test 30408 30412 :=
  @tile test 30408 4 (by kernel_check_true)

private theorem tile30412 : Holds test 30412 30416 :=
  @tile test 30412 4 (by kernel_check_true)

private theorem tile30416 : Holds test 30416 30420 :=
  @tile test 30416 4 (by kernel_check_true)

private theorem tile30420 : Holds test 30420 30424 :=
  @tile test 30420 4 (by kernel_check_true)

private theorem tile30424 : Holds test 30424 30428 :=
  @tile test 30424 4 (by kernel_check_true)

private theorem tile30428 : Holds test 30428 30432 :=
  @tile test 30428 4 (by kernel_check_true)

private theorem tile30432 : Holds test 30432 30436 :=
  @tile test 30432 4 (by kernel_check_true)

private theorem tile30436 : Holds test 30436 30440 :=
  @tile test 30436 4 (by kernel_check_true)

private theorem tile30440 : Holds test 30440 30444 :=
  @tile test 30440 4 (by kernel_check_true)

private theorem tile30444 : Holds test 30444 30448 :=
  @tile test 30444 4 (by kernel_check_true)

private theorem tile30448 : Holds test 30448 30452 :=
  @tile test 30448 4 (by kernel_check_true)

private theorem tile30452 : Holds test 30452 30456 :=
  @tile test 30452 4 (by kernel_check_true)

private theorem tile30456 : Holds test 30456 30460 :=
  @tile test 30456 4 (by kernel_check_true)

private theorem tile30460 : Holds test 30460 30464 :=
  @tile test 30460 4 (by kernel_check_true)

theorem rows30208 : Holds test 30208 30464 :=
  (join (join (join (join (join (join tile30208 tile30212) (join tile30216 tile30220)) (join (join tile30224 tile30228) (join tile30232 tile30236))) (join (join (join tile30240 tile30244) (join tile30248 tile30252)) (join (join tile30256 tile30260) (join tile30264 tile30268)))) (join (join (join (join tile30272 tile30276) (join tile30280 tile30284)) (join (join tile30288 tile30292) (join tile30296 tile30300))) (join (join (join tile30304 tile30308) (join tile30312 tile30316)) (join (join tile30320 tile30324) (join tile30328 tile30332))))) (join (join (join (join (join tile30336 tile30340) (join tile30344 tile30348)) (join (join tile30352 tile30356) (join tile30360 tile30364))) (join (join (join tile30368 tile30372) (join tile30376 tile30380)) (join (join tile30384 tile30388) (join tile30392 tile30396)))) (join (join (join (join tile30400 tile30404) (join tile30408 tile30412)) (join (join tile30416 tile30420) (join tile30424 tile30428))) (join (join (join tile30432 tile30436) (join tile30440 tile30444)) (join (join tile30448 tile30452) (join tile30456 tile30460))))))

end Levine.RankThreeLowModel
