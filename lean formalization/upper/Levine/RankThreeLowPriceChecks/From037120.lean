import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile37120 : Holds test 37120 37124 :=
  @tile test 37120 4 (by kernel_check_true)

private theorem tile37124 : Holds test 37124 37128 :=
  @tile test 37124 4 (by kernel_check_true)

private theorem tile37128 : Holds test 37128 37132 :=
  @tile test 37128 4 (by kernel_check_true)

private theorem tile37132 : Holds test 37132 37136 :=
  @tile test 37132 4 (by kernel_check_true)

private theorem tile37136 : Holds test 37136 37140 :=
  @tile test 37136 4 (by kernel_check_true)

private theorem tile37140 : Holds test 37140 37144 :=
  @tile test 37140 4 (by kernel_check_true)

private theorem tile37144 : Holds test 37144 37148 :=
  @tile test 37144 4 (by kernel_check_true)

private theorem tile37148 : Holds test 37148 37152 :=
  @tile test 37148 4 (by kernel_check_true)

private theorem tile37152 : Holds test 37152 37156 :=
  @tile test 37152 4 (by kernel_check_true)

private theorem tile37156 : Holds test 37156 37160 :=
  @tile test 37156 4 (by kernel_check_true)

private theorem tile37160 : Holds test 37160 37164 :=
  @tile test 37160 4 (by kernel_check_true)

private theorem tile37164 : Holds test 37164 37168 :=
  @tile test 37164 4 (by kernel_check_true)

private theorem tile37168 : Holds test 37168 37172 :=
  @tile test 37168 4 (by kernel_check_true)

private theorem tile37172 : Holds test 37172 37176 :=
  @tile test 37172 4 (by kernel_check_true)

private theorem tile37176 : Holds test 37176 37180 :=
  @tile test 37176 4 (by kernel_check_true)

private theorem tile37180 : Holds test 37180 37184 :=
  @tile test 37180 4 (by kernel_check_true)

private theorem tile37184 : Holds test 37184 37188 :=
  @tile test 37184 4 (by kernel_check_true)

private theorem tile37188 : Holds test 37188 37192 :=
  @tile test 37188 4 (by kernel_check_true)

private theorem tile37192 : Holds test 37192 37196 :=
  @tile test 37192 4 (by kernel_check_true)

private theorem tile37196 : Holds test 37196 37200 :=
  @tile test 37196 4 (by kernel_check_true)

private theorem tile37200 : Holds test 37200 37204 :=
  @tile test 37200 4 (by kernel_check_true)

private theorem tile37204 : Holds test 37204 37208 :=
  @tile test 37204 4 (by kernel_check_true)

private theorem tile37208 : Holds test 37208 37212 :=
  @tile test 37208 4 (by kernel_check_true)

private theorem tile37212 : Holds test 37212 37216 :=
  @tile test 37212 4 (by kernel_check_true)

private theorem tile37216 : Holds test 37216 37220 :=
  @tile test 37216 4 (by kernel_check_true)

private theorem tile37220 : Holds test 37220 37224 :=
  @tile test 37220 4 (by kernel_check_true)

private theorem tile37224 : Holds test 37224 37228 :=
  @tile test 37224 4 (by kernel_check_true)

private theorem tile37228 : Holds test 37228 37232 :=
  @tile test 37228 4 (by kernel_check_true)

private theorem tile37232 : Holds test 37232 37236 :=
  @tile test 37232 4 (by kernel_check_true)

private theorem tile37236 : Holds test 37236 37240 :=
  @tile test 37236 4 (by kernel_check_true)

private theorem tile37240 : Holds test 37240 37244 :=
  @tile test 37240 4 (by kernel_check_true)

private theorem tile37244 : Holds test 37244 37248 :=
  @tile test 37244 4 (by kernel_check_true)

private theorem tile37248 : Holds test 37248 37252 :=
  @tile test 37248 4 (by kernel_check_true)

private theorem tile37252 : Holds test 37252 37256 :=
  @tile test 37252 4 (by kernel_check_true)

private theorem tile37256 : Holds test 37256 37260 :=
  @tile test 37256 4 (by kernel_check_true)

private theorem tile37260 : Holds test 37260 37264 :=
  @tile test 37260 4 (by kernel_check_true)

private theorem tile37264 : Holds test 37264 37268 :=
  @tile test 37264 4 (by kernel_check_true)

