import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile6144 : Holds test 6144 6148 :=
  @tile test 6144 4 (by kernel_check_true)

private theorem tile6148 : Holds test 6148 6152 :=
  @tile test 6148 4 (by kernel_check_true)

private theorem tile6152 : Holds test 6152 6156 :=
  @tile test 6152 4 (by kernel_check_true)

private theorem tile6156 : Holds test 6156 6160 :=
  @tile test 6156 4 (by kernel_check_true)

private theorem tile6160 : Holds test 6160 6164 :=
  @tile test 6160 4 (by kernel_check_true)

private theorem tile6164 : Holds test 6164 6168 :=
  @tile test 6164 4 (by kernel_check_true)

private theorem tile6168 : Holds test 6168 6172 :=
  @tile test 6168 4 (by kernel_check_true)

private theorem tile6172 : Holds test 6172 6176 :=
  @tile test 6172 4 (by kernel_check_true)

private theorem tile6176 : Holds test 6176 6180 :=
  @tile test 6176 4 (by kernel_check_true)

private theorem tile6180 : Holds test 6180 6184 :=
  @tile test 6180 4 (by kernel_check_true)

private theorem tile6184 : Holds test 6184 6185 :=
  @tile test 6184 1 (by kernel_check_true)

private theorem tile6185 : Holds test 6185 6186 :=
  @tile test 6185 1 (by kernel_check_true)

private theorem tile6186 : Holds test 6186 6187 :=
  @tile test 6186 1 (by kernel_check_true)

private theorem tile6187 : Holds test 6187 6188 :=
  @tile test 6187 1 (by kernel_check_true)

private theorem tile6188 : Holds test 6188 6192 :=
  @tile test 6188 4 (by kernel_check_true)

private theorem tile6192 : Holds test 6192 6196 :=
  @tile test 6192 4 (by kernel_check_true)

private theorem tile6196 : Holds test 6196 6200 :=
  @tile test 6196 4 (by kernel_check_true)

private theorem tile6200 : Holds test 6200 6204 :=
  @tile test 6200 4 (by kernel_check_true)

private theorem tile6204 : Holds test 6204 6208 :=
  @tile test 6204 4 (by kernel_check_true)

private theorem tile6208 : Holds test 6208 6212 :=
  @tile test 6208 4 (by kernel_check_true)

private theorem tile6212 : Holds test 6212 6216 :=
  @tile test 6212 4 (by kernel_check_true)

private theorem tile6216 : Holds test 6216 6220 :=
  @tile test 6216 4 (by kernel_check_true)

private theorem tile6220 : Holds test 6220 6224 :=
  @tile test 6220 4 (by kernel_check_true)

private theorem tile6224 : Holds test 6224 6228 :=
  @tile test 6224 4 (by kernel_check_true)

private theorem tile6228 : Holds test 6228 6232 :=
  @tile test 6228 4 (by kernel_check_true)

private theorem tile6232 : Holds test 6232 6236 :=
  @tile test 6232 4 (by kernel_check_true)

private theorem tile6236 : Holds test 6236 6240 :=
  @tile test 6236 4 (by kernel_check_true)

private theorem tile6240 : Holds test 6240 6244 :=
  @tile test 6240 4 (by kernel_check_true)

private theorem tile6244 : Holds test 6244 6248 :=
  @tile test 6244 4 (by kernel_check_true)

private theorem tile6248 : Holds test 6248 6252 :=
  @tile test 6248 4 (by kernel_check_true)

private theorem tile6252 : Holds test 6252 6256 :=
  @tile test 6252 4 (by kernel_check_true)

private theorem tile6256 : Holds test 6256 6260 :=
  @tile test 6256 4 (by kernel_check_true)

private theorem tile6260 : Holds test 6260 6264 :=
  @tile test 6260 4 (by kernel_check_true)

private theorem tile6264 : Holds test 6264 6268 :=
  @tile test 6264 4 (by kernel_check_true)

private theorem tile6268 : Holds test 6268 6272 :=
  @tile test 6268 4 (by kernel_check_true)

private theorem tile6272 : Holds test 6272 6276 :=
  @tile test 6272 4 (by kernel_check_true)

private theorem tile6276 : Holds test 6276 6280 :=
  @tile test 6276 4 (by kernel_check_true)

private theorem tile6280 : Holds test 6280 6284 :=
  @tile test 6280 4 (by kernel_check_true)

private theorem tile6284 : Holds test 6284 6288 :=
  @tile test 6284 4 (by kernel_check_true)

