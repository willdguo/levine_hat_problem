import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile7168 : Holds test 7168 7172 :=
  @tile test 7168 4 (by kernel_check_true)

private theorem tile7172 : Holds test 7172 7176 :=
  @tile test 7172 4 (by kernel_check_true)

private theorem tile7176 : Holds test 7176 7180 :=
  @tile test 7176 4 (by kernel_check_true)

private theorem tile7180 : Holds test 7180 7184 :=
  @tile test 7180 4 (by kernel_check_true)

private theorem tile7184 : Holds test 7184 7188 :=
  @tile test 7184 4 (by kernel_check_true)

private theorem tile7188 : Holds test 7188 7192 :=
  @tile test 7188 4 (by kernel_check_true)

private theorem tile7192 : Holds test 7192 7196 :=
  @tile test 7192 4 (by kernel_check_true)

private theorem tile7196 : Holds test 7196 7200 :=
  @tile test 7196 4 (by kernel_check_true)

private theorem tile7200 : Holds test 7200 7204 :=
  @tile test 7200 4 (by kernel_check_true)

private theorem tile7204 : Holds test 7204 7208 :=
  @tile test 7204 4 (by kernel_check_true)

private theorem tile7208 : Holds test 7208 7212 :=
  @tile test 7208 4 (by kernel_check_true)

private theorem tile7212 : Holds test 7212 7216 :=
  @tile test 7212 4 (by kernel_check_true)

private theorem tile7216 : Holds test 7216 7220 :=
  @tile test 7216 4 (by kernel_check_true)

private theorem tile7220 : Holds test 7220 7224 :=
  @tile test 7220 4 (by kernel_check_true)

private theorem tile7224 : Holds test 7224 7228 :=
  @tile test 7224 4 (by kernel_check_true)

private theorem tile7228 : Holds test 7228 7232 :=
  @tile test 7228 4 (by kernel_check_true)

private theorem tile7232 : Holds test 7232 7236 :=
  @tile test 7232 4 (by kernel_check_true)

private theorem tile7236 : Holds test 7236 7240 :=
  @tile test 7236 4 (by kernel_check_true)

private theorem tile7240 : Holds test 7240 7244 :=
  @tile test 7240 4 (by kernel_check_true)

private theorem tile7244 : Holds test 7244 7248 :=
  @tile test 7244 4 (by kernel_check_true)

private theorem tile7248 : Holds test 7248 7252 :=
  @tile test 7248 4 (by kernel_check_true)

private theorem tile7252 : Holds test 7252 7256 :=
  @tile test 7252 4 (by kernel_check_true)

private theorem tile7256 : Holds test 7256 7260 :=
  @tile test 7256 4 (by kernel_check_true)

private theorem tile7260 : Holds test 7260 7264 :=
  @tile test 7260 4 (by kernel_check_true)

private theorem tile7264 : Holds test 7264 7268 :=
  @tile test 7264 4 (by kernel_check_true)

private theorem tile7268 : Holds test 7268 7272 :=
  @tile test 7268 4 (by kernel_check_true)

private theorem tile7272 : Holds test 7272 7276 :=
  @tile test 7272 4 (by kernel_check_true)

private theorem tile7276 : Holds test 7276 7280 :=
  @tile test 7276 4 (by kernel_check_true)

private theorem tile7280 : Holds test 7280 7284 :=
  @tile test 7280 4 (by kernel_check_true)

private theorem tile7284 : Holds test 7284 7288 :=
  @tile test 7284 4 (by kernel_check_true)

private theorem tile7288 : Holds test 7288 7292 :=
  @tile test 7288 4 (by kernel_check_true)

private theorem tile7292 : Holds test 7292 7296 :=
  @tile test 7292 4 (by kernel_check_true)

private theorem tile7296 : Holds test 7296 7300 :=
  @tile test 7296 4 (by kernel_check_true)

private theorem tile7300 : Holds test 7300 7304 :=
  @tile test 7300 4 (by kernel_check_true)

private theorem tile7304 : Holds test 7304 7308 :=
  @tile test 7304 4 (by kernel_check_true)

private theorem tile7308 : Holds test 7308 7312 :=
  @tile test 7308 4 (by kernel_check_true)

private theorem tile7312 : Holds test 7312 7316 :=
  @tile test 7312 4 (by kernel_check_true)

