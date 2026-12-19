import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile43264 : Holds test 43264 43268 :=
  @tile test 43264 4 (by kernel_check_true)

private theorem tile43268 : Holds test 43268 43272 :=
  @tile test 43268 4 (by kernel_check_true)

private theorem tile43272 : Holds test 43272 43276 :=
  @tile test 43272 4 (by kernel_check_true)

private theorem tile43276 : Holds test 43276 43280 :=
  @tile test 43276 4 (by kernel_check_true)

private theorem tile43280 : Holds test 43280 43284 :=
  @tile test 43280 4 (by kernel_check_true)

private theorem tile43284 : Holds test 43284 43288 :=
  @tile test 43284 4 (by kernel_check_true)

private theorem tile43288 : Holds test 43288 43292 :=
  @tile test 43288 4 (by kernel_check_true)

private theorem tile43292 : Holds test 43292 43296 :=
  @tile test 43292 4 (by kernel_check_true)

private theorem tile43296 : Holds test 43296 43300 :=
  @tile test 43296 4 (by kernel_check_true)

private theorem tile43300 : Holds test 43300 43304 :=
  @tile test 43300 4 (by kernel_check_true)

private theorem tile43304 : Holds test 43304 43308 :=
  @tile test 43304 4 (by kernel_check_true)

private theorem tile43308 : Holds test 43308 43312 :=
  @tile test 43308 4 (by kernel_check_true)

private theorem tile43312 : Holds test 43312 43316 :=
  @tile test 43312 4 (by kernel_check_true)

private theorem tile43316 : Holds test 43316 43320 :=
  @tile test 43316 4 (by kernel_check_true)

private theorem tile43320 : Holds test 43320 43324 :=
  @tile test 43320 4 (by kernel_check_true)

private theorem tile43324 : Holds test 43324 43328 :=
  @tile test 43324 4 (by kernel_check_true)

private theorem tile43328 : Holds test 43328 43332 :=
  @tile test 43328 4 (by kernel_check_true)

private theorem tile43332 : Holds test 43332 43336 :=
  @tile test 43332 4 (by kernel_check_true)

private theorem tile43336 : Holds test 43336 43340 :=
  @tile test 43336 4 (by kernel_check_true)

private theorem tile43340 : Holds test 43340 43344 :=
  @tile test 43340 4 (by kernel_check_true)

private theorem tile43344 : Holds test 43344 43348 :=
  @tile test 43344 4 (by kernel_check_true)

private theorem tile43348 : Holds test 43348 43352 :=
  @tile test 43348 4 (by kernel_check_true)

private theorem tile43352 : Holds test 43352 43356 :=
  @tile test 43352 4 (by kernel_check_true)

private theorem tile43356 : Holds test 43356 43360 :=
  @tile test 43356 4 (by kernel_check_true)

private theorem tile43360 : Holds test 43360 43364 :=
  @tile test 43360 4 (by kernel_check_true)

private theorem tile43364 : Holds test 43364 43368 :=
  @tile test 43364 4 (by kernel_check_true)

private theorem tile43368 : Holds test 43368 43372 :=
  @tile test 43368 4 (by kernel_check_true)

private theorem tile43372 : Holds test 43372 43376 :=
  @tile test 43372 4 (by kernel_check_true)

private theorem tile43376 : Holds test 43376 43380 :=
  @tile test 43376 4 (by kernel_check_true)

private theorem tile43380 : Holds test 43380 43384 :=
  @tile test 43380 4 (by kernel_check_true)

private theorem tile43384 : Holds test 43384 43388 :=
  @tile test 43384 4 (by kernel_check_true)

private theorem tile43388 : Holds test 43388 43392 :=
  @tile test 43388 4 (by kernel_check_true)

private theorem tile43392 : Holds test 43392 43396 :=
  @tile test 43392 4 (by kernel_check_true)

private theorem tile43396 : Holds test 43396 43400 :=
  @tile test 43396 4 (by kernel_check_true)

private theorem tile43400 : Holds test 43400 43404 :=
  @tile test 43400 4 (by kernel_check_true)

private theorem tile43404 : Holds test 43404 43408 :=
  @tile test 43404 4 (by kernel_check_true)

private theorem tile43408 : Holds test 43408 43412 :=
  @tile test 43408 4 (by kernel_check_true)

