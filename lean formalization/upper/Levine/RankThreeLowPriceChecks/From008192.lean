import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile8192 : Holds test 8192 8196 :=
  @tile test 8192 4 (by kernel_check_true)

private theorem tile8196 : Holds test 8196 8200 :=
  @tile test 8196 4 (by kernel_check_true)

private theorem tile8200 : Holds test 8200 8204 :=
  @tile test 8200 4 (by kernel_check_true)

private theorem tile8204 : Holds test 8204 8208 :=
  @tile test 8204 4 (by kernel_check_true)

private theorem tile8208 : Holds test 8208 8212 :=
  @tile test 8208 4 (by kernel_check_true)

private theorem tile8212 : Holds test 8212 8216 :=
  @tile test 8212 4 (by kernel_check_true)

private theorem tile8216 : Holds test 8216 8220 :=
  @tile test 8216 4 (by kernel_check_true)

private theorem tile8220 : Holds test 8220 8224 :=
  @tile test 8220 4 (by kernel_check_true)

private theorem tile8224 : Holds test 8224 8228 :=
  @tile test 8224 4 (by kernel_check_true)

private theorem tile8228 : Holds test 8228 8232 :=
  @tile test 8228 4 (by kernel_check_true)

private theorem tile8232 : Holds test 8232 8236 :=
  @tile test 8232 4 (by kernel_check_true)

private theorem tile8236 : Holds test 8236 8240 :=
  @tile test 8236 4 (by kernel_check_true)

private theorem tile8240 : Holds test 8240 8244 :=
  @tile test 8240 4 (by kernel_check_true)

private theorem tile8244 : Holds test 8244 8248 :=
  @tile test 8244 4 (by kernel_check_true)

private theorem tile8248 : Holds test 8248 8252 :=
  @tile test 8248 4 (by kernel_check_true)

private theorem tile8252 : Holds test 8252 8256 :=
  @tile test 8252 4 (by kernel_check_true)

private theorem tile8256 : Holds test 8256 8260 :=
  @tile test 8256 4 (by kernel_check_true)

private theorem tile8260 : Holds test 8260 8264 :=
  @tile test 8260 4 (by kernel_check_true)

private theorem tile8264 : Holds test 8264 8268 :=
  @tile test 8264 4 (by kernel_check_true)

private theorem tile8268 : Holds test 8268 8272 :=
  @tile test 8268 4 (by kernel_check_true)

private theorem tile8272 : Holds test 8272 8276 :=
  @tile test 8272 4 (by kernel_check_true)

private theorem tile8276 : Holds test 8276 8280 :=
  @tile test 8276 4 (by kernel_check_true)

private theorem tile8280 : Holds test 8280 8284 :=
  @tile test 8280 4 (by kernel_check_true)

private theorem tile8284 : Holds test 8284 8288 :=
  @tile test 8284 4 (by kernel_check_true)

private theorem tile8288 : Holds test 8288 8292 :=
  @tile test 8288 4 (by kernel_check_true)

private theorem tile8292 : Holds test 8292 8296 :=
  @tile test 8292 4 (by kernel_check_true)

private theorem tile8296 : Holds test 8296 8300 :=
  @tile test 8296 4 (by kernel_check_true)

private theorem tile8300 : Holds test 8300 8304 :=
  @tile test 8300 4 (by kernel_check_true)

private theorem tile8304 : Holds test 8304 8308 :=
  @tile test 8304 4 (by kernel_check_true)

private theorem tile8308 : Holds test 8308 8312 :=
  @tile test 8308 4 (by kernel_check_true)

private theorem tile8312 : Holds test 8312 8316 :=
  @tile test 8312 4 (by kernel_check_true)

private theorem tile8316 : Holds test 8316 8320 :=
  @tile test 8316 4 (by kernel_check_true)

private theorem tile8320 : Holds test 8320 8324 :=
  @tile test 8320 4 (by kernel_check_true)

private theorem tile8324 : Holds test 8324 8328 :=
  @tile test 8324 4 (by kernel_check_true)

private theorem tile8328 : Holds test 8328 8332 :=
  @tile test 8328 4 (by kernel_check_true)

private theorem tile8332 : Holds test 8332 8336 :=
  @tile test 8332 4 (by kernel_check_true)

private theorem tile8336 : Holds test 8336 8340 :=
  @tile test 8336 4 (by kernel_check_true)

