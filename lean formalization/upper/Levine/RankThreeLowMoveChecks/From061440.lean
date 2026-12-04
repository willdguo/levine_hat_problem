import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowData
open SpaceCensus.CensusTable

set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 65536

private theorem tile61440 : Holds moveTest 61440 61472 :=
  @tile moveTest 61440 32 (by kernel_check_true)

private theorem tile61472 : Holds moveTest 61472 61504 :=
  @tile moveTest 61472 32 (by kernel_check_true)

private theorem tile61504 : Holds moveTest 61504 61536 :=
  @tile moveTest 61504 32 (by kernel_check_true)

private theorem tile61536 : Holds moveTest 61536 61568 :=
  @tile moveTest 61536 32 (by kernel_check_true)

private theorem tile61568 : Holds moveTest 61568 61600 :=
  @tile moveTest 61568 32 (by kernel_check_true)

private theorem tile61600 : Holds moveTest 61600 61632 :=
  @tile moveTest 61600 32 (by kernel_check_true)

private theorem tile61632 : Holds moveTest 61632 61664 :=
  @tile moveTest 61632 32 (by kernel_check_true)

private theorem tile61664 : Holds moveTest 61664 61696 :=
  @tile moveTest 61664 32 (by kernel_check_true)

private theorem tile61696 : Holds moveTest 61696 61728 :=
  @tile moveTest 61696 32 (by kernel_check_true)

private theorem tile61728 : Holds moveTest 61728 61760 :=
  @tile moveTest 61728 32 (by kernel_check_true)

private theorem tile61760 : Holds moveTest 61760 61792 :=
  @tile moveTest 61760 32 (by kernel_check_true)

private theorem tile61792 : Holds moveTest 61792 61824 :=
  @tile moveTest 61792 32 (by kernel_check_true)

private theorem tile61824 : Holds moveTest 61824 61856 :=
  @tile moveTest 61824 32 (by kernel_check_true)

private theorem tile61856 : Holds moveTest 61856 61888 :=
  @tile moveTest 61856 32 (by kernel_check_true)

private theorem tile61888 : Holds moveTest 61888 61920 :=
  @tile moveTest 61888 32 (by kernel_check_true)

private theorem tile61920 : Holds moveTest 61920 61952 :=
  @tile moveTest 61920 32 (by kernel_check_true)

private theorem tile61952 : Holds moveTest 61952 61984 :=
  @tile moveTest 61952 32 (by kernel_check_true)

private theorem tile61984 : Holds moveTest 61984 62016 :=
  @tile moveTest 61984 32 (by kernel_check_true)

private theorem tile62016 : Holds moveTest 62016 62048 :=
  @tile moveTest 62016 32 (by kernel_check_true)

private theorem tile62048 : Holds moveTest 62048 62080 :=
  @tile moveTest 62048 32 (by kernel_check_true)

private theorem tile62080 : Holds moveTest 62080 62112 :=
  @tile moveTest 62080 32 (by kernel_check_true)

private theorem tile62112 : Holds moveTest 62112 62144 :=
  @tile moveTest 62112 32 (by kernel_check_true)

private theorem tile62144 : Holds moveTest 62144 62176 :=
  @tile moveTest 62144 32 (by kernel_check_true)

private theorem tile62176 : Holds moveTest 62176 62208 :=
  @tile moveTest 62176 32 (by kernel_check_true)

private theorem tile62208 : Holds moveTest 62208 62240 :=
  @tile moveTest 62208 32 (by kernel_check_true)

private theorem tile62240 : Holds moveTest 62240 62272 :=
  @tile moveTest 62240 32 (by kernel_check_true)

private theorem tile62272 : Holds moveTest 62272 62304 :=
  @tile moveTest 62272 32 (by kernel_check_true)

private theorem tile62304 : Holds moveTest 62304 62336 :=
  @tile moveTest 62304 32 (by kernel_check_true)

private theorem tile62336 : Holds moveTest 62336 62368 :=
  @tile moveTest 62336 32 (by kernel_check_true)

private theorem tile62368 : Holds moveTest 62368 62400 :=
  @tile moveTest 62368 32 (by kernel_check_true)

private theorem tile62400 : Holds moveTest 62400 62432 :=
  @tile moveTest 62400 32 (by kernel_check_true)

private theorem tile62432 : Holds moveTest 62432 62464 :=
  @tile moveTest 62432 32 (by kernel_check_true)

private theorem tile62464 : Holds moveTest 62464 62496 :=
  @tile moveTest 62464 32 (by kernel_check_true)

private theorem tile62496 : Holds moveTest 62496 62528 :=
  @tile moveTest 62496 32 (by kernel_check_true)

private theorem tile62528 : Holds moveTest 62528 62560 :=
  @tile moveTest 62528 32 (by kernel_check_true)

private theorem tile62560 : Holds moveTest 62560 62592 :=
  @tile moveTest 62560 32 (by kernel_check_true)

