import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile26112 : Holds test 26112 26116 :=
  @tile test 26112 4 (by kernel_check_true)

private theorem tile26116 : Holds test 26116 26120 :=
  @tile test 26116 4 (by kernel_check_true)

private theorem tile26120 : Holds test 26120 26124 :=
  @tile test 26120 4 (by kernel_check_true)

private theorem tile26124 : Holds test 26124 26128 :=
  @tile test 26124 4 (by kernel_check_true)

private theorem tile26128 : Holds test 26128 26132 :=
  @tile test 26128 4 (by kernel_check_true)

private theorem tile26132 : Holds test 26132 26136 :=
  @tile test 26132 4 (by kernel_check_true)

private theorem tile26136 : Holds test 26136 26140 :=
  @tile test 26136 4 (by kernel_check_true)

private theorem tile26140 : Holds test 26140 26144 :=
  @tile test 26140 4 (by kernel_check_true)

private theorem tile26144 : Holds test 26144 26148 :=
  @tile test 26144 4 (by kernel_check_true)

private theorem tile26148 : Holds test 26148 26152 :=
  @tile test 26148 4 (by kernel_check_true)

private theorem tile26152 : Holds test 26152 26156 :=
  @tile test 26152 4 (by kernel_check_true)

private theorem tile26156 : Holds test 26156 26160 :=
  @tile test 26156 4 (by kernel_check_true)

private theorem tile26160 : Holds test 26160 26164 :=
  @tile test 26160 4 (by kernel_check_true)

private theorem tile26164 : Holds test 26164 26168 :=
  @tile test 26164 4 (by kernel_check_true)

private theorem tile26168 : Holds test 26168 26172 :=
  @tile test 26168 4 (by kernel_check_true)

private theorem tile26172 : Holds test 26172 26176 :=
  @tile test 26172 4 (by kernel_check_true)

private theorem tile26176 : Holds test 26176 26180 :=
  @tile test 26176 4 (by kernel_check_true)

private theorem tile26180 : Holds test 26180 26184 :=
  @tile test 26180 4 (by kernel_check_true)

private theorem tile26184 : Holds test 26184 26188 :=
  @tile test 26184 4 (by kernel_check_true)

private theorem tile26188 : Holds test 26188 26192 :=
  @tile test 26188 4 (by kernel_check_true)

private theorem tile26192 : Holds test 26192 26196 :=
  @tile test 26192 4 (by kernel_check_true)

private theorem tile26196 : Holds test 26196 26200 :=
  @tile test 26196 4 (by kernel_check_true)

private theorem tile26200 : Holds test 26200 26204 :=
  @tile test 26200 4 (by kernel_check_true)

private theorem tile26204 : Holds test 26204 26208 :=
  @tile test 26204 4 (by kernel_check_true)

private theorem tile26208 : Holds test 26208 26212 :=
  @tile test 26208 4 (by kernel_check_true)

private theorem tile26212 : Holds test 26212 26216 :=
  @tile test 26212 4 (by kernel_check_true)

private theorem tile26216 : Holds test 26216 26220 :=
  @tile test 26216 4 (by kernel_check_true)

private theorem tile26220 : Holds test 26220 26224 :=
  @tile test 26220 4 (by kernel_check_true)

private theorem tile26224 : Holds test 26224 26228 :=
  @tile test 26224 4 (by kernel_check_true)

private theorem tile26228 : Holds test 26228 26232 :=
  @tile test 26228 4 (by kernel_check_true)

private theorem tile26232 : Holds test 26232 26236 :=
  @tile test 26232 4 (by kernel_check_true)

private theorem tile26236 : Holds test 26236 26240 :=
  @tile test 26236 4 (by kernel_check_true)

private theorem tile26240 : Holds test 26240 26244 :=
  @tile test 26240 4 (by kernel_check_true)

private theorem tile26244 : Holds test 26244 26248 :=
  @tile test 26244 4 (by kernel_check_true)

private theorem tile26248 : Holds test 26248 26252 :=
  @tile test 26248 4 (by kernel_check_true)

private theorem tile26252 : Holds test 26252 26256 :=
  @tile test 26252 4 (by kernel_check_true)

private theorem tile26256 : Holds test 26256 26260 :=
  @tile test 26256 4 (by kernel_check_true)

private theorem tile26260 : Holds test 26260 26264 :=
  @tile test 26260 4 (by kernel_check_true)

