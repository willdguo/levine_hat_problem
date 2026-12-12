import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0842
import Levine.RankThreeLowCharts.Replay0850
import Levine.RankThreeLowCharts.Replay0854
import Levine.RankThreeLowCharts.Replay0857
import Levine.RankThreeLowCharts.Replay0881
import Levine.RankThreeLowCharts.Replay0887
import Levine.RankThreeLowCharts.Replay0888
import Levine.RankThreeLowCharts.Replay0889
import Levine.RankThreeLowCharts.Replay0891
import Levine.RankThreeLowCharts.Replay0892
import Levine.RankThreeLowCharts.Replay0894
import Levine.RankThreeLowCharts.Replay0896

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result842 : Row 842 :=
  of_replay 842 (by decide) row842 (some index842) (by kernel_check_true) tags842 replay842

private theorem result850 : Row 850 :=
  of_replay 850 (by decide) row850 (some index850) (by kernel_check_true) tags850 replay850

private theorem result854 : Row 854 :=
  of_replay 854 (by decide) row854 none (by kernel_check_true) tags854 replay854

private theorem result857 : Row 857 :=
  of_replay 857 (by decide) row857 (some index857) (by kernel_check_true) tags857 replay857

private theorem result881 : Row 881 :=
  of_replay 881 (by decide) row881 none (by kernel_check_true) tags881 replay881

private theorem result887 : Row 887 :=
  of_replay 887 (by decide) row887 (some index887) (by kernel_check_true) tags887 replay887

private theorem result888 : Row 888 :=
  of_replay 888 (by decide) row888 (some index888) (by kernel_check_true) tags888 replay888

private theorem result889 : Row 889 :=
  of_replay 889 (by decide) row889 (some index889) (by kernel_check_true) tags889 replay889

private theorem result891 : Row 891 :=
  of_replay 891 (by decide) row891 (some index891) (by kernel_check_true) tags891 replay891

private theorem result892 : Row 892 :=
  of_replay 892 (by decide) row892 (some index892) (by kernel_check_true) tags892 replay892

private theorem result894 : Row 894 :=
  of_replay 894 (by decide) row894 (some index894) (by kernel_check_true) tags894 replay894

private theorem result896 : Row 896 :=
  of_replay 896 (by decide) row896 (some index896) (by kernel_check_true) tags896 replay896

def keys42 : List ℕ := [842, 850, 854, 857, 881, 887, 888, 889, 891, 892, 894, 896]

theorem rows42 : Rows keys42 :=
  (cons result842 (cons result850 (cons result854 (cons result857 (cons result881 (cons result887 (cons result888 (cons result889 (cons result891 (cons result892 (cons result894 (cons result896 empty))))))))))))

end Levine.RankThreeLowCharts