private theorem tile7316 : Holds test 7316 7320 :=
  @tile test 7316 4 (by kernel_check_true)

private theorem tile7320 : Holds test 7320 7324 :=
  @tile test 7320 4 (by kernel_check_true)

private theorem tile7324 : Holds test 7324 7328 :=
  @tile test 7324 4 (by kernel_check_true)

private theorem tile7328 : Holds test 7328 7332 :=
  @tile test 7328 4 (by kernel_check_true)

private theorem tile7332 : Holds test 7332 7336 :=
  @tile test 7332 4 (by kernel_check_true)

private theorem tile7336 : Holds test 7336 7340 :=
  @tile test 7336 4 (by kernel_check_true)

private theorem tile7340 : Holds test 7340 7344 :=
  @tile test 7340 4 (by kernel_check_true)

private theorem tile7344 : Holds test 7344 7348 :=
  @tile test 7344 4 (by kernel_check_true)

private theorem tile7348 : Holds test 7348 7352 :=
  @tile test 7348 4 (by kernel_check_true)

private theorem tile7352 : Holds test 7352 7356 :=
  @tile test 7352 4 (by kernel_check_true)

private theorem tile7356 : Holds test 7356 7360 :=
  @tile test 7356 4 (by kernel_check_true)

private theorem tile7360 : Holds test 7360 7364 :=
  @tile test 7360 4 (by kernel_check_true)

private theorem tile7364 : Holds test 7364 7368 :=
  @tile test 7364 4 (by kernel_check_true)

private theorem tile7368 : Holds test 7368 7372 :=
  @tile test 7368 4 (by kernel_check_true)

private theorem tile7372 : Holds test 7372 7376 :=
  @tile test 7372 4 (by kernel_check_true)

private theorem tile7376 : Holds test 7376 7380 :=
  @tile test 7376 4 (by kernel_check_true)

private theorem tile7380 : Holds test 7380 7384 :=
  @tile test 7380 4 (by kernel_check_true)

private theorem tile7384 : Holds test 7384 7388 :=
  @tile test 7384 4 (by kernel_check_true)

private theorem tile7388 : Holds test 7388 7392 :=
  @tile test 7388 4 (by kernel_check_true)

private theorem tile7392 : Holds test 7392 7396 :=
  @tile test 7392 4 (by kernel_check_true)

private theorem tile7396 : Holds test 7396 7400 :=
  @tile test 7396 4 (by kernel_check_true)

private theorem tile7400 : Holds test 7400 7404 :=
  @tile test 7400 4 (by kernel_check_true)

private theorem tile7404 : Holds test 7404 7408 :=
  @tile test 7404 4 (by kernel_check_true)

private theorem tile7408 : Holds test 7408 7412 :=
  @tile test 7408 4 (by kernel_check_true)

private theorem tile7412 : Holds test 7412 7416 :=
  @tile test 7412 4 (by kernel_check_true)

private theorem tile7416 : Holds test 7416 7420 :=
  @tile test 7416 4 (by kernel_check_true)

private theorem tile7420 : Holds test 7420 7424 :=
  @tile test 7420 4 (by kernel_check_true)

theorem rows7168 : Holds test 7168 7424 :=
  (join (join (join (join (join (join tile7168 tile7172) (join tile7176 tile7180)) (join (join tile7184 tile7188) (join tile7192 tile7196))) (join (join (join tile7200 tile7204) (join tile7208 tile7212)) (join (join tile7216 tile7220) (join tile7224 tile7228)))) (join (join (join (join tile7232 tile7236) (join tile7240 tile7244)) (join (join tile7248 tile7252) (join tile7256 tile7260))) (join (join (join tile7264 tile7268) (join tile7272 tile7276)) (join (join tile7280 tile7284) (join tile7288 tile7292))))) (join (join (join (join (join tile7296 tile7300) (join tile7304 tile7308)) (join (join tile7312 tile7316) (join tile7320 tile7324))) (join (join (join tile7328 tile7332) (join tile7336 tile7340)) (join (join tile7344 tile7348) (join tile7352 tile7356)))) (join (join (join (join tile7360 tile7364) (join tile7368 tile7372)) (join (join tile7376 tile7380) (join tile7384 tile7388))) (join (join (join tile7392 tile7396) (join tile7400 tile7404)) (join (join tile7408 tile7412) (join tile7416 tile7420))))))

end Levine.RankThreeLowModel