private theorem tile6288 : Holds test 6288 6292 :=
  @tile test 6288 4 (by kernel_check_true)

private theorem tile6292 : Holds test 6292 6296 :=
  @tile test 6292 4 (by kernel_check_true)

private theorem tile6296 : Holds test 6296 6300 :=
  @tile test 6296 4 (by kernel_check_true)

private theorem tile6300 : Holds test 6300 6304 :=
  @tile test 6300 4 (by kernel_check_true)

private theorem tile6304 : Holds test 6304 6308 :=
  @tile test 6304 4 (by kernel_check_true)

private theorem tile6308 : Holds test 6308 6312 :=
  @tile test 6308 4 (by kernel_check_true)

private theorem tile6312 : Holds test 6312 6316 :=
  @tile test 6312 4 (by kernel_check_true)

private theorem tile6316 : Holds test 6316 6320 :=
  @tile test 6316 4 (by kernel_check_true)

private theorem tile6320 : Holds test 6320 6324 :=
  @tile test 6320 4 (by kernel_check_true)

private theorem tile6324 : Holds test 6324 6328 :=
  @tile test 6324 4 (by kernel_check_true)

private theorem tile6328 : Holds test 6328 6332 :=
  @tile test 6328 4 (by kernel_check_true)

private theorem tile6332 : Holds test 6332 6336 :=
  @tile test 6332 4 (by kernel_check_true)

private theorem tile6336 : Holds test 6336 6340 :=
  @tile test 6336 4 (by kernel_check_true)

private theorem tile6340 : Holds test 6340 6344 :=
  @tile test 6340 4 (by kernel_check_true)

private theorem tile6344 : Holds test 6344 6348 :=
  @tile test 6344 4 (by kernel_check_true)

private theorem tile6348 : Holds test 6348 6352 :=
  @tile test 6348 4 (by kernel_check_true)

private theorem tile6352 : Holds test 6352 6356 :=
  @tile test 6352 4 (by kernel_check_true)

private theorem tile6356 : Holds test 6356 6360 :=
  @tile test 6356 4 (by kernel_check_true)

private theorem tile6360 : Holds test 6360 6364 :=
  @tile test 6360 4 (by kernel_check_true)

private theorem tile6364 : Holds test 6364 6368 :=
  @tile test 6364 4 (by kernel_check_true)

private theorem tile6368 : Holds test 6368 6372 :=
  @tile test 6368 4 (by kernel_check_true)

private theorem tile6372 : Holds test 6372 6376 :=
  @tile test 6372 4 (by kernel_check_true)

private theorem tile6376 : Holds test 6376 6380 :=
  @tile test 6376 4 (by kernel_check_true)

private theorem tile6380 : Holds test 6380 6384 :=
  @tile test 6380 4 (by kernel_check_true)

private theorem tile6384 : Holds test 6384 6388 :=
  @tile test 6384 4 (by kernel_check_true)

private theorem tile6388 : Holds test 6388 6392 :=
  @tile test 6388 4 (by kernel_check_true)

private theorem tile6392 : Holds test 6392 6396 :=
  @tile test 6392 4 (by kernel_check_true)

private theorem tile6396 : Holds test 6396 6400 :=
  @tile test 6396 4 (by kernel_check_true)

theorem rows6144 : Holds test 6144 6400 :=
  (join (join (join (join (join (join tile6144 tile6148) (join tile6152 tile6156)) (join (join tile6160 tile6164) (join tile6168 tile6172))) (join (join (join tile6176 tile6180) (join tile6184 tile6185)) (join (join tile6186 tile6187) (join tile6188 tile6192)))) (join (join (join (join tile6196 tile6200) (join tile6204 tile6208)) (join (join tile6212 tile6216) (join tile6220 tile6224))) (join (join (join tile6228 tile6232) (join tile6236 tile6240)) (join (join tile6244 tile6248) (join tile6252 (join tile6256 tile6260)))))) (join (join (join (join (join tile6264 tile6268) (join tile6272 tile6276)) (join (join tile6280 tile6284) (join tile6288 tile6292))) (join (join (join tile6296 tile6300) (join tile6304 tile6308)) (join (join tile6312 tile6316) (join tile6320 (join tile6324 tile6328))))) (join (join (join (join tile6332 tile6336) (join tile6340 tile6344)) (join (join tile6348 tile6352) (join tile6356 tile6360))) (join (join (join tile6364 tile6368) (join tile6372 tile6376)) (join (join tile6380 tile6384) (join tile6388 (join tile6392 tile6396)))))))

end Levine.RankThreeLowModel