private theorem tile37268 : Holds test 37268 37272 :=
  @tile test 37268 4 (by kernel_check_true)

private theorem tile37272 : Holds test 37272 37276 :=
  @tile test 37272 4 (by kernel_check_true)

private theorem tile37276 : Holds test 37276 37280 :=
  @tile test 37276 4 (by kernel_check_true)

private theorem tile37280 : Holds test 37280 37284 :=
  @tile test 37280 4 (by kernel_check_true)

private theorem tile37284 : Holds test 37284 37288 :=
  @tile test 37284 4 (by kernel_check_true)

private theorem tile37288 : Holds test 37288 37292 :=
  @tile test 37288 4 (by kernel_check_true)

private theorem tile37292 : Holds test 37292 37296 :=
  @tile test 37292 4 (by kernel_check_true)

private theorem tile37296 : Holds test 37296 37300 :=
  @tile test 37296 4 (by kernel_check_true)

private theorem tile37300 : Holds test 37300 37304 :=
  @tile test 37300 4 (by kernel_check_true)

private theorem tile37304 : Holds test 37304 37308 :=
  @tile test 37304 4 (by kernel_check_true)

private theorem tile37308 : Holds test 37308 37312 :=
  @tile test 37308 4 (by kernel_check_true)

private theorem tile37312 : Holds test 37312 37316 :=
  @tile test 37312 4 (by kernel_check_true)

private theorem tile37316 : Holds test 37316 37320 :=
  @tile test 37316 4 (by kernel_check_true)

private theorem tile37320 : Holds test 37320 37324 :=
  @tile test 37320 4 (by kernel_check_true)

private theorem tile37324 : Holds test 37324 37328 :=
  @tile test 37324 4 (by kernel_check_true)

private theorem tile37328 : Holds test 37328 37332 :=
  @tile test 37328 4 (by kernel_check_true)

private theorem tile37332 : Holds test 37332 37336 :=
  @tile test 37332 4 (by kernel_check_true)

private theorem tile37336 : Holds test 37336 37340 :=
  @tile test 37336 4 (by kernel_check_true)

private theorem tile37340 : Holds test 37340 37344 :=
  @tile test 37340 4 (by kernel_check_true)

private theorem tile37344 : Holds test 37344 37348 :=
  @tile test 37344 4 (by kernel_check_true)

private theorem tile37348 : Holds test 37348 37352 :=
  @tile test 37348 4 (by kernel_check_true)

private theorem tile37352 : Holds test 37352 37356 :=
  @tile test 37352 4 (by kernel_check_true)

private theorem tile37356 : Holds test 37356 37360 :=
  @tile test 37356 4 (by kernel_check_true)

private theorem tile37360 : Holds test 37360 37364 :=
  @tile test 37360 4 (by kernel_check_true)

private theorem tile37364 : Holds test 37364 37368 :=
  @tile test 37364 4 (by kernel_check_true)

private theorem tile37368 : Holds test 37368 37372 :=
  @tile test 37368 4 (by kernel_check_true)

private theorem tile37372 : Holds test 37372 37376 :=
  @tile test 37372 4 (by kernel_check_true)

theorem rows37120 : Holds test 37120 37376 :=
  (join (join (join (join (join (join tile37120 tile37124) (join tile37128 tile37132)) (join (join tile37136 tile37140) (join tile37144 tile37148))) (join (join (join tile37152 tile37156) (join tile37160 tile37164)) (join (join tile37168 tile37172) (join tile37176 tile37180)))) (join (join (join (join tile37184 tile37188) (join tile37192 tile37196)) (join (join tile37200 tile37204) (join tile37208 tile37212))) (join (join (join tile37216 tile37220) (join tile37224 tile37228)) (join (join tile37232 tile37236) (join tile37240 tile37244))))) (join (join (join (join (join tile37248 tile37252) (join tile37256 tile37260)) (join (join tile37264 tile37268) (join tile37272 tile37276))) (join (join (join tile37280 tile37284) (join tile37288 tile37292)) (join (join tile37296 tile37300) (join tile37304 tile37308)))) (join (join (join (join tile37312 tile37316) (join tile37320 tile37324)) (join (join tile37328 tile37332) (join tile37336 tile37340))) (join (join (join tile37344 tile37348) (join tile37352 tile37356)) (join (join tile37360 tile37364) (join tile37368 tile37372))))))

end Levine.RankThreeLowModel
