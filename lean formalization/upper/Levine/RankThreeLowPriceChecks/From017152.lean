import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile17152 : Holds test 17152 17156 :=
  @tile test 17152 4 (by kernel_check_true)

private theorem tile17156 : Holds test 17156 17160 :=
  @tile test 17156 4 (by kernel_check_true)

private theorem tile17160 : Holds test 17160 17164 :=
  @tile test 17160 4 (by kernel_check_true)

private theorem tile17164 : Holds test 17164 17168 :=
  @tile test 17164 4 (by kernel_check_true)

private theorem tile17168 : Holds test 17168 17172 :=
  @tile test 17168 4 (by kernel_check_true)

private theorem tile17172 : Holds test 17172 17176 :=
  @tile test 17172 4 (by kernel_check_true)

private theorem tile17176 : Holds test 17176 17180 :=
  @tile test 17176 4 (by kernel_check_true)

private theorem tile17180 : Holds test 17180 17184 :=
  @tile test 17180 4 (by kernel_check_true)

private theorem tile17184 : Holds test 17184 17188 :=
  @tile test 17184 4 (by kernel_check_true)

private theorem tile17188 : Holds test 17188 17192 :=
  @tile test 17188 4 (by kernel_check_true)

private theorem tile17192 : Holds test 17192 17196 :=
  @tile test 17192 4 (by kernel_check_true)

private theorem tile17196 : Holds test 17196 17200 :=
  @tile test 17196 4 (by kernel_check_true)

private theorem tile17200 : Holds test 17200 17204 :=
  @tile test 17200 4 (by kernel_check_true)

private theorem tile17204 : Holds test 17204 17208 :=
  @tile test 17204 4 (by kernel_check_true)

private theorem tile17208 : Holds test 17208 17212 :=
  @tile test 17208 4 (by kernel_check_true)

private theorem tile17212 : Holds test 17212 17216 :=
  @tile test 17212 4 (by kernel_check_true)

private theorem tile17216 : Holds test 17216 17220 :=
  @tile test 17216 4 (by kernel_check_true)

private theorem tile17220 : Holds test 17220 17224 :=
  @tile test 17220 4 (by kernel_check_true)

private theorem tile17224 : Holds test 17224 17228 :=
  @tile test 17224 4 (by kernel_check_true)

private theorem tile17228 : Holds test 17228 17232 :=
  @tile test 17228 4 (by kernel_check_true)

private theorem tile17232 : Holds test 17232 17236 :=
  @tile test 17232 4 (by kernel_check_true)

private theorem tile17236 : Holds test 17236 17240 :=
  @tile test 17236 4 (by kernel_check_true)

private theorem tile17240 : Holds test 17240 17244 :=
  @tile test 17240 4 (by kernel_check_true)

private theorem tile17244 : Holds test 17244 17248 :=
  @tile test 17244 4 (by kernel_check_true)

private theorem tile17248 : Holds test 17248 17252 :=
  @tile test 17248 4 (by kernel_check_true)

private theorem tile17252 : Holds test 17252 17256 :=
  @tile test 17252 4 (by kernel_check_true)

private theorem tile17256 : Holds test 17256 17260 :=
  @tile test 17256 4 (by kernel_check_true)

private theorem tile17260 : Holds test 17260 17264 :=
  @tile test 17260 4 (by kernel_check_true)

private theorem tile17264 : Holds test 17264 17268 :=
  @tile test 17264 4 (by kernel_check_true)

private theorem tile17268 : Holds test 17268 17272 :=
  @tile test 17268 4 (by kernel_check_true)

private theorem tile17272 : Holds test 17272 17276 :=
  @tile test 17272 4 (by kernel_check_true)

private theorem tile17276 : Holds test 17276 17280 :=
  @tile test 17276 4 (by kernel_check_true)

private theorem tile17280 : Holds test 17280 17284 :=
  @tile test 17280 4 (by kernel_check_true)

private theorem tile17284 : Holds test 17284 17288 :=
  @tile test 17284 4 (by kernel_check_true)

private theorem tile17288 : Holds test 17288 17292 :=
  @tile test 17288 4 (by kernel_check_true)

private theorem tile17292 : Holds test 17292 17296 :=
  @tile test 17292 4 (by kernel_check_true)

private theorem tile17296 : Holds test 17296 17300 :=
  @tile test 17296 4 (by kernel_check_true)

