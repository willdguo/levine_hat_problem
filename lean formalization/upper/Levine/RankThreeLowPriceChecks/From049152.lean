import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile49152 : Holds test 49152 49156 :=
  @tile test 49152 4 (by kernel_check_true)

private theorem tile49156 : Holds test 49156 49160 :=
  @tile test 49156 4 (by kernel_check_true)

private theorem tile49160 : Holds test 49160 49164 :=
  @tile test 49160 4 (by kernel_check_true)

private theorem tile49164 : Holds test 49164 49168 :=
  @tile test 49164 4 (by kernel_check_true)

private theorem tile49168 : Holds test 49168 49172 :=
  @tile test 49168 4 (by kernel_check_true)

private theorem tile49172 : Holds test 49172 49176 :=
  @tile test 49172 4 (by kernel_check_true)

private theorem tile49176 : Holds test 49176 49180 :=
  @tile test 49176 4 (by kernel_check_true)

private theorem tile49180 : Holds test 49180 49184 :=
  @tile test 49180 4 (by kernel_check_true)

private theorem tile49184 : Holds test 49184 49188 :=
  @tile test 49184 4 (by kernel_check_true)

private theorem tile49188 : Holds test 49188 49192 :=
  @tile test 49188 4 (by kernel_check_true)

private theorem tile49192 : Holds test 49192 49196 :=
  @tile test 49192 4 (by kernel_check_true)

private theorem tile49196 : Holds test 49196 49200 :=
  @tile test 49196 4 (by kernel_check_true)

private theorem tile49200 : Holds test 49200 49204 :=
  @tile test 49200 4 (by kernel_check_true)

private theorem tile49204 : Holds test 49204 49208 :=
  @tile test 49204 4 (by kernel_check_true)

private theorem tile49208 : Holds test 49208 49212 :=
  @tile test 49208 4 (by kernel_check_true)

private theorem tile49212 : Holds test 49212 49216 :=
  @tile test 49212 4 (by kernel_check_true)

private theorem tile49216 : Holds test 49216 49220 :=
  @tile test 49216 4 (by kernel_check_true)

private theorem tile49220 : Holds test 49220 49224 :=
  @tile test 49220 4 (by kernel_check_true)

private theorem tile49224 : Holds test 49224 49228 :=
  @tile test 49224 4 (by kernel_check_true)

private theorem tile49228 : Holds test 49228 49232 :=
  @tile test 49228 4 (by kernel_check_true)

private theorem tile49232 : Holds test 49232 49236 :=
  @tile test 49232 4 (by kernel_check_true)

private theorem tile49236 : Holds test 49236 49240 :=
  @tile test 49236 4 (by kernel_check_true)

private theorem tile49240 : Holds test 49240 49244 :=
  @tile test 49240 4 (by kernel_check_true)

private theorem tile49244 : Holds test 49244 49248 :=
  @tile test 49244 4 (by kernel_check_true)

private theorem tile49248 : Holds test 49248 49252 :=
  @tile test 49248 4 (by kernel_check_true)

private theorem tile49252 : Holds test 49252 49256 :=
  @tile test 49252 4 (by kernel_check_true)

private theorem tile49256 : Holds test 49256 49260 :=
  @tile test 49256 4 (by kernel_check_true)

private theorem tile49260 : Holds test 49260 49264 :=
  @tile test 49260 4 (by kernel_check_true)

private theorem tile49264 : Holds test 49264 49268 :=
  @tile test 49264 4 (by kernel_check_true)

private theorem tile49268 : Holds test 49268 49272 :=
  @tile test 49268 4 (by kernel_check_true)

private theorem tile49272 : Holds test 49272 49276 :=
  @tile test 49272 4 (by kernel_check_true)

private theorem tile49276 : Holds test 49276 49280 :=
  @tile test 49276 4 (by kernel_check_true)

private theorem tile49280 : Holds test 49280 49284 :=
  @tile test 49280 4 (by kernel_check_true)

private theorem tile49284 : Holds test 49284 49288 :=
  @tile test 49284 4 (by kernel_check_true)

private theorem tile49288 : Holds test 49288 49292 :=
  @tile test 49288 4 (by kernel_check_true)

private theorem tile49292 : Holds test 49292 49296 :=
  @tile test 49292 4 (by kernel_check_true)

private theorem tile49296 : Holds test 49296 49300 :=
  @tile test 49296 4 (by kernel_check_true)

