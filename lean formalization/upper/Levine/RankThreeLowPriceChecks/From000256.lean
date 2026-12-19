import Levine.RankThreeLowModel
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowModel
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile256 : Holds test 256 260 :=
  @tile test 256 4 (by kernel_check_true)

private theorem tile260 : Holds test 260 264 :=
  @tile test 260 4 (by kernel_check_true)

private theorem tile264 : Holds test 264 268 :=
  @tile test 264 4 (by kernel_check_true)

private theorem tile268 : Holds test 268 272 :=
  @tile test 268 4 (by kernel_check_true)

private theorem tile272 : Holds test 272 276 :=
  @tile test 272 4 (by kernel_check_true)

private theorem tile276 : Holds test 276 280 :=
  @tile test 276 4 (by kernel_check_true)

private theorem tile280 : Holds test 280 284 :=
  @tile test 280 4 (by kernel_check_true)

private theorem tile284 : Holds test 284 288 :=
  @tile test 284 4 (by kernel_check_true)

private theorem tile288 : Holds test 288 292 :=
  @tile test 288 4 (by kernel_check_true)

private theorem tile292 : Holds test 292 296 :=
  @tile test 292 4 (by kernel_check_true)

private theorem tile296 : Holds test 296 300 :=
  @tile test 296 4 (by kernel_check_true)

private theorem tile300 : Holds test 300 304 :=
  @tile test 300 4 (by kernel_check_true)

private theorem tile304 : Holds test 304 308 :=
  @tile test 304 4 (by kernel_check_true)

private theorem tile308 : Holds test 308 312 :=
  @tile test 308 4 (by kernel_check_true)

private theorem tile312 : Holds test 312 316 :=
  @tile test 312 4 (by kernel_check_true)

private theorem tile316 : Holds test 316 320 :=
  @tile test 316 4 (by kernel_check_true)

private theorem tile320 : Holds test 320 324 :=
  @tile test 320 4 (by kernel_check_true)

private theorem tile324 : Holds test 324 328 :=
  @tile test 324 4 (by kernel_check_true)

private theorem tile328 : Holds test 328 332 :=
  @tile test 328 4 (by kernel_check_true)

private theorem tile332 : Holds test 332 336 :=
  @tile test 332 4 (by kernel_check_true)

private theorem tile336 : Holds test 336 340 :=
  @tile test 336 4 (by kernel_check_true)

private theorem tile340 : Holds test 340 344 :=
  @tile test 340 4 (by kernel_check_true)

private theorem tile344 : Holds test 344 348 :=
  @tile test 344 4 (by kernel_check_true)

private theorem tile348 : Holds test 348 352 :=
  @tile test 348 4 (by kernel_check_true)

private theorem tile352 : Holds test 352 356 :=
  @tile test 352 4 (by kernel_check_true)

private theorem tile356 : Holds test 356 360 :=
  @tile test 356 4 (by kernel_check_true)

private theorem tile360 : Holds test 360 364 :=
  @tile test 360 4 (by kernel_check_true)

private theorem tile364 : Holds test 364 368 :=
  @tile test 364 4 (by kernel_check_true)

private theorem tile368 : Holds test 368 372 :=
  @tile test 368 4 (by kernel_check_true)

private theorem tile372 : Holds test 372 376 :=
  @tile test 372 4 (by kernel_check_true)

private theorem tile376 : Holds test 376 380 :=
  @tile test 376 4 (by kernel_check_true)

private theorem tile380 : Holds test 380 384 :=
  @tile test 380 4 (by kernel_check_true)

private theorem tile384 : Holds test 384 388 :=
  @tile test 384 4 (by kernel_check_true)

private theorem tile388 : Holds test 388 392 :=
  @tile test 388 4 (by kernel_check_true)

private theorem tile392 : Holds test 392 396 :=
  @tile test 392 4 (by kernel_check_true)

private theorem tile396 : Holds test 396 400 :=
  @tile test 396 4 (by kernel_check_true)

private theorem tile400 : Holds test 400 404 :=
  @tile test 400 4 (by kernel_check_true)

private theorem tile404 : Holds test 404 408 :=
  @tile test 404 4 (by kernel_check_true)

