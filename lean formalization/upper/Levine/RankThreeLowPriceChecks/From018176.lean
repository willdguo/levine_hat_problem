import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile18176 : Holds test 18176 18180 :=
  @tile test 18176 4 (by kernel_check_true)

private theorem tile18180 : Holds test 18180 18184 :=
  @tile test 18180 4 (by kernel_check_true)

private theorem tile18184 : Holds test 18184 18188 :=
  @tile test 18184 4 (by kernel_check_true)

private theorem tile18188 : Holds test 18188 18192 :=
  @tile test 18188 4 (by kernel_check_true)

private theorem tile18192 : Holds test 18192 18196 :=
  @tile test 18192 4 (by kernel_check_true)

private theorem tile18196 : Holds test 18196 18200 :=
  @tile test 18196 4 (by kernel_check_true)

private theorem tile18200 : Holds test 18200 18204 :=
  @tile test 18200 4 (by kernel_check_true)

private theorem tile18204 : Holds test 18204 18208 :=
  @tile test 18204 4 (by kernel_check_true)

private theorem tile18208 : Holds test 18208 18212 :=
  @tile test 18208 4 (by kernel_check_true)

private theorem tile18212 : Holds test 18212 18216 :=
  @tile test 18212 4 (by kernel_check_true)

private theorem tile18216 : Holds test 18216 18220 :=
  @tile test 18216 4 (by kernel_check_true)

private theorem tile18220 : Holds test 18220 18224 :=
  @tile test 18220 4 (by kernel_check_true)

private theorem tile18224 : Holds test 18224 18228 :=
  @tile test 18224 4 (by kernel_check_true)

private theorem tile18228 : Holds test 18228 18232 :=
  @tile test 18228 4 (by kernel_check_true)

private theorem tile18232 : Holds test 18232 18236 :=
  @tile test 18232 4 (by kernel_check_true)

private theorem tile18236 : Holds test 18236 18240 :=
  @tile test 18236 4 (by kernel_check_true)

private theorem tile18240 : Holds test 18240 18244 :=
  @tile test 18240 4 (by kernel_check_true)

private theorem tile18244 : Holds test 18244 18248 :=
  @tile test 18244 4 (by kernel_check_true)

private theorem tile18248 : Holds test 18248 18252 :=
  @tile test 18248 4 (by kernel_check_true)

private theorem tile18252 : Holds test 18252 18256 :=
  @tile test 18252 4 (by kernel_check_true)

private theorem tile18256 : Holds test 18256 18260 :=
  @tile test 18256 4 (by kernel_check_true)

private theorem tile18260 : Holds test 18260 18264 :=
  @tile test 18260 4 (by kernel_check_true)

private theorem tile18264 : Holds test 18264 18268 :=
  @tile test 18264 4 (by kernel_check_true)

private theorem tile18268 : Holds test 18268 18272 :=
  @tile test 18268 4 (by kernel_check_true)

private theorem tile18272 : Holds test 18272 18276 :=
  @tile test 18272 4 (by kernel_check_true)

private theorem tile18276 : Holds test 18276 18280 :=
  @tile test 18276 4 (by kernel_check_true)

private theorem tile18280 : Holds test 18280 18284 :=
  @tile test 18280 4 (by kernel_check_true)

private theorem tile18284 : Holds test 18284 18288 :=
  @tile test 18284 4 (by kernel_check_true)

private theorem tile18288 : Holds test 18288 18292 :=
  @tile test 18288 4 (by kernel_check_true)

private theorem tile18292 : Holds test 18292 18296 :=
  @tile test 18292 4 (by kernel_check_true)

private theorem tile18296 : Holds test 18296 18300 :=
  @tile test 18296 4 (by kernel_check_true)

private theorem tile18300 : Holds test 18300 18304 :=
  @tile test 18300 4 (by kernel_check_true)

private theorem tile18304 : Holds test 18304 18308 :=
  @tile test 18304 4 (by kernel_check_true)

private theorem tile18308 : Holds test 18308 18312 :=
  @tile test 18308 4 (by kernel_check_true)

private theorem tile18312 : Holds test 18312 18316 :=
  @tile test 18312 4 (by kernel_check_true)

private theorem tile18316 : Holds test 18316 18320 :=
  @tile test 18316 4 (by kernel_check_true)

private theorem tile18320 : Holds test 18320 18324 :=
  @tile test 18320 4 (by kernel_check_true)