private theorem tile26264 : Holds test 26264 26268 :=
  @tile test 26264 4 (by kernel_check_true)

private theorem tile26268 : Holds test 26268 26272 :=
  @tile test 26268 4 (by kernel_check_true)

private theorem tile26272 : Holds test 26272 26276 :=
  @tile test 26272 4 (by kernel_check_true)

private theorem tile26276 : Holds test 26276 26280 :=
  @tile test 26276 4 (by kernel_check_true)

private theorem tile26280 : Holds test 26280 26284 :=
  @tile test 26280 4 (by kernel_check_true)

private theorem tile26284 : Holds test 26284 26288 :=
  @tile test 26284 4 (by kernel_check_true)

private theorem tile26288 : Holds test 26288 26292 :=
  @tile test 26288 4 (by kernel_check_true)

private theorem tile26292 : Holds test 26292 26296 :=
  @tile test 26292 4 (by kernel_check_true)

private theorem tile26296 : Holds test 26296 26300 :=
  @tile test 26296 4 (by kernel_check_true)

private theorem tile26300 : Holds test 26300 26304 :=
  @tile test 26300 4 (by kernel_check_true)

private theorem tile26304 : Holds test 26304 26308 :=
  @tile test 26304 4 (by kernel_check_true)

private theorem tile26308 : Holds test 26308 26312 :=
  @tile test 26308 4 (by kernel_check_true)

private theorem tile26312 : Holds test 26312 26316 :=
  @tile test 26312 4 (by kernel_check_true)

private theorem tile26316 : Holds test 26316 26320 :=
  @tile test 26316 4 (by kernel_check_true)

private theorem tile26320 : Holds test 26320 26324 :=
  @tile test 26320 4 (by kernel_check_true)

private theorem tile26324 : Holds test 26324 26328 :=
  @tile test 26324 4 (by kernel_check_true)

private theorem tile26328 : Holds test 26328 26332 :=
  @tile test 26328 4 (by kernel_check_true)

private theorem tile26332 : Holds test 26332 26336 :=
  @tile test 26332 4 (by kernel_check_true)

private theorem tile26336 : Holds test 26336 26340 :=
  @tile test 26336 4 (by kernel_check_true)

private theorem tile26340 : Holds test 26340 26344 :=
  @tile test 26340 4 (by kernel_check_true)

private theorem tile26344 : Holds test 26344 26348 :=
  @tile test 26344 4 (by kernel_check_true)

private theorem tile26348 : Holds test 26348 26352 :=
  @tile test 26348 4 (by kernel_check_true)

private theorem tile26352 : Holds test 26352 26356 :=
  @tile test 26352 4 (by kernel_check_true)

private theorem tile26356 : Holds test 26356 26360 :=
  @tile test 26356 4 (by kernel_check_true)

private theorem tile26360 : Holds test 26360 26364 :=
  @tile test 26360 4 (by kernel_check_true)

private theorem tile26364 : Holds test 26364 26368 :=
  @tile test 26364 4 (by kernel_check_true)

theorem rows26112 : Holds test 26112 26368 :=
  (join (join (join (join (join (join tile26112 tile26116) (join tile26120 tile26124)) (join (join tile26128 tile26132) (join tile26136 tile26140))) (join (join (join tile26144 tile26148) (join tile26152 tile26156)) (join (join tile26160 tile26164) (join tile26168 tile26172)))) (join (join (join (join tile26176 tile26180) (join tile26184 tile26188)) (join (join tile26192 tile26196) (join tile26200 tile26204))) (join (join (join tile26208 tile26212) (join tile26216 tile26220)) (join (join tile26224 tile26228) (join tile26232 tile26236))))) (join (join (join (join (join tile26240 tile26244) (join tile26248 tile26252)) (join (join tile26256 tile26260) (join tile26264 tile26268))) (join (join (join tile26272 tile26276) (join tile26280 tile26284)) (join (join tile26288 tile26292) (join tile26296 tile26300)))) (join (join (join (join tile26304 tile26308) (join tile26312 tile26316)) (join (join tile26320 tile26324) (join tile26328 tile26332))) (join (join (join tile26336 tile26340) (join tile26344 tile26348)) (join (join tile26352 tile26356) (join tile26360 tile26364))))))

end Levine.RankThreeLowModel