private theorem tile49300 : Holds test 49300 49304 :=
  @tile test 49300 4 (by kernel_check_true)

private theorem tile49304 : Holds test 49304 49308 :=
  @tile test 49304 4 (by kernel_check_true)

private theorem tile49308 : Holds test 49308 49312 :=
  @tile test 49308 4 (by kernel_check_true)

private theorem tile49312 : Holds test 49312 49316 :=
  @tile test 49312 4 (by kernel_check_true)

private theorem tile49316 : Holds test 49316 49320 :=
  @tile test 49316 4 (by kernel_check_true)

private theorem tile49320 : Holds test 49320 49324 :=
  @tile test 49320 4 (by kernel_check_true)

private theorem tile49324 : Holds test 49324 49328 :=
  @tile test 49324 4 (by kernel_check_true)

private theorem tile49328 : Holds test 49328 49332 :=
  @tile test 49328 4 (by kernel_check_true)

private theorem tile49332 : Holds test 49332 49336 :=
  @tile test 49332 4 (by kernel_check_true)

private theorem tile49336 : Holds test 49336 49340 :=
  @tile test 49336 4 (by kernel_check_true)

private theorem tile49340 : Holds test 49340 49344 :=
  @tile test 49340 4 (by kernel_check_true)

private theorem tile49344 : Holds test 49344 49348 :=
  @tile test 49344 4 (by kernel_check_true)

private theorem tile49348 : Holds test 49348 49352 :=
  @tile test 49348 4 (by kernel_check_true)

private theorem tile49352 : Holds test 49352 49356 :=
  @tile test 49352 4 (by kernel_check_true)

private theorem tile49356 : Holds test 49356 49360 :=
  @tile test 49356 4 (by kernel_check_true)

private theorem tile49360 : Holds test 49360 49364 :=
  @tile test 49360 4 (by kernel_check_true)

private theorem tile49364 : Holds test 49364 49368 :=
  @tile test 49364 4 (by kernel_check_true)

private theorem tile49368 : Holds test 49368 49372 :=
  @tile test 49368 4 (by kernel_check_true)

private theorem tile49372 : Holds test 49372 49376 :=
  @tile test 49372 4 (by kernel_check_true)

private theorem tile49376 : Holds test 49376 49380 :=
  @tile test 49376 4 (by kernel_check_true)

private theorem tile49380 : Holds test 49380 49384 :=
  @tile test 49380 4 (by kernel_check_true)

private theorem tile49384 : Holds test 49384 49388 :=
  @tile test 49384 4 (by kernel_check_true)

private theorem tile49388 : Holds test 49388 49392 :=
  @tile test 49388 4 (by kernel_check_true)

private theorem tile49392 : Holds test 49392 49396 :=
  @tile test 49392 4 (by kernel_check_true)

private theorem tile49396 : Holds test 49396 49400 :=
  @tile test 49396 4 (by kernel_check_true)

private theorem tile49400 : Holds test 49400 49404 :=
  @tile test 49400 4 (by kernel_check_true)

private theorem tile49404 : Holds test 49404 49408 :=
  @tile test 49404 4 (by kernel_check_true)

theorem rows49152 : Holds test 49152 49408 :=
  (join (join (join (join (join (join tile49152 tile49156) (join tile49160 tile49164)) (join (join tile49168 tile49172) (join tile49176 tile49180))) (join (join (join tile49184 tile49188) (join tile49192 tile49196)) (join (join tile49200 tile49204) (join tile49208 tile49212)))) (join (join (join (join tile49216 tile49220) (join tile49224 tile49228)) (join (join tile49232 tile49236) (join tile49240 tile49244))) (join (join (join tile49248 tile49252) (join tile49256 tile49260)) (join (join tile49264 tile49268) (join tile49272 tile49276))))) (join (join (join (join (join tile49280 tile49284) (join tile49288 tile49292)) (join (join tile49296 tile49300) (join tile49304 tile49308))) (join (join (join tile49312 tile49316) (join tile49320 tile49324)) (join (join tile49328 tile49332) (join tile49336 tile49340)))) (join (join (join (join tile49344 tile49348) (join tile49352 tile49356)) (join (join tile49360 tile49364) (join tile49368 tile49372))) (join (join (join tile49376 tile49380) (join tile49384 tile49388)) (join (join tile49392 tile49396) (join tile49400 tile49404))))))

end Levine.RankThreeLowModel