private theorem tile18324 : Holds test 18324 18328 :=
  @tile test 18324 4 (by kernel_check_true)

private theorem tile18328 : Holds test 18328 18332 :=
  @tile test 18328 4 (by kernel_check_true)

private theorem tile18332 : Holds test 18332 18336 :=
  @tile test 18332 4 (by kernel_check_true)

private theorem tile18336 : Holds test 18336 18340 :=
  @tile test 18336 4 (by kernel_check_true)

private theorem tile18340 : Holds test 18340 18344 :=
  @tile test 18340 4 (by kernel_check_true)

private theorem tile18344 : Holds test 18344 18348 :=
  @tile test 18344 4 (by kernel_check_true)

private theorem tile18348 : Holds test 18348 18352 :=
  @tile test 18348 4 (by kernel_check_true)

private theorem tile18352 : Holds test 18352 18356 :=
  @tile test 18352 4 (by kernel_check_true)

private theorem tile18356 : Holds test 18356 18360 :=
  @tile test 18356 4 (by kernel_check_true)

private theorem tile18360 : Holds test 18360 18364 :=
  @tile test 18360 4 (by kernel_check_true)

private theorem tile18364 : Holds test 18364 18368 :=
  @tile test 18364 4 (by kernel_check_true)

private theorem tile18368 : Holds test 18368 18372 :=
  @tile test 18368 4 (by kernel_check_true)

private theorem tile18372 : Holds test 18372 18376 :=
  @tile test 18372 4 (by kernel_check_true)

private theorem tile18376 : Holds test 18376 18380 :=
  @tile test 18376 4 (by kernel_check_true)

private theorem tile18380 : Holds test 18380 18384 :=
  @tile test 18380 4 (by kernel_check_true)

private theorem tile18384 : Holds test 18384 18388 :=
  @tile test 18384 4 (by kernel_check_true)

private theorem tile18388 : Holds test 18388 18392 :=
  @tile test 18388 4 (by kernel_check_true)

private theorem tile18392 : Holds test 18392 18396 :=
  @tile test 18392 4 (by kernel_check_true)

private theorem tile18396 : Holds test 18396 18400 :=
  @tile test 18396 4 (by kernel_check_true)

private theorem tile18400 : Holds test 18400 18404 :=
  @tile test 18400 4 (by kernel_check_true)

private theorem tile18404 : Holds test 18404 18408 :=
  @tile test 18404 4 (by kernel_check_true)

private theorem tile18408 : Holds test 18408 18412 :=
  @tile test 18408 4 (by kernel_check_true)

private theorem tile18412 : Holds test 18412 18416 :=
  @tile test 18412 4 (by kernel_check_true)

private theorem tile18416 : Holds test 18416 18420 :=
  @tile test 18416 4 (by kernel_check_true)

private theorem tile18420 : Holds test 18420 18424 :=
  @tile test 18420 4 (by kernel_check_true)

private theorem tile18424 : Holds test 18424 18428 :=
  @tile test 18424 4 (by kernel_check_true)

private theorem tile18428 : Holds test 18428 18432 :=
  @tile test 18428 4 (by kernel_check_true)

theorem rows18176 : Holds test 18176 18432 :=
  (join (join (join (join (join (join tile18176 tile18180) (join tile18184 tile18188)) (join (join tile18192 tile18196) (join tile18200 tile18204))) (join (join (join tile18208 tile18212) (join tile18216 tile18220)) (join (join tile18224 tile18228) (join tile18232 tile18236)))) (join (join (join (join tile18240 tile18244) (join tile18248 tile18252)) (join (join tile18256 tile18260) (join tile18264 tile18268))) (join (join (join tile18272 tile18276) (join tile18280 tile18284)) (join (join tile18288 tile18292) (join tile18296 tile18300))))) (join (join (join (join (join tile18304 tile18308) (join tile18312 tile18316)) (join (join tile18320 tile18324) (join tile18328 tile18332))) (join (join (join tile18336 tile18340) (join tile18344 tile18348)) (join (join tile18352 tile18356) (join tile18360 tile18364)))) (join (join (join (join tile18368 tile18372) (join tile18376 tile18380)) (join (join tile18384 tile18388) (join tile18392 tile18396))) (join (join (join tile18400 tile18404) (join tile18408 tile18412)) (join (join tile18416 tile18420) (join tile18424 tile18428))))))

end Levine.RankThreeLowModel
