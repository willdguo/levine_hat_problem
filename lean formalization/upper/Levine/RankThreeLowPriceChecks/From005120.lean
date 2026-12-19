import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile5120 : Holds test 5120 5124 :=
  @tile test 5120 4 (by kernel_check_true)

private theorem tile5124 : Holds test 5124 5128 :=
  @tile test 5124 4 (by kernel_check_true)

private theorem tile5128 : Holds test 5128 5132 :=
  @tile test 5128 4 (by kernel_check_true)

private theorem tile5132 : Holds test 5132 5136 :=
  @tile test 5132 4 (by kernel_check_true)

private theorem tile5136 : Holds test 5136 5140 :=
  @tile test 5136 4 (by kernel_check_true)

private theorem tile5140 : Holds test 5140 5144 :=
  @tile test 5140 4 (by kernel_check_true)

private theorem tile5144 : Holds test 5144 5148 :=
  @tile test 5144 4 (by kernel_check_true)

private theorem tile5148 : Holds test 5148 5152 :=
  @tile test 5148 4 (by kernel_check_true)

private theorem tile5152 : Holds test 5152 5156 :=
  @tile test 5152 4 (by kernel_check_true)

private theorem tile5156 : Holds test 5156 5160 :=
  @tile test 5156 4 (by kernel_check_true)

private theorem tile5160 : Holds test 5160 5164 :=
  @tile test 5160 4 (by kernel_check_true)

private theorem tile5164 : Holds test 5164 5168 :=
  @tile test 5164 4 (by kernel_check_true)

private theorem tile5168 : Holds test 5168 5172 :=
  @tile test 5168 4 (by kernel_check_true)

private theorem tile5172 : Holds test 5172 5176 :=
  @tile test 5172 4 (by kernel_check_true)

private theorem tile5176 : Holds test 5176 5180 :=
  @tile test 5176 4 (by kernel_check_true)

private theorem tile5180 : Holds test 5180 5184 :=
  @tile test 5180 4 (by kernel_check_true)

private theorem tile5184 : Holds test 5184 5188 :=
  @tile test 5184 4 (by kernel_check_true)

private theorem tile5188 : Holds test 5188 5192 :=
  @tile test 5188 4 (by kernel_check_true)

private theorem tile5192 : Holds test 5192 5196 :=
  @tile test 5192 4 (by kernel_check_true)

private theorem tile5196 : Holds test 5196 5200 :=
  @tile test 5196 4 (by kernel_check_true)

private theorem tile5200 : Holds test 5200 5204 :=
  @tile test 5200 4 (by kernel_check_true)

private theorem tile5204 : Holds test 5204 5208 :=
  @tile test 5204 4 (by kernel_check_true)

private theorem tile5208 : Holds test 5208 5212 :=
  @tile test 5208 4 (by kernel_check_true)

private theorem tile5212 : Holds test 5212 5216 :=
  @tile test 5212 4 (by kernel_check_true)

private theorem tile5216 : Holds test 5216 5220 :=
  @tile test 5216 4 (by kernel_check_true)

private theorem tile5220 : Holds test 5220 5224 :=
  @tile test 5220 4 (by kernel_check_true)

private theorem tile5224 : Holds test 5224 5228 :=
  @tile test 5224 4 (by kernel_check_true)

private theorem tile5228 : Holds test 5228 5232 :=
  @tile test 5228 4 (by kernel_check_true)

private theorem tile5232 : Holds test 5232 5236 :=
  @tile test 5232 4 (by kernel_check_true)

private theorem tile5236 : Holds test 5236 5240 :=
  @tile test 5236 4 (by kernel_check_true)

private theorem tile5240 : Holds test 5240 5244 :=
  @tile test 5240 4 (by kernel_check_true)

private theorem tile5244 : Holds test 5244 5248 :=
  @tile test 5244 4 (by kernel_check_true)

private theorem tile5248 : Holds test 5248 5252 :=
  @tile test 5248 4 (by kernel_check_true)

private theorem tile5252 : Holds test 5252 5256 :=
  @tile test 5252 4 (by kernel_check_true)

private theorem tile5256 : Holds test 5256 5260 :=
  @tile test 5256 4 (by kernel_check_true)

private theorem tile5260 : Holds test 5260 5264 :=
  @tile test 5260 4 (by kernel_check_true)

private theorem tile5264 : Holds test 5264 5268 :=
  @tile test 5264 4 (by kernel_check_true)

private theorem tile5268 : Holds test 5268 5272 :=
  @tile test 5268 4 (by kernel_check_true)

private theorem tile5272 : Holds test 5272 5276 :=
  @tile test 5272 4 (by kernel_check_true)

