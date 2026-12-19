import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p3462 : Holds shared 3462 3493 := @tile shared 3462 31 (by kernel_check_true)
private theorem p3493 : Holds shared 3493 3529 := @tile shared 3493 36 (by kernel_check_true)
private theorem p3529 : Holds shared 3529 3531 := @tile shared 3529 2 (by kernel_check_true)
private theorem p3531 : Holds shared 3531 3533 := @tile shared 3531 2 (by kernel_check_true)
private theorem p3533 : Holds shared 3533 3574 := @tile shared 3533 41 (by kernel_check_true)
private theorem p3574 : Holds shared 3574 3587 := @tile shared 3574 13 (by kernel_check_true)
private theorem p3587 : Holds shared 3587 3595 := @tile shared 3587 8 (by kernel_check_true)
private theorem p3595 : Holds shared 3595 3666 := @tile shared 3595 71 (by kernel_check_true)
private theorem p3666 : Holds shared 3666 3733 := @tile shared 3666 67 (by kernel_check_true)
private theorem p3733 : Holds shared 3733 3736 := @tile shared 3733 3 (by kernel_check_true)
private theorem p3736 : Holds shared 3736 3738 := @tile shared 3736 2 (by kernel_check_true)
private theorem p3738 : Holds shared 3738 3763 := @tile shared 3738 25 (by kernel_check_true)
private theorem p3763 : Holds shared 3763 3795 := @tile shared 3763 32 (by kernel_check_true)
private theorem p3795 : Holds shared 3795 3808 := @tile shared 3795 13 (by kernel_check_true)
private theorem p3808 : Holds shared 3808 3821 := @tile shared 3808 13 (by kernel_check_true)

theorem rows165 : Holds accept 3462 3821 := by
  rw [← shared_eq]
  exact (join (join (join p3462 (join p3493 p3529)) (join (join p3531 p3533) (join p3574 p3587))) (join (join (join p3595 p3666) (join p3733 p3736)) (join (join p3738 p3763) (join p3795 p3808))))

end Levine.RankFiveDoubleMarked
