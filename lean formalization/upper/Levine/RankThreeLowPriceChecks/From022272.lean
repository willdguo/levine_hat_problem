import Levine.RankThreePriceMachine
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open RankThreePriceMachine (test)
open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile22272 : Holds test 22272 22276 :=
  @tile test 22272 4 (by kernel_check_true)

private theorem tile22276 : Holds test 22276 22280 :=
  @tile test 22276 4 (by kernel_check_true)

private theorem tile22280 : Holds test 22280 22284 :=
  @tile test 22280 4 (by kernel_check_true)

private theorem tile22284 : Holds test 22284 22288 :=
  @tile test 22284 4 (by kernel_check_true)

private theorem tile22288 : Holds test 22288 22292 :=
  @tile test 22288 4 (by kernel_check_true)

private theorem tile22292 : Holds test 22292 22296 :=
  @tile test 22292 4 (by kernel_check_true)

private theorem tile22296 : Holds test 22296 22300 :=
  @tile test 22296 4 (by kernel_check_true)

private theorem tile22300 : Holds test 22300 22304 :=
  @tile test 22300 4 (by kernel_check_true)

private theorem tile22304 : Holds test 22304 22308 :=
  @tile test 22304 4 (by kernel_check_true)

private theorem tile22308 : Holds test 22308 22312 :=
  @tile test 22308 4 (by kernel_check_true)

private theorem tile22312 : Holds test 22312 22316 :=
  @tile test 22312 4 (by kernel_check_true)

private theorem tile22316 : Holds test 22316 22320 :=
  @tile test 22316 4 (by kernel_check_true)

private theorem tile22320 : Holds test 22320 22324 :=
  @tile test 22320 4 (by kernel_check_true)

private theorem tile22324 : Holds test 22324 22328 :=
  @tile test 22324 4 (by kernel_check_true)

private theorem tile22328 : Holds test 22328 22332 :=
  @tile test 22328 4 (by kernel_check_true)

private theorem tile22332 : Holds test 22332 22336 :=
  @tile test 22332 4 (by kernel_check_true)

private theorem tile22336 : Holds test 22336 22340 :=
  @tile test 22336 4 (by kernel_check_true)

private theorem tile22340 : Holds test 22340 22344 :=
  @tile test 22340 4 (by kernel_check_true)

private theorem tile22344 : Holds test 22344 22348 :=
  @tile test 22344 4 (by kernel_check_true)

private theorem tile22348 : Holds test 22348 22352 :=
  @tile test 22348 4 (by kernel_check_true)

private theorem tile22352 : Holds test 22352 22356 :=
  @tile test 22352 4 (by kernel_check_true)

private theorem tile22356 : Holds test 22356 22360 :=
  @tile test 22356 4 (by kernel_check_true)

private theorem tile22360 : Holds test 22360 22364 :=
  @tile test 22360 4 (by kernel_check_true)

private theorem tile22364 : Holds test 22364 22368 :=
  @tile test 22364 4 (by kernel_check_true)

private theorem tile22368 : Holds test 22368 22372 :=
  @tile test 22368 4 (by kernel_check_true)

private theorem tile22372 : Holds test 22372 22376 :=
  @tile test 22372 4 (by kernel_check_true)

private theorem tile22376 : Holds test 22376 22380 :=
  @tile test 22376 4 (by kernel_check_true)

private theorem tile22380 : Holds test 22380 22384 :=
  @tile test 22380 4 (by kernel_check_true)

private theorem tile22384 : Holds test 22384 22388 :=
  @tile test 22384 4 (by kernel_check_true)

private theorem tile22388 : Holds test 22388 22392 :=
  @tile test 22388 4 (by kernel_check_true)

private theorem tile22392 : Holds test 22392 22396 :=
  @tile test 22392 4 (by kernel_check_true)

private theorem tile22396 : Holds test 22396 22400 :=
  @tile test 22396 4 (by kernel_check_true)

private theorem tile22400 : Holds test 22400 22404 :=
  @tile test 22400 4 (by kernel_check_true)

private theorem tile22404 : Holds test 22404 22408 :=
  @tile test 22404 4 (by kernel_check_true)

private theorem tile22408 : Holds test 22408 22412 :=
  @tile test 22408 4 (by kernel_check_true)

private theorem tile22412 : Holds test 22412 22416 :=
  @tile test 22412 4 (by kernel_check_true)

private theorem tile22416 : Holds test 22416 22420 :=
  @tile test 22416 4 (by kernel_check_true)

