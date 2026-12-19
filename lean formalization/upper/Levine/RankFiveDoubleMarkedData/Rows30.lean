import Levine.RankFiveDoubleMarkedPacked

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p579 : Holds accept 579 580 := @tile accept 579 1 (by kernel_check_true)
private theorem p580 : Holds accept 580 709 := @tile accept 580 129 (by kernel_check_true)
private theorem p709 : Holds accept 709 735 := @tile accept 709 26 (by kernel_check_true)
private theorem p735 : Holds accept 735 771 := @tile accept 735 36 (by kernel_check_true)
private theorem p771 : Holds accept 771 793 := @tile accept 771 22 (by kernel_check_true)
private theorem p793 : Holds accept 793 795 := @tile accept 793 2 (by kernel_check_true)
private theorem p795 : Holds accept 795 804 := @tile accept 795 9 (by kernel_check_true)
private theorem p804 : Holds accept 804 810 := @tile accept 804 6 (by kernel_check_true)
private theorem p810 : Holds accept 810 843 := @tile accept 810 33 (by kernel_check_true)
private theorem p843 : Holds accept 843 844 := @tile accept 843 1 (by kernel_check_true)
private theorem p844 : Holds accept 844 851 := @tile accept 844 7 (by kernel_check_true)
private theorem p851 : Holds accept 851 854 := @tile accept 851 3 (by kernel_check_true)
private theorem p854 : Holds accept 854 967 := @tile accept 854 113 (by kernel_check_true)
private theorem p967 : Holds accept 967 974 := @tile accept 967 7 (by kernel_check_true)
private theorem p974 : Holds accept 974 980 := @tile accept 974 6 (by kernel_check_true)

theorem rows30 : Holds accept 579 980 :=
  (join (join (join p579 (join p580 p709)) (join (join p735 p771) (join p793 p795))) (join (join (join p804 p810) (join p843 p844)) (join (join p851 p854) (join p967 p974))))

end Levine.RankFiveDoubleMarked
