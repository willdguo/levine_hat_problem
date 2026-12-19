import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile20224 : Holds test 20224 20228 :=
  @tile test 20224 4 (by kernel_check_true)

private theorem tile20228 : Holds test 20228 20232 :=
  @tile test 20228 4 (by kernel_check_true)

private theorem tile20232 : Holds test 20232 20236 :=
  @tile test 20232 4 (by kernel_check_true)

private theorem tile20236 : Holds test 20236 20240 :=
  @tile test 20236 4 (by kernel_check_true)

private theorem tile20240 : Holds test 20240 20244 :=
  @tile test 20240 4 (by kernel_check_true)

private theorem tile20244 : Holds test 20244 20248 :=
  @tile test 20244 4 (by kernel_check_true)

private theorem tile20248 : Holds test 20248 20252 :=
  @tile test 20248 4 (by kernel_check_true)

private theorem tile20252 : Holds test 20252 20256 :=
  @tile test 20252 4 (by kernel_check_true)

private theorem tile20256 : Holds test 20256 20260 :=
  @tile test 20256 4 (by kernel_check_true)

private theorem tile20260 : Holds test 20260 20264 :=
  @tile test 20260 4 (by kernel_check_true)

private theorem tile20264 : Holds test 20264 20268 :=
  @tile test 20264 4 (by kernel_check_true)

private theorem tile20268 : Holds test 20268 20272 :=
  @tile test 20268 4 (by kernel_check_true)

private theorem tile20272 : Holds test 20272 20276 :=
  @tile test 20272 4 (by kernel_check_true)

private theorem tile20276 : Holds test 20276 20280 :=
  @tile test 20276 4 (by kernel_check_true)

private theorem tile20280 : Holds test 20280 20284 :=
  @tile test 20280 4 (by kernel_check_true)

private theorem tile20284 : Holds test 20284 20288 :=
  @tile test 20284 4 (by kernel_check_true)

private theorem tile20288 : Holds test 20288 20292 :=
  @tile test 20288 4 (by kernel_check_true)

private theorem tile20292 : Holds test 20292 20296 :=
  @tile test 20292 4 (by kernel_check_true)

private theorem tile20296 : Holds test 20296 20300 :=
  @tile test 20296 4 (by kernel_check_true)

private theorem tile20300 : Holds test 20300 20304 :=
  @tile test 20300 4 (by kernel_check_true)

private theorem tile20304 : Holds test 20304 20308 :=
  @tile test 20304 4 (by kernel_check_true)

private theorem tile20308 : Holds test 20308 20312 :=
  @tile test 20308 4 (by kernel_check_true)

private theorem tile20312 : Holds test 20312 20316 :=
  @tile test 20312 4 (by kernel_check_true)

private theorem tile20316 : Holds test 20316 20320 :=
  @tile test 20316 4 (by kernel_check_true)

private theorem tile20320 : Holds test 20320 20324 :=
  @tile test 20320 4 (by kernel_check_true)

private theorem tile20324 : Holds test 20324 20328 :=
  @tile test 20324 4 (by kernel_check_true)

private theorem tile20328 : Holds test 20328 20332 :=
  @tile test 20328 4 (by kernel_check_true)

private theorem tile20332 : Holds test 20332 20336 :=
  @tile test 20332 4 (by kernel_check_true)

private theorem tile20336 : Holds test 20336 20340 :=
  @tile test 20336 4 (by kernel_check_true)

private theorem tile20340 : Holds test 20340 20344 :=
  @tile test 20340 4 (by kernel_check_true)

private theorem tile20344 : Holds test 20344 20348 :=
  @tile test 20344 4 (by kernel_check_true)

private theorem tile20348 : Holds test 20348 20352 :=
  @tile test 20348 4 (by kernel_check_true)

private theorem tile20352 : Holds test 20352 20356 :=
  @tile test 20352 4 (by kernel_check_true)

private theorem tile20356 : Holds test 20356 20360 :=
  @tile test 20356 4 (by kernel_check_true)

private theorem tile20360 : Holds test 20360 20364 :=
  @tile test 20360 4 (by kernel_check_true)

private theorem tile20364 : Holds test 20364 20368 :=
  @tile test 20364 4 (by kernel_check_true)

private theorem tile20368 : Holds test 20368 20372 :=
  @tile test 20368 4 (by kernel_check_true)