private theorem tile43412 : Holds test 43412 43416 :=
  @tile test 43412 4 (by kernel_check_true)

private theorem tile43416 : Holds test 43416 43420 :=
  @tile test 43416 4 (by kernel_check_true)

private theorem tile43420 : Holds test 43420 43424 :=
  @tile test 43420 4 (by kernel_check_true)

private theorem tile43424 : Holds test 43424 43428 :=
  @tile test 43424 4 (by kernel_check_true)

private theorem tile43428 : Holds test 43428 43432 :=
  @tile test 43428 4 (by kernel_check_true)

private theorem tile43432 : Holds test 43432 43436 :=
  @tile test 43432 4 (by kernel_check_true)

private theorem tile43436 : Holds test 43436 43440 :=
  @tile test 43436 4 (by kernel_check_true)

private theorem tile43440 : Holds test 43440 43444 :=
  @tile test 43440 4 (by kernel_check_true)

private theorem tile43444 : Holds test 43444 43448 :=
  @tile test 43444 4 (by kernel_check_true)

private theorem tile43448 : Holds test 43448 43452 :=
  @tile test 43448 4 (by kernel_check_true)

private theorem tile43452 : Holds test 43452 43456 :=
  @tile test 43452 4 (by kernel_check_true)

private theorem tile43456 : Holds test 43456 43460 :=
  @tile test 43456 4 (by kernel_check_true)

private theorem tile43460 : Holds test 43460 43464 :=
  @tile test 43460 4 (by kernel_check_true)

private theorem tile43464 : Holds test 43464 43468 :=
  @tile test 43464 4 (by kernel_check_true)

private theorem tile43468 : Holds test 43468 43472 :=
  @tile test 43468 4 (by kernel_check_true)

private theorem tile43472 : Holds test 43472 43476 :=
  @tile test 43472 4 (by kernel_check_true)

private theorem tile43476 : Holds test 43476 43480 :=
  @tile test 43476 4 (by kernel_check_true)

private theorem tile43480 : Holds test 43480 43484 :=
  @tile test 43480 4 (by kernel_check_true)

private theorem tile43484 : Holds test 43484 43488 :=
  @tile test 43484 4 (by kernel_check_true)

private theorem tile43488 : Holds test 43488 43492 :=
  @tile test 43488 4 (by kernel_check_true)

private theorem tile43492 : Holds test 43492 43496 :=
  @tile test 43492 4 (by kernel_check_true)

private theorem tile43496 : Holds test 43496 43500 :=
  @tile test 43496 4 (by kernel_check_true)

private theorem tile43500 : Holds test 43500 43504 :=
  @tile test 43500 4 (by kernel_check_true)

private theorem tile43504 : Holds test 43504 43508 :=
  @tile test 43504 4 (by kernel_check_true)

private theorem tile43508 : Holds test 43508 43512 :=
  @tile test 43508 4 (by kernel_check_true)

private theorem tile43512 : Holds test 43512 43516 :=
  @tile test 43512 4 (by kernel_check_true)

private theorem tile43516 : Holds test 43516 43520 :=
  @tile test 43516 4 (by kernel_check_true)

theorem rows43264 : Holds test 43264 43520 :=
  (join (join (join (join (join (join tile43264 tile43268) (join tile43272 tile43276)) (join (join tile43280 tile43284) (join tile43288 tile43292))) (join (join (join tile43296 tile43300) (join tile43304 tile43308)) (join (join tile43312 tile43316) (join tile43320 tile43324)))) (join (join (join (join tile43328 tile43332) (join tile43336 tile43340)) (join (join tile43344 tile43348) (join tile43352 tile43356))) (join (join (join tile43360 tile43364) (join tile43368 tile43372)) (join (join tile43376 tile43380) (join tile43384 tile43388))))) (join (join (join (join (join tile43392 tile43396) (join tile43400 tile43404)) (join (join tile43408 tile43412) (join tile43416 tile43420))) (join (join (join tile43424 tile43428) (join tile43432 tile43436)) (join (join tile43440 tile43444) (join tile43448 tile43452)))) (join (join (join (join tile43456 tile43460) (join tile43464 tile43468)) (join (join tile43472 tile43476) (join tile43480 tile43484))) (join (join (join tile43488 tile43492) (join tile43496 tile43500)) (join (join tile43504 tile43508) (join tile43512 tile43516))))))

end Levine.RankThreeLowModel
