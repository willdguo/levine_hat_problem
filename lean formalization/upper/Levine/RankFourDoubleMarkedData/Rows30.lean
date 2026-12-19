import Levine.RankFourDoubleMarkedPacked

namespace Levine.RankFourDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p2503 : Holds accept 2503 2509 := @tile accept 2503 6 (by kernel_check_true)
private theorem p2509 : Holds accept 2509 2623 := @tile accept 2509 114 (by kernel_check_true)
private theorem p2623 : Holds accept 2623 2639 := @tile accept 2623 16 (by kernel_check_true)
private theorem p2639 : Holds accept 2639 2668 := @tile accept 2639 29 (by kernel_check_true)
private theorem p2668 : Holds accept 2668 2708 := @tile accept 2668 40 (by kernel_check_true)
private theorem p2708 : Holds accept 2708 2754 := @tile accept 2708 46 (by kernel_check_true)
private theorem p2754 : Holds accept 2754 2834 := @tile accept 2754 80 (by kernel_check_true)
private theorem p2834 : Holds accept 2834 2865 := @tile accept 2834 31 (by kernel_check_true)
private theorem p2865 : Holds accept 2865 2869 := @tile accept 2865 4 (by kernel_check_true)
private theorem p2869 : Holds accept 2869 2887 := @tile accept 2869 18 (by kernel_check_true)
private theorem p2887 : Holds accept 2887 2959 := @tile accept 2887 72 (by kernel_check_true)
private theorem p2959 : Holds accept 2959 3189 := @tile accept 2959 230 (by kernel_check_true)
private theorem p3189 : Holds accept 3189 3313 := @tile accept 3189 124 (by kernel_check_true)
private theorem p3313 : Holds accept 3313 3337 := @tile accept 3313 24 (by kernel_check_true)
private theorem p3337 : Holds accept 3337 3466 := @tile accept 3337 129 (by kernel_check_true)

theorem rows30 : Holds accept 2503 3466 :=
  (join (join (join p2503 (join p2509 p2623)) (join (join p2639 p2668) (join p2708 p2754))) (join (join (join p2834 p2865) (join p2869 p2887)) (join (join p2959 p3189) (join p3313 p3337))))

end Levine.RankFourDoubleMarked
