import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile27136 : Holds test 27136 27140 :=
  @tile test 27136 4 (by kernel_check_true)

private theorem tile27140 : Holds test 27140 27144 :=
  @tile test 27140 4 (by kernel_check_true)

private theorem tile27144 : Holds test 27144 27148 :=
  @tile test 27144 4 (by kernel_check_true)

private theorem tile27148 : Holds test 27148 27152 :=
  @tile test 27148 4 (by kernel_check_true)

private theorem tile27152 : Holds test 27152 27156 :=
  @tile test 27152 4 (by kernel_check_true)

private theorem tile27156 : Holds test 27156 27160 :=
  @tile test 27156 4 (by kernel_check_true)

private theorem tile27160 : Holds test 27160 27164 :=
  @tile test 27160 4 (by kernel_check_true)

private theorem tile27164 : Holds test 27164 27168 :=
  @tile test 27164 4 (by kernel_check_true)

private theorem tile27168 : Holds test 27168 27172 :=
  @tile test 27168 4 (by kernel_check_true)

private theorem tile27172 : Holds test 27172 27176 :=
  @tile test 27172 4 (by kernel_check_true)

private theorem tile27176 : Holds test 27176 27180 :=
  @tile test 27176 4 (by kernel_check_true)

private theorem tile27180 : Holds test 27180 27184 :=
  @tile test 27180 4 (by kernel_check_true)

private theorem tile27184 : Holds test 27184 27188 :=
  @tile test 27184 4 (by kernel_check_true)

private theorem tile27188 : Holds test 27188 27192 :=
  @tile test 27188 4 (by kernel_check_true)

private theorem tile27192 : Holds test 27192 27196 :=
  @tile test 27192 4 (by kernel_check_true)

private theorem tile27196 : Holds test 27196 27200 :=
  @tile test 27196 4 (by kernel_check_true)

private theorem tile27200 : Holds test 27200 27204 :=
  @tile test 27200 4 (by kernel_check_true)

private theorem tile27204 : Holds test 27204 27208 :=
  @tile test 27204 4 (by kernel_check_true)

private theorem tile27208 : Holds test 27208 27212 :=
  @tile test 27208 4 (by kernel_check_true)

private theorem tile27212 : Holds test 27212 27216 :=
  @tile test 27212 4 (by kernel_check_true)

private theorem tile27216 : Holds test 27216 27220 :=
  @tile test 27216 4 (by kernel_check_true)

private theorem tile27220 : Holds test 27220 27224 :=
  @tile test 27220 4 (by kernel_check_true)

private theorem tile27224 : Holds test 27224 27228 :=
  @tile test 27224 4 (by kernel_check_true)

private theorem tile27228 : Holds test 27228 27232 :=
  @tile test 27228 4 (by kernel_check_true)

private theorem tile27232 : Holds test 27232 27236 :=
  @tile test 27232 4 (by kernel_check_true)

private theorem tile27236 : Holds test 27236 27240 :=
  @tile test 27236 4 (by kernel_check_true)

private theorem tile27240 : Holds test 27240 27244 :=
  @tile test 27240 4 (by kernel_check_true)

private theorem tile27244 : Holds test 27244 27248 :=
  @tile test 27244 4 (by kernel_check_true)

private theorem tile27248 : Holds test 27248 27252 :=
  @tile test 27248 4 (by kernel_check_true)

private theorem tile27252 : Holds test 27252 27256 :=
  @tile test 27252 4 (by kernel_check_true)

private theorem tile27256 : Holds test 27256 27260 :=
  @tile test 27256 4 (by kernel_check_true)

private theorem tile27260 : Holds test 27260 27264 :=
  @tile test 27260 4 (by kernel_check_true)

private theorem tile27264 : Holds test 27264 27268 :=
  @tile test 27264 4 (by kernel_check_true)

private theorem tile27268 : Holds test 27268 27272 :=
  @tile test 27268 4 (by kernel_check_true)

private theorem tile27272 : Holds test 27272 27276 :=
  @tile test 27272 4 (by kernel_check_true)

private theorem tile27276 : Holds test 27276 27280 :=
  @tile test 27276 4 (by kernel_check_true)

private theorem tile27280 : Holds test 27280 27284 :=
  @tile test 27280 4 (by kernel_check_true)

private theorem tile27284 : Holds test 27284 27288 :=
  @tile test 27284 4 (by kernel_check_true)