private theorem tile8340 : Holds test 8340 8344 :=
  @tile test 8340 4 (by kernel_check_true)

private theorem tile8344 : Holds test 8344 8348 :=
  @tile test 8344 4 (by kernel_check_true)

private theorem tile8348 : Holds test 8348 8352 :=
  @tile test 8348 4 (by kernel_check_true)

private theorem tile8352 : Holds test 8352 8356 :=
  @tile test 8352 4 (by kernel_check_true)

private theorem tile8356 : Holds test 8356 8360 :=
  @tile test 8356 4 (by kernel_check_true)

private theorem tile8360 : Holds test 8360 8364 :=
  @tile test 8360 4 (by kernel_check_true)

private theorem tile8364 : Holds test 8364 8368 :=
  @tile test 8364 4 (by kernel_check_true)

private theorem tile8368 : Holds test 8368 8372 :=
  @tile test 8368 4 (by kernel_check_true)

private theorem tile8372 : Holds test 8372 8376 :=
  @tile test 8372 4 (by kernel_check_true)

private theorem tile8376 : Holds test 8376 8380 :=
  @tile test 8376 4 (by kernel_check_true)

private theorem tile8380 : Holds test 8380 8384 :=
  @tile test 8380 4 (by kernel_check_true)

private theorem tile8384 : Holds test 8384 8388 :=
  @tile test 8384 4 (by kernel_check_true)

private theorem tile8388 : Holds test 8388 8392 :=
  @tile test 8388 4 (by kernel_check_true)

private theorem tile8392 : Holds test 8392 8396 :=
  @tile test 8392 4 (by kernel_check_true)

private theorem tile8396 : Holds test 8396 8400 :=
  @tile test 8396 4 (by kernel_check_true)

private theorem tile8400 : Holds test 8400 8404 :=
  @tile test 8400 4 (by kernel_check_true)

private theorem tile8404 : Holds test 8404 8408 :=
  @tile test 8404 4 (by kernel_check_true)

private theorem tile8408 : Holds test 8408 8412 :=
  @tile test 8408 4 (by kernel_check_true)

private theorem tile8412 : Holds test 8412 8416 :=
  @tile test 8412 4 (by kernel_check_true)

private theorem tile8416 : Holds test 8416 8420 :=
  @tile test 8416 4 (by kernel_check_true)

private theorem tile8420 : Holds test 8420 8424 :=
  @tile test 8420 4 (by kernel_check_true)

private theorem tile8424 : Holds test 8424 8428 :=
  @tile test 8424 4 (by kernel_check_true)

private theorem tile8428 : Holds test 8428 8432 :=
  @tile test 8428 4 (by kernel_check_true)

private theorem tile8432 : Holds test 8432 8436 :=
  @tile test 8432 4 (by kernel_check_true)

private theorem tile8436 : Holds test 8436 8440 :=
  @tile test 8436 4 (by kernel_check_true)

private theorem tile8440 : Holds test 8440 8444 :=
  @tile test 8440 4 (by kernel_check_true)

private theorem tile8444 : Holds test 8444 8448 :=
  @tile test 8444 4 (by kernel_check_true)

theorem rows8192 : Holds test 8192 8448 :=
  (join (join (join (join (join (join tile8192 tile8196) (join tile8200 tile8204)) (join (join tile8208 tile8212) (join tile8216 tile8220))) (join (join (join tile8224 tile8228) (join tile8232 tile8236)) (join (join tile8240 tile8244) (join tile8248 tile8252)))) (join (join (join (join tile8256 tile8260) (join tile8264 tile8268)) (join (join tile8272 tile8276) (join tile8280 tile8284))) (join (join (join tile8288 tile8292) (join tile8296 tile8300)) (join (join tile8304 tile8308) (join tile8312 tile8316))))) (join (join (join (join (join tile8320 tile8324) (join tile8328 tile8332)) (join (join tile8336 tile8340) (join tile8344 tile8348))) (join (join (join tile8352 tile8356) (join tile8360 tile8364)) (join (join tile8368 tile8372) (join tile8376 tile8380)))) (join (join (join (join tile8384 tile8388) (join tile8392 tile8396)) (join (join tile8400 tile8404) (join tile8408 tile8412))) (join (join (join tile8416 tile8420) (join tile8424 tile8428)) (join (join tile8432 tile8436) (join tile8440 tile8444))))))

end Levine.RankThreeLowModel
