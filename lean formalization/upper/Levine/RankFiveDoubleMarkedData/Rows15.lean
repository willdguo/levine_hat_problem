import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p297 : Holds accept 297 308 := @tile accept 297 11 (by kernel_check_true)
private theorem p308 : Holds accept 308 337 := @tile accept 308 29 (by kernel_check_true)
private theorem p337 : Holds accept 337 358 := @tile accept 337 21 (by kernel_check_true)
private theorem p358 : Holds accept 358 368 := @tile accept 358 10 (by kernel_check_true)
private theorem p368 : Holds accept 368 369 := @tile accept 368 1 (by kernel_check_true)
private theorem p369 : Holds accept 369 442 := @tile accept 369 73 (by kernel_check_true)
private theorem p442 : Holds accept 442 471 := @tile accept 442 29 (by kernel_check_true)
private theorem p471 : Holds accept 471 508 := @tile accept 471 37 (by kernel_check_true)
private theorem p508 : Holds accept 508 516 := @tile accept 508 8 (by kernel_check_true)
private theorem p516 : Holds accept 516 523 := @tile accept 516 7 (by kernel_check_true)
private theorem p523 : Holds accept 523 525 := @tile accept 523 2 (by kernel_check_true)
private theorem p525 : Holds accept 525 526 := @tile accept 525 1 (by kernel_check_true)
private theorem p526 : Holds accept 526 528 := @tile accept 526 2 (by kernel_check_true)
private theorem p528 : Holds accept 528 566 := @tile accept 528 38 (by kernel_check_true)
private theorem p566 : Holds accept 566 579 := @tile accept 566 13 (by kernel_check_true)

theorem rows15 : Holds accept 297 579 :=
  (join (join (join p297 (join p308 p337)) (join (join p358 p368) (join p369 p442))) (join (join (join p471 p508) (join p516 p523)) (join (join p525 p526) (join p528 p566))))

end Levine.RankFiveDoubleMarked
