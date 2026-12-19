import Levine.RankFiveDoubleMarkedShared

namespace Levine.RankFiveDoubleMarked
open SpaceCensus.CensusTable
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem p2742 : Holds shared 2742 2747 := @tile shared 2742 5 (by kernel_check_true)
private theorem p2747 : Holds shared 2747 2749 := @tile shared 2747 2 (by kernel_check_true)
private theorem p2749 : Holds shared 2749 2750 := @tile shared 2749 1 (by kernel_check_true)
private theorem p2750 : Holds shared 2750 2771 := @tile shared 2750 21 (by kernel_check_true)
private theorem p2771 : Holds shared 2771 2813 := @tile shared 2771 42 (by kernel_check_true)
private theorem p2813 : Holds shared 2813 2814 := @tile shared 2813 1 (by kernel_check_true)
private theorem p2814 : Holds shared 2814 2815 := @tile shared 2814 1 (by kernel_check_true)
private theorem p2815 : Holds shared 2815 2821 := @tile shared 2815 6 (by kernel_check_true)
private theorem p2821 : Holds shared 2821 2829 := @tile shared 2821 8 (by kernel_check_true)
private theorem p2829 : Holds shared 2829 2830 := @tile shared 2829 1 (by kernel_check_true)
private theorem p2830 : Holds shared 2830 2903 := @tile shared 2830 73 (by kernel_check_true)
private theorem p2903 : Holds shared 2903 2904 := @tile shared 2903 1 (by kernel_check_true)
private theorem p2904 : Holds shared 2904 2905 := @tile shared 2904 1 (by kernel_check_true)
private theorem p2905 : Holds shared 2905 2909 := @tile shared 2905 4 (by kernel_check_true)
private theorem p2909 : Holds shared 2909 2979 := @tile shared 2909 70 (by kernel_check_true)

theorem rows135 : Holds accept 2742 2979 := by
  rw [← shared_eq]
  exact (join (join (join p2742 (join p2747 p2749)) (join (join p2750 p2771) (join p2813 p2814))) (join (join (join p2815 p2821) (join p2829 p2830)) (join (join p2903 p2904) (join p2905 p2909))))

end Levine.RankFiveDoubleMarked
