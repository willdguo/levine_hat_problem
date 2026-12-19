import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile28160 : Holds test 28160 28164 :=
  @tile test 28160 4 (by kernel_check_true)

private theorem tile28164 : Holds test 28164 28168 :=
  @tile test 28164 4 (by kernel_check_true)

private theorem tile28168 : Holds test 28168 28172 :=
  @tile test 28168 4 (by kernel_check_true)

private theorem tile28172 : Holds test 28172 28176 :=
  @tile test 28172 4 (by kernel_check_true)

private theorem tile28176 : Holds test 28176 28180 :=
  @tile test 28176 4 (by kernel_check_true)

private theorem tile28180 : Holds test 28180 28184 :=
  @tile test 28180 4 (by kernel_check_true)

private theorem tile28184 : Holds test 28184 28188 :=
  @tile test 28184 4 (by kernel_check_true)

private theorem tile28188 : Holds test 28188 28192 :=
  @tile test 28188 4 (by kernel_check_true)

private theorem tile28192 : Holds test 28192 28196 :=
  @tile test 28192 4 (by kernel_check_true)

private theorem tile28196 : Holds test 28196 28200 :=
  @tile test 28196 4 (by kernel_check_true)

private theorem tile28200 : Holds test 28200 28204 :=
  @tile test 28200 4 (by kernel_check_true)

private theorem tile28204 : Holds test 28204 28208 :=
  @tile test 28204 4 (by kernel_check_true)

private theorem tile28208 : Holds test 28208 28212 :=
  @tile test 28208 4 (by kernel_check_true)

private theorem tile28212 : Holds test 28212 28216 :=
  @tile test 28212 4 (by kernel_check_true)

private theorem tile28216 : Holds test 28216 28220 :=
  @tile test 28216 4 (by kernel_check_true)

private theorem tile28220 : Holds test 28220 28224 :=
  @tile test 28220 4 (by kernel_check_true)

private theorem tile28224 : Holds test 28224 28228 :=
  @tile test 28224 4 (by kernel_check_true)

private theorem tile28228 : Holds test 28228 28232 :=
  @tile test 28228 4 (by kernel_check_true)

private theorem tile28232 : Holds test 28232 28236 :=
  @tile test 28232 4 (by kernel_check_true)

private theorem tile28236 : Holds test 28236 28240 :=
  @tile test 28236 4 (by kernel_check_true)

private theorem tile28240 : Holds test 28240 28244 :=
  @tile test 28240 4 (by kernel_check_true)

private theorem tile28244 : Holds test 28244 28248 :=
  @tile test 28244 4 (by kernel_check_true)

private theorem tile28248 : Holds test 28248 28252 :=
  @tile test 28248 4 (by kernel_check_true)

private theorem tile28252 : Holds test 28252 28256 :=
  @tile test 28252 4 (by kernel_check_true)

private theorem tile28256 : Holds test 28256 28260 :=
  @tile test 28256 4 (by kernel_check_true)

private theorem tile28260 : Holds test 28260 28264 :=
  @tile test 28260 4 (by kernel_check_true)

private theorem tile28264 : Holds test 28264 28268 :=
  @tile test 28264 4 (by kernel_check_true)

private theorem tile28268 : Holds test 28268 28272 :=
  @tile test 28268 4 (by kernel_check_true)

private theorem tile28272 : Holds test 28272 28276 :=
  @tile test 28272 4 (by kernel_check_true)

private theorem tile28276 : Holds test 28276 28280 :=
  @tile test 28276 4 (by kernel_check_true)

private theorem tile28280 : Holds test 28280 28284 :=
  @tile test 28280 4 (by kernel_check_true)

private theorem tile28284 : Holds test 28284 28288 :=
  @tile test 28284 4 (by kernel_check_true)

private theorem tile28288 : Holds test 28288 28292 :=
  @tile test 28288 4 (by kernel_check_true)

private theorem tile28292 : Holds test 28292 28296 :=
  @tile test 28292 4 (by kernel_check_true)

private theorem tile28296 : Holds test 28296 28300 :=
  @tile test 28296 4 (by kernel_check_true)

private theorem tile28300 : Holds test 28300 28304 :=
  @tile test 28300 4 (by kernel_check_true)

private theorem tile28304 : Holds test 28304 28308 :=
  @tile test 28304 4 (by kernel_check_true)

