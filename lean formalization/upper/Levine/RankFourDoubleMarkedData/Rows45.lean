import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p3466 : Holds accept 3466 3468 := @tile accept 3466 2 (by kernel_check_true)
private theorem p3468 : Holds accept 3468 3488 := @tile accept 3468 20 (by kernel_check_true)
private theorem p3488 : Holds accept 3488 3490 := @tile accept 3488 2 (by kernel_check_true)
private theorem p3490 : Holds accept 3490 3513 := @tile accept 3490 23 (by kernel_check_true)
private theorem p3513 : Holds accept 3513 3579 := @tile accept 3513 66 (by kernel_check_true)
private theorem p3579 : Holds accept 3579 3627 := @tile accept 3579 48 (by kernel_check_true)
private theorem p3627 : Holds accept 3627 4076 := @tile accept 3627 449 (by kernel_check_true)
private theorem p4076 : Holds accept 4076 4079 := @tile accept 4076 3 (by kernel_check_true)
private theorem p4079 : Holds accept 4079 4096 := @tile accept 4079 17 (by kernel_check_true)
private theorem p4096 : Holds accept 4096 4111 := @tile accept 4096 15 (by kernel_check_true)
private theorem p4111 : Holds accept 4111 4160 := @tile accept 4111 49 (by kernel_check_true)
private theorem p4160 : Holds accept 4160 4914 := @tile accept 4160 754 (by kernel_check_true)
private theorem p4914 : Holds accept 4914 5024 := @tile accept 4914 110 (by kernel_check_true)
private theorem p5024 : Holds accept 5024 5091 := @tile accept 5024 67 (by kernel_check_true)
private theorem p5091 : Holds accept 5091 5117 := @tile accept 5091 26 (by kernel_check_true)

theorem rows45 : Holds accept 3466 5117 :=
  (join (join (join p3466 (join p3468 p3488)) (join (join p3490 p3513) (join p3579 p3627))) (join (join (join p4076 p4079) (join p4096 p4111)) (join (join p4160 p4914) (join p5024 p5091))))

end Levine.RankFourDoubleMarked