private theorem tile17300 : Holds test 17300 17304 :=
  @tile test 17300 4 (by kernel_check_true)

private theorem tile17304 : Holds test 17304 17308 :=
  @tile test 17304 4 (by kernel_check_true)

private theorem tile17308 : Holds test 17308 17312 :=
  @tile test 17308 4 (by kernel_check_true)

private theorem tile17312 : Holds test 17312 17316 :=
  @tile test 17312 4 (by kernel_check_true)

private theorem tile17316 : Holds test 17316 17320 :=
  @tile test 17316 4 (by kernel_check_true)

private theorem tile17320 : Holds test 17320 17324 :=
  @tile test 17320 4 (by kernel_check_true)

private theorem tile17324 : Holds test 17324 17328 :=
  @tile test 17324 4 (by kernel_check_true)

private theorem tile17328 : Holds test 17328 17332 :=
  @tile test 17328 4 (by kernel_check_true)

private theorem tile17332 : Holds test 17332 17336 :=
  @tile test 17332 4 (by kernel_check_true)

private theorem tile17336 : Holds test 17336 17340 :=
  @tile test 17336 4 (by kernel_check_true)

private theorem tile17340 : Holds test 17340 17344 :=
  @tile test 17340 4 (by kernel_check_true)

private theorem tile17344 : Holds test 17344 17348 :=
  @tile test 17344 4 (by kernel_check_true)

private theorem tile17348 : Holds test 17348 17352 :=
  @tile test 17348 4 (by kernel_check_true)

private theorem tile17352 : Holds test 17352 17356 :=
  @tile test 17352 4 (by kernel_check_true)

private theorem tile17356 : Holds test 17356 17360 :=
  @tile test 17356 4 (by kernel_check_true)

private theorem tile17360 : Holds test 17360 17364 :=
  @tile test 17360 4 (by kernel_check_true)

private theorem tile17364 : Holds test 17364 17368 :=
  @tile test 17364 4 (by kernel_check_true)

private theorem tile17368 : Holds test 17368 17372 :=
  @tile test 17368 4 (by kernel_check_true)

private theorem tile17372 : Holds test 17372 17376 :=
  @tile test 17372 4 (by kernel_check_true)

private theorem tile17376 : Holds test 17376 17380 :=
  @tile test 17376 4 (by kernel_check_true)

private theorem tile17380 : Holds test 17380 17384 :=
  @tile test 17380 4 (by kernel_check_true)

private theorem tile17384 : Holds test 17384 17388 :=
  @tile test 17384 4 (by kernel_check_true)

private theorem tile17388 : Holds test 17388 17392 :=
  @tile test 17388 4 (by kernel_check_true)

private theorem tile17392 : Holds test 17392 17396 :=
  @tile test 17392 4 (by kernel_check_true)

private theorem tile17396 : Holds test 17396 17400 :=
  @tile test 17396 4 (by kernel_check_true)

private theorem tile17400 : Holds test 17400 17404 :=
  @tile test 17400 4 (by kernel_check_true)

private theorem tile17404 : Holds test 17404 17408 :=
  @tile test 17404 4 (by kernel_check_true)

theorem rows17152 : Holds test 17152 17408 :=
  (join (join (join (join (join (join tile17152 tile17156) (join tile17160 tile17164)) (join (join tile17168 tile17172) (join tile17176 tile17180))) (join (join (join tile17184 tile17188) (join tile17192 tile17196)) (join (join tile17200 tile17204) (join tile17208 tile17212)))) (join (join (join (join tile17216 tile17220) (join tile17224 tile17228)) (join (join tile17232 tile17236) (join tile17240 tile17244))) (join (join (join tile17248 tile17252) (join tile17256 tile17260)) (join (join tile17264 tile17268) (join tile17272 tile17276))))) (join (join (join (join (join tile17280 tile17284) (join tile17288 tile17292)) (join (join tile17296 tile17300) (join tile17304 tile17308))) (join (join (join tile17312 tile17316) (join tile17320 tile17324)) (join (join tile17328 tile17332) (join tile17336 tile17340)))) (join (join (join (join tile17344 tile17348) (join tile17352 tile17356)) (join (join tile17360 tile17364) (join tile17368 tile17372))) (join (join (join tile17376 tile17380) (join tile17384 tile17388)) (join (join tile17392 tile17396) (join tile17400 tile17404))))))

end Levine.RankThreeLowModel