private theorem tile27288 : Holds test 27288 27292 :=
  @tile test 27288 4 (by kernel_check_true)

private theorem tile27292 : Holds test 27292 27296 :=
  @tile test 27292 4 (by kernel_check_true)

private theorem tile27296 : Holds test 27296 27300 :=
  @tile test 27296 4 (by kernel_check_true)

private theorem tile27300 : Holds test 27300 27304 :=
  @tile test 27300 4 (by kernel_check_true)

private theorem tile27304 : Holds test 27304 27308 :=
  @tile test 27304 4 (by kernel_check_true)

private theorem tile27308 : Holds test 27308 27312 :=
  @tile test 27308 4 (by kernel_check_true)

private theorem tile27312 : Holds test 27312 27316 :=
  @tile test 27312 4 (by kernel_check_true)

private theorem tile27316 : Holds test 27316 27320 :=
  @tile test 27316 4 (by kernel_check_true)

private theorem tile27320 : Holds test 27320 27324 :=
  @tile test 27320 4 (by kernel_check_true)

private theorem tile27324 : Holds test 27324 27328 :=
  @tile test 27324 4 (by kernel_check_true)

private theorem tile27328 : Holds test 27328 27332 :=
  @tile test 27328 4 (by kernel_check_true)

private theorem tile27332 : Holds test 27332 27336 :=
  @tile test 27332 4 (by kernel_check_true)

private theorem tile27336 : Holds test 27336 27340 :=
  @tile test 27336 4 (by kernel_check_true)

private theorem tile27340 : Holds test 27340 27344 :=
  @tile test 27340 4 (by kernel_check_true)

private theorem tile27344 : Holds test 27344 27348 :=
  @tile test 27344 4 (by kernel_check_true)

private theorem tile27348 : Holds test 27348 27352 :=
  @tile test 27348 4 (by kernel_check_true)

private theorem tile27352 : Holds test 27352 27356 :=
  @tile test 27352 4 (by kernel_check_true)

private theorem tile27356 : Holds test 27356 27360 :=
  @tile test 27356 4 (by kernel_check_true)

private theorem tile27360 : Holds test 27360 27364 :=
  @tile test 27360 4 (by kernel_check_true)

private theorem tile27364 : Holds test 27364 27368 :=
  @tile test 27364 4 (by kernel_check_true)

private theorem tile27368 : Holds test 27368 27372 :=
  @tile test 27368 4 (by kernel_check_true)

private theorem tile27372 : Holds test 27372 27376 :=
  @tile test 27372 4 (by kernel_check_true)

private theorem tile27376 : Holds test 27376 27380 :=
  @tile test 27376 4 (by kernel_check_true)

private theorem tile27380 : Holds test 27380 27384 :=
  @tile test 27380 4 (by kernel_check_true)

private theorem tile27384 : Holds test 27384 27388 :=
  @tile test 27384 4 (by kernel_check_true)

private theorem tile27388 : Holds test 27388 27392 :=
  @tile test 27388 4 (by kernel_check_true)

theorem rows27136 : Holds test 27136 27392 :=
  (join (join (join (join (join (join tile27136 tile27140) (join tile27144 tile27148)) (join (join tile27152 tile27156) (join tile27160 tile27164))) (join (join (join tile27168 tile27172) (join tile27176 tile27180)) (join (join tile27184 tile27188) (join tile27192 tile27196)))) (join (join (join (join tile27200 tile27204) (join tile27208 tile27212)) (join (join tile27216 tile27220) (join tile27224 tile27228))) (join (join (join tile27232 tile27236) (join tile27240 tile27244)) (join (join tile27248 tile27252) (join tile27256 tile27260))))) (join (join (join (join (join tile27264 tile27268) (join tile27272 tile27276)) (join (join tile27280 tile27284) (join tile27288 tile27292))) (join (join (join tile27296 tile27300) (join tile27304 tile27308)) (join (join tile27312 tile27316) (join tile27320 tile27324)))) (join (join (join (join tile27328 tile27332) (join tile27336 tile27340)) (join (join tile27344 tile27348) (join tile27352 tile27356))) (join (join (join tile27360 tile27364) (join tile27368 tile27372)) (join (join tile27376 tile27380) (join tile27384 tile27388))))))

end Levine.RankThreeLowModel