private theorem tile408 : Holds test 408 412 :=
  @tile test 408 4 (by kernel_check_true)

private theorem tile412 : Holds test 412 413 :=
  @tile test 412 1 (by kernel_check_true)

private theorem tile413 : Holds test 413 414 :=
  @tile test 413 1 (by kernel_check_true)

private theorem tile414 : Holds test 414 415 :=
  @tile test 414 1 (by kernel_check_true)

private theorem tile415 : Holds test 415 416 :=
  @tile test 415 1 (by kernel_check_true)

private theorem tile416 : Holds test 416 420 :=
  @tile test 416 4 (by kernel_check_true)

private theorem tile420 : Holds test 420 424 :=
  @tile test 420 4 (by kernel_check_true)

private theorem tile424 : Holds test 424 428 :=
  @tile test 424 4 (by kernel_check_true)

private theorem tile428 : Holds test 428 432 :=
  @tile test 428 4 (by kernel_check_true)

private theorem tile432 : Holds test 432 436 :=
  @tile test 432 4 (by kernel_check_true)

private theorem tile436 : Holds test 436 440 :=
  @tile test 436 4 (by kernel_check_true)

private theorem tile440 : Holds test 440 444 :=
  @tile test 440 4 (by kernel_check_true)

private theorem tile444 : Holds test 444 448 :=
  @tile test 444 4 (by kernel_check_true)

private theorem tile448 : Holds test 448 452 :=
  @tile test 448 4 (by kernel_check_true)

private theorem tile452 : Holds test 452 456 :=
  @tile test 452 4 (by kernel_check_true)

private theorem tile456 : Holds test 456 460 :=
  @tile test 456 4 (by kernel_check_true)

private theorem tile460 : Holds test 460 464 :=
  @tile test 460 4 (by kernel_check_true)

private theorem tile464 : Holds test 464 468 :=
  @tile test 464 4 (by kernel_check_true)

private theorem tile468 : Holds test 468 472 :=
  @tile test 468 4 (by kernel_check_true)

private theorem tile472 : Holds test 472 476 :=
  @tile test 472 4 (by kernel_check_true)

private theorem tile476 : Holds test 476 480 :=
  @tile test 476 4 (by kernel_check_true)

private theorem tile480 : Holds test 480 484 :=
  @tile test 480 4 (by kernel_check_true)

private theorem tile484 : Holds test 484 488 :=
  @tile test 484 4 (by kernel_check_true)

private theorem tile488 : Holds test 488 492 :=
  @tile test 488 4 (by kernel_check_true)

private theorem tile492 : Holds test 492 496 :=
  @tile test 492 4 (by kernel_check_true)

private theorem tile496 : Holds test 496 500 :=
  @tile test 496 4 (by kernel_check_true)

private theorem tile500 : Holds test 500 504 :=
  @tile test 500 4 (by kernel_check_true)

private theorem tile504 : Holds test 504 508 :=
  @tile test 504 4 (by kernel_check_true)

private theorem tile508 : Holds test 508 512 :=
  @tile test 508 4 (by kernel_check_true)

theorem rows256 : Holds test 256 512 :=
  (join (join (join (join (join (join tile256 tile260) (join tile264 tile268)) (join (join tile272 tile276) (join tile280 tile284))) (join (join (join tile288 tile292) (join tile296 tile300)) (join (join tile304 tile308) (join tile312 tile316)))) (join (join (join (join tile320 tile324) (join tile328 tile332)) (join (join tile336 tile340) (join tile344 tile348))) (join (join (join tile352 tile356) (join tile360 tile364)) (join (join tile368 tile372) (join tile376 (join tile380 tile384)))))) (join (join (join (join (join tile388 tile392) (join tile396 tile400)) (join (join tile404 tile408) (join tile412 tile413))) (join (join (join tile414 tile415) (join tile416 tile420)) (join (join tile424 tile428) (join tile432 (join tile436 tile440))))) (join (join (join (join tile444 tile448) (join tile452 tile456)) (join (join tile460 tile464) (join tile468 tile472))) (join (join (join tile476 tile480) (join tile484 tile488)) (join (join tile492 tile496) (join tile500 (join tile504 tile508)))))))

end Levine.RankThreeLowModel