private theorem tile20372 : Holds test 20372 20376 :=
  @tile test 20372 4 (by kernel_check_true)

private theorem tile20376 : Holds test 20376 20380 :=
  @tile test 20376 4 (by kernel_check_true)

private theorem tile20380 : Holds test 20380 20384 :=
  @tile test 20380 4 (by kernel_check_true)

private theorem tile20384 : Holds test 20384 20388 :=
  @tile test 20384 4 (by kernel_check_true)

private theorem tile20388 : Holds test 20388 20392 :=
  @tile test 20388 4 (by kernel_check_true)

private theorem tile20392 : Holds test 20392 20396 :=
  @tile test 20392 4 (by kernel_check_true)

private theorem tile20396 : Holds test 20396 20400 :=
  @tile test 20396 4 (by kernel_check_true)

private theorem tile20400 : Holds test 20400 20404 :=
  @tile test 20400 4 (by kernel_check_true)

private theorem tile20404 : Holds test 20404 20408 :=
  @tile test 20404 4 (by kernel_check_true)

private theorem tile20408 : Holds test 20408 20412 :=
  @tile test 20408 4 (by kernel_check_true)

private theorem tile20412 : Holds test 20412 20416 :=
  @tile test 20412 4 (by kernel_check_true)

private theorem tile20416 : Holds test 20416 20420 :=
  @tile test 20416 4 (by kernel_check_true)

private theorem tile20420 : Holds test 20420 20424 :=
  @tile test 20420 4 (by kernel_check_true)

private theorem tile20424 : Holds test 20424 20428 :=
  @tile test 20424 4 (by kernel_check_true)

private theorem tile20428 : Holds test 20428 20432 :=
  @tile test 20428 4 (by kernel_check_true)

private theorem tile20432 : Holds test 20432 20436 :=
  @tile test 20432 4 (by kernel_check_true)

private theorem tile20436 : Holds test 20436 20440 :=
  @tile test 20436 4 (by kernel_check_true)

private theorem tile20440 : Holds test 20440 20444 :=
  @tile test 20440 4 (by kernel_check_true)

private theorem tile20444 : Holds test 20444 20448 :=
  @tile test 20444 4 (by kernel_check_true)

private theorem tile20448 : Holds test 20448 20452 :=
  @tile test 20448 4 (by kernel_check_true)

private theorem tile20452 : Holds test 20452 20456 :=
  @tile test 20452 4 (by kernel_check_true)

private theorem tile20456 : Holds test 20456 20460 :=
  @tile test 20456 4 (by kernel_check_true)

private theorem tile20460 : Holds test 20460 20464 :=
  @tile test 20460 4 (by kernel_check_true)

private theorem tile20464 : Holds test 20464 20468 :=
  @tile test 20464 4 (by kernel_check_true)

private theorem tile20468 : Holds test 20468 20472 :=
  @tile test 20468 4 (by kernel_check_true)

private theorem tile20472 : Holds test 20472 20476 :=
  @tile test 20472 4 (by kernel_check_true)

private theorem tile20476 : Holds test 20476 20480 :=
  @tile test 20476 4 (by kernel_check_true)

theorem rows20224 : Holds test 20224 20480 :=
  (join (join (join (join (join (join tile20224 tile20228) (join tile20232 tile20236)) (join (join tile20240 tile20244) (join tile20248 tile20252))) (join (join (join tile20256 tile20260) (join tile20264 tile20268)) (join (join tile20272 tile20276) (join tile20280 tile20284)))) (join (join (join (join tile20288 tile20292) (join tile20296 tile20300)) (join (join tile20304 tile20308) (join tile20312 tile20316))) (join (join (join tile20320 tile20324) (join tile20328 tile20332)) (join (join tile20336 tile20340) (join tile20344 tile20348))))) (join (join (join (join (join tile20352 tile20356) (join tile20360 tile20364)) (join (join tile20368 tile20372) (join tile20376 tile20380))) (join (join (join tile20384 tile20388) (join tile20392 tile20396)) (join (join tile20400 tile20404) (join tile20408 tile20412)))) (join (join (join (join tile20416 tile20420) (join tile20424 tile20428)) (join (join tile20432 tile20436) (join tile20440 tile20444))) (join (join (join tile20448 tile20452) (join tile20456 tile20460)) (join (join tile20464 tile20468) (join tile20472 tile20476))))))

end Levine.RankThreeLowModel