private theorem tile5276 : Holds test 5276 5280 :=
  @tile test 5276 4 (by kernel_check_true)

private theorem tile5280 : Holds test 5280 5284 :=
  @tile test 5280 4 (by kernel_check_true)

private theorem tile5284 : Holds test 5284 5288 :=
  @tile test 5284 4 (by kernel_check_true)

private theorem tile5288 : Holds test 5288 5292 :=
  @tile test 5288 4 (by kernel_check_true)

private theorem tile5292 : Holds test 5292 5296 :=
  @tile test 5292 4 (by kernel_check_true)

private theorem tile5296 : Holds test 5296 5300 :=
  @tile test 5296 4 (by kernel_check_true)

private theorem tile5300 : Holds test 5300 5304 :=
  @tile test 5300 4 (by kernel_check_true)

private theorem tile5304 : Holds test 5304 5305 :=
  @tile test 5304 1 (by kernel_check_true)

private theorem tile5305 : Holds test 5305 5306 :=
  @tile test 5305 1 (by kernel_check_true)

private theorem tile5306 : Holds test 5306 5307 :=
  @tile test 5306 1 (by kernel_check_true)

private theorem tile5307 : Holds test 5307 5308 :=
  @tile test 5307 1 (by kernel_check_true)

private theorem tile5308 : Holds test 5308 5312 :=
  @tile test 5308 4 (by kernel_check_true)

private theorem tile5312 : Holds test 5312 5316 :=
  @tile test 5312 4 (by kernel_check_true)

private theorem tile5316 : Holds test 5316 5320 :=
  @tile test 5316 4 (by kernel_check_true)

private theorem tile5320 : Holds test 5320 5324 :=
  @tile test 5320 4 (by kernel_check_true)

private theorem tile5324 : Holds test 5324 5328 :=
  @tile test 5324 4 (by kernel_check_true)

private theorem tile5328 : Holds test 5328 5332 :=
  @tile test 5328 4 (by kernel_check_true)

private theorem tile5332 : Holds test 5332 5336 :=
  @tile test 5332 4 (by kernel_check_true)

private theorem tile5336 : Holds test 5336 5340 :=
  @tile test 5336 4 (by kernel_check_true)

private theorem tile5340 : Holds test 5340 5344 :=
  @tile test 5340 4 (by kernel_check_true)

private theorem tile5344 : Holds test 5344 5348 :=
  @tile test 5344 4 (by kernel_check_true)

private theorem tile5348 : Holds test 5348 5352 :=
  @tile test 5348 4 (by kernel_check_true)

private theorem tile5352 : Holds test 5352 5356 :=
  @tile test 5352 4 (by kernel_check_true)

private theorem tile5356 : Holds test 5356 5360 :=
  @tile test 5356 4 (by kernel_check_true)

private theorem tile5360 : Holds test 5360 5364 :=
  @tile test 5360 4 (by kernel_check_true)

private theorem tile5364 : Holds test 5364 5368 :=
  @tile test 5364 4 (by kernel_check_true)

private theorem tile5368 : Holds test 5368 5372 :=
  @tile test 5368 4 (by kernel_check_true)

private theorem tile5372 : Holds test 5372 5376 :=
  @tile test 5372 4 (by kernel_check_true)

theorem rows5120 : Holds test 5120 5376 :=
  (join (join (join (join (join (join tile5120 tile5124) (join tile5128 tile5132)) (join (join tile5136 tile5140) (join tile5144 tile5148))) (join (join (join tile5152 tile5156) (join tile5160 tile5164)) (join (join tile5168 tile5172) (join tile5176 tile5180)))) (join (join (join (join tile5184 tile5188) (join tile5192 tile5196)) (join (join tile5200 tile5204) (join tile5208 tile5212))) (join (join (join tile5216 tile5220) (join tile5224 tile5228)) (join (join tile5232 tile5236) (join tile5240 (join tile5244 tile5248)))))) (join (join (join (join (join tile5252 tile5256) (join tile5260 tile5264)) (join (join tile5268 tile5272) (join tile5276 tile5280))) (join (join (join tile5284 tile5288) (join tile5292 tile5296)) (join (join tile5300 tile5304) (join tile5305 (join tile5306 tile5307))))) (join (join (join (join tile5308 tile5312) (join tile5316 tile5320)) (join (join tile5324 tile5328) (join tile5332 tile5336))) (join (join (join tile5340 tile5344) (join tile5348 tile5352)) (join (join tile5356 tile5360) (join tile5364 (join tile5368 tile5372)))))))

end Levine.RankThreeLowModel