private theorem tile22420 : Holds test 22420 22424 :=
  @tile test 22420 4 (by kernel_check_true)

private theorem tile22424 : Holds test 22424 22428 :=
  @tile test 22424 4 (by kernel_check_true)

private theorem tile22428 : Holds test 22428 22432 :=
  @tile test 22428 4 (by kernel_check_true)

private theorem tile22432 : Holds test 22432 22436 :=
  @tile test 22432 4 (by kernel_check_true)

private theorem tile22436 : Holds test 22436 22440 :=
  @tile test 22436 4 (by kernel_check_true)

private theorem tile22440 : Holds test 22440 22444 :=
  @tile test 22440 4 (by kernel_check_true)

private theorem tile22444 : Holds test 22444 22448 :=
  @tile test 22444 4 (by kernel_check_true)

private theorem tile22448 : Holds test 22448 22452 :=
  @tile test 22448 4 (by kernel_check_true)

private theorem tile22452 : Holds test 22452 22456 :=
  @tile test 22452 4 (by kernel_check_true)

private theorem tile22456 : Holds test 22456 22460 :=
  @tile test 22456 4 (by kernel_check_true)

private theorem tile22460 : Holds test 22460 22464 :=
  @tile test 22460 4 (by kernel_check_true)

private theorem tile22464 : Holds test 22464 22468 :=
  @tile test 22464 4 (by kernel_check_true)

private theorem tile22468 : Holds test 22468 22472 :=
  @tile test 22468 4 (by kernel_check_true)

private theorem tile22472 : Holds test 22472 22476 :=
  @tile test 22472 4 (by kernel_check_true)

private theorem tile22476 : Holds test 22476 22480 :=
  @tile test 22476 4 (by kernel_check_true)

private theorem tile22480 : Holds test 22480 22484 :=
  @tile test 22480 4 (by kernel_check_true)

private theorem tile22484 : Holds test 22484 22488 :=
  @tile test 22484 4 (by kernel_check_true)

private theorem tile22488 : Holds test 22488 22492 :=
  @tile test 22488 4 (by kernel_check_true)

private theorem tile22492 : Holds test 22492 22496 :=
  @tile test 22492 4 (by kernel_check_true)

private theorem tile22496 : Holds test 22496 22500 :=
  @tile test 22496 4 (by kernel_check_true)

private theorem tile22500 : Holds test 22500 22504 :=
  @tile test 22500 4 (by kernel_check_true)

private theorem tile22504 : Holds test 22504 22508 :=
  @tile test 22504 4 (by kernel_check_true)

private theorem tile22508 : Holds test 22508 22512 :=
  @tile test 22508 4 (by kernel_check_true)

private theorem tile22512 : Holds test 22512 22516 :=
  @tile test 22512 4 (by kernel_check_true)

private theorem tile22516 : Holds test 22516 22520 :=
  @tile test 22516 4 (by kernel_check_true)

private theorem tile22520 : Holds test 22520 22524 :=
  @tile test 22520 4 (by kernel_check_true)

private theorem tile22524 : Holds test 22524 22528 :=
  @tile test 22524 4 (by kernel_check_true)

theorem rows22272 : Holds test 22272 22528 :=
  (join (join (join (join (join (join tile22272 tile22276) (join tile22280 tile22284)) (join (join tile22288 tile22292) (join tile22296 tile22300))) (join (join (join tile22304 tile22308) (join tile22312 tile22316)) (join (join tile22320 tile22324) (join tile22328 tile22332)))) (join (join (join (join tile22336 tile22340) (join tile22344 tile22348)) (join (join tile22352 tile22356) (join tile22360 tile22364))) (join (join (join tile22368 tile22372) (join tile22376 tile22380)) (join (join tile22384 tile22388) (join tile22392 tile22396))))) (join (join (join (join (join tile22400 tile22404) (join tile22408 tile22412)) (join (join tile22416 tile22420) (join tile22424 tile22428))) (join (join (join tile22432 tile22436) (join tile22440 tile22444)) (join (join tile22448 tile22452) (join tile22456 tile22460)))) (join (join (join (join tile22464 tile22468) (join tile22472 tile22476)) (join (join tile22480 tile22484) (join tile22488 tile22492))) (join (join (join tile22496 tile22500) (join tile22504 tile22508)) (join (join tile22512 tile22516) (join tile22520 tile22524))))))

end Levine.RankThreeLowModel