private theorem tile28308 : Holds test 28308 28312 :=
  @tile test 28308 4 (by kernel_check_true)

private theorem tile28312 : Holds test 28312 28316 :=
  @tile test 28312 4 (by kernel_check_true)

private theorem tile28316 : Holds test 28316 28320 :=
  @tile test 28316 4 (by kernel_check_true)

private theorem tile28320 : Holds test 28320 28324 :=
  @tile test 28320 4 (by kernel_check_true)

private theorem tile28324 : Holds test 28324 28328 :=
  @tile test 28324 4 (by kernel_check_true)

private theorem tile28328 : Holds test 28328 28332 :=
  @tile test 28328 4 (by kernel_check_true)

private theorem tile28332 : Holds test 28332 28336 :=
  @tile test 28332 4 (by kernel_check_true)

private theorem tile28336 : Holds test 28336 28340 :=
  @tile test 28336 4 (by kernel_check_true)

private theorem tile28340 : Holds test 28340 28344 :=
  @tile test 28340 4 (by kernel_check_true)

private theorem tile28344 : Holds test 28344 28348 :=
  @tile test 28344 4 (by kernel_check_true)

private theorem tile28348 : Holds test 28348 28352 :=
  @tile test 28348 4 (by kernel_check_true)

private theorem tile28352 : Holds test 28352 28356 :=
  @tile test 28352 4 (by kernel_check_true)

private theorem tile28356 : Holds test 28356 28360 :=
  @tile test 28356 4 (by kernel_check_true)

private theorem tile28360 : Holds test 28360 28364 :=
  @tile test 28360 4 (by kernel_check_true)

private theorem tile28364 : Holds test 28364 28368 :=
  @tile test 28364 4 (by kernel_check_true)

private theorem tile28368 : Holds test 28368 28372 :=
  @tile test 28368 4 (by kernel_check_true)

private theorem tile28372 : Holds test 28372 28376 :=
  @tile test 28372 4 (by kernel_check_true)

private theorem tile28376 : Holds test 28376 28380 :=
  @tile test 28376 4 (by kernel_check_true)

private theorem tile28380 : Holds test 28380 28384 :=
  @tile test 28380 4 (by kernel_check_true)

private theorem tile28384 : Holds test 28384 28388 :=
  @tile test 28384 4 (by kernel_check_true)

private theorem tile28388 : Holds test 28388 28392 :=
  @tile test 28388 4 (by kernel_check_true)

private theorem tile28392 : Holds test 28392 28396 :=
  @tile test 28392 4 (by kernel_check_true)

private theorem tile28396 : Holds test 28396 28400 :=
  @tile test 28396 4 (by kernel_check_true)

private theorem tile28400 : Holds test 28400 28404 :=
  @tile test 28400 4 (by kernel_check_true)

private theorem tile28404 : Holds test 28404 28408 :=
  @tile test 28404 4 (by kernel_check_true)

private theorem tile28408 : Holds test 28408 28412 :=
  @tile test 28408 4 (by kernel_check_true)

private theorem tile28412 : Holds test 28412 28416 :=
  @tile test 28412 4 (by kernel_check_true)

theorem rows28160 : Holds test 28160 28416 :=
  (join (join (join (join (join (join tile28160 tile28164) (join tile28168 tile28172)) (join (join tile28176 tile28180) (join tile28184 tile28188))) (join (join (join tile28192 tile28196) (join tile28200 tile28204)) (join (join tile28208 tile28212) (join tile28216 tile28220)))) (join (join (join (join tile28224 tile28228) (join tile28232 tile28236)) (join (join tile28240 tile28244) (join tile28248 tile28252))) (join (join (join tile28256 tile28260) (join tile28264 tile28268)) (join (join tile28272 tile28276) (join tile28280 tile28284))))) (join (join (join (join (join tile28288 tile28292) (join tile28296 tile28300)) (join (join tile28304 tile28308) (join tile28312 tile28316))) (join (join (join tile28320 tile28324) (join tile28328 tile28332)) (join (join tile28336 tile28340) (join tile28344 tile28348)))) (join (join (join (join tile28352 tile28356) (join tile28360 tile28364)) (join (join tile28368 tile28372) (join tile28376 tile28380))) (join (join (join tile28384 tile28388) (join tile28392 tile28396)) (join (join tile28400 tile28404) (join tile28408 tile28412))))))

end Levine.RankThreeLowModel