private theorem tile62592 : Holds moveTest 62592 62624 :=
  @tile moveTest 62592 32 (by kernel_check_true)

private theorem tile62624 : Holds moveTest 62624 62656 :=
  @tile moveTest 62624 32 (by kernel_check_true)

private theorem tile62656 : Holds moveTest 62656 62688 :=
  @tile moveTest 62656 32 (by kernel_check_true)

private theorem tile62688 : Holds moveTest 62688 62720 :=
  @tile moveTest 62688 32 (by kernel_check_true)

private theorem tile62720 : Holds moveTest 62720 62752 :=
  @tile moveTest 62720 32 (by kernel_check_true)

private theorem tile62752 : Holds moveTest 62752 62784 :=
  @tile moveTest 62752 32 (by kernel_check_true)

private theorem tile62784 : Holds moveTest 62784 62816 :=
  @tile moveTest 62784 32 (by kernel_check_true)

private theorem tile62816 : Holds moveTest 62816 62848 :=
  @tile moveTest 62816 32 (by kernel_check_true)

private theorem tile62848 : Holds moveTest 62848 62880 :=
  @tile moveTest 62848 32 (by kernel_check_true)

private theorem tile62880 : Holds moveTest 62880 62912 :=
  @tile moveTest 62880 32 (by kernel_check_true)

private theorem tile62912 : Holds moveTest 62912 62944 :=
  @tile moveTest 62912 32 (by kernel_check_true)

private theorem tile62944 : Holds moveTest 62944 62976 :=
  @tile moveTest 62944 32 (by kernel_check_true)

private theorem tile62976 : Holds moveTest 62976 63008 :=
  @tile moveTest 62976 32 (by kernel_check_true)

private theorem tile63008 : Holds moveTest 63008 63040 :=
  @tile moveTest 63008 32 (by kernel_check_true)

private theorem tile63040 : Holds moveTest 63040 63072 :=
  @tile moveTest 63040 32 (by kernel_check_true)

private theorem tile63072 : Holds moveTest 63072 63104 :=
  @tile moveTest 63072 32 (by kernel_check_true)

private theorem tile63104 : Holds moveTest 63104 63136 :=
  @tile moveTest 63104 32 (by kernel_check_true)

private theorem tile63136 : Holds moveTest 63136 63168 :=
  @tile moveTest 63136 32 (by kernel_check_true)

private theorem tile63168 : Holds moveTest 63168 63200 :=
  @tile moveTest 63168 32 (by kernel_check_true)

private theorem tile63200 : Holds moveTest 63200 63232 :=
  @tile moveTest 63200 32 (by kernel_check_true)

private theorem tile63232 : Holds moveTest 63232 63264 :=
  @tile moveTest 63232 32 (by kernel_check_true)

private theorem tile63264 : Holds moveTest 63264 63296 :=
  @tile moveTest 63264 32 (by kernel_check_true)

private theorem tile63296 : Holds moveTest 63296 63328 :=
  @tile moveTest 63296 32 (by kernel_check_true)

private theorem tile63328 : Holds moveTest 63328 63360 :=
  @tile moveTest 63328 32 (by kernel_check_true)

private theorem tile63360 : Holds moveTest 63360 63392 :=
  @tile moveTest 63360 32 (by kernel_check_true)

private theorem tile63392 : Holds moveTest 63392 63424 :=
  @tile moveTest 63392 32 (by kernel_check_true)

private theorem tile63424 : Holds moveTest 63424 63456 :=
  @tile moveTest 63424 32 (by kernel_check_true)

private theorem tile63456 : Holds moveTest 63456 63488 :=
  @tile moveTest 63456 32 (by kernel_check_true)

theorem rows61440 : Holds moveTest 61440 63488 :=
  (join (join (join (join (join (join tile61440 tile61472) (join tile61504 tile61536)) (join (join tile61568 tile61600) (join tile61632 tile61664))) (join (join (join tile61696 tile61728) (join tile61760 tile61792)) (join (join tile61824 tile61856) (join tile61888 tile61920)))) (join (join (join (join tile61952 tile61984) (join tile62016 tile62048)) (join (join tile62080 tile62112) (join tile62144 tile62176))) (join (join (join tile62208 tile62240) (join tile62272 tile62304)) (join (join tile62336 tile62368) (join tile62400 tile62432))))) (join (join (join (join (join tile62464 tile62496) (join tile62528 tile62560)) (join (join tile62592 tile62624) (join tile62656 tile62688))) (join (join (join tile62720 tile62752) (join tile62784 tile62816)) (join (join tile62848 tile62880) (join tile62912 tile62944)))) (join (join (join (join tile62976 tile63008) (join tile63040 tile63072)) (join (join tile63104 tile63136) (join tile63168 tile63200))) (join (join (join tile63232 tile63264) (join tile63296 tile63328)) (join (join tile63360 tile63392) (join tile63424 tile63456))))))

end Levine.RankThreeLowData
