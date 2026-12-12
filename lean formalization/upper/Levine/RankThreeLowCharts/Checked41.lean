import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0819
import Levine.RankThreeLowCharts.Replay0820
import Levine.RankThreeLowCharts.Replay0822
import Levine.RankThreeLowCharts.Replay0823
import Levine.RankThreeLowCharts.Replay0824
import Levine.RankThreeLowCharts.Replay0825
import Levine.RankThreeLowCharts.Replay0826
import Levine.RankThreeLowCharts.Replay0828
import Levine.RankThreeLowCharts.Replay0829
import Levine.RankThreeLowCharts.Replay0830
import Levine.RankThreeLowCharts.Replay0832
import Levine.RankThreeLowCharts.Replay0834

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result819 : Row 819 :=
  of_replay 819 (by decide) row819 none (by kernel_check_true) tags819 replay819

private theorem result820 : Row 820 :=
  of_replay 820 (by decide) row820 (some index820) (by kernel_check_true) tags820 replay820

private theorem result822 : Row 822 :=
  of_replay 822 (by decide) row822 none (by kernel_check_true) tags822 replay822

private theorem result823 : Row 823 :=
  of_replay 823 (by decide) row823 (some index823) (by kernel_check_true) tags823 replay823

private theorem result824 : Row 824 :=
  of_replay 824 (by decide) row824 none (by kernel_check_true) tags824 replay824

private theorem result825 : Row 825 :=
  of_replay 825 (by decide) row825 none (by kernel_check_true) tags825 replay825

private theorem result826 : Row 826 :=
  of_replay 826 (by decide) row826 (some index826) (by kernel_check_true) tags826 replay826

private theorem result828 : Row 828 :=
  of_replay 828 (by decide) row828 none (by kernel_check_true) tags828 replay828

private theorem result829 : Row 829 :=
  of_replay 829 (by decide) row829 none (by kernel_check_true) tags829 replay829

private theorem result830 : Row 830 :=
  of_replay 830 (by decide) row830 (some index830) (by kernel_check_true) tags830 replay830

private theorem result832 : Row 832 :=
  of_replay 832 (by decide) row832 none (by kernel_check_true) tags832 replay832

private theorem result834 : Row 834 :=
  of_replay 834 (by decide) row834 (some index834) (by kernel_check_true) tags834 replay834

def keys41 : List ℕ := [819, 820, 822, 823, 824, 825, 826, 828, 829, 830, 832, 834]

theorem rows41 : Rows keys41 :=
  (cons result819 (cons result820 (cons result822 (cons result823 (cons result824 (cons result825 (cons result826 (cons result828 (cons result829 (cons result830 (cons result832 (cons result834 empty))))))))))))

end Levine.RankThreeLowCharts
