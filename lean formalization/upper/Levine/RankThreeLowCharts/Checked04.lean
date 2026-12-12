import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0057
import Levine.RankThreeLowCharts.Replay0058
import Levine.RankThreeLowCharts.Replay0059
import Levine.RankThreeLowCharts.Replay0060
import Levine.RankThreeLowCharts.Replay0061
import Levine.RankThreeLowCharts.Replay0062
import Levine.RankThreeLowCharts.Replay0065
import Levine.RankThreeLowCharts.Replay0066
import Levine.RankThreeLowCharts.Replay0067
import Levine.RankThreeLowCharts.Replay0068
import Levine.RankThreeLowCharts.Replay0069
import Levine.RankThreeLowCharts.Replay0071

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result57 : Row 57 :=
  of_replay 57 (by decide) row57 (some index57) (by kernel_check_true) tags57 replay57

private theorem result58 : Row 58 :=
  of_replay 58 (by decide) row58 (some index58) (by kernel_check_true) tags58 replay58

private theorem result59 : Row 59 :=
  of_replay 59 (by decide) row59 (some index59) (by kernel_check_true) tags59 replay59

private theorem result60 : Row 60 :=
  of_replay 60 (by decide) row60 none (by kernel_check_true) tags60 replay60

private theorem result61 : Row 61 :=
  of_replay 61 (by decide) row61 (some index61) (by kernel_check_true) tags61 replay61

private theorem result62 : Row 62 :=
  of_replay 62 (by decide) row62 none (by kernel_check_true) tags62 replay62

private theorem result65 : Row 65 :=
  of_replay 65 (by decide) row65 none (by kernel_check_true) tags65 replay65

private theorem result66 : Row 66 :=
  of_replay 66 (by decide) row66 none (by kernel_check_true) tags66 replay66

private theorem result67 : Row 67 :=
  of_replay 67 (by decide) row67 (some index67) (by kernel_check_true) tags67 replay67

private theorem result68 : Row 68 :=
  of_replay 68 (by decide) row68 none (by kernel_check_true) tags68 replay68

private theorem result69 : Row 69 :=
  of_replay 69 (by decide) row69 none (by kernel_check_true) tags69 replay69

private theorem result71 : Row 71 :=
  of_replay 71 (by decide) row71 (some index71) (by kernel_check_true) tags71 replay71

def keys04 : List ℕ := [57, 58, 59, 60, 61, 62, 65, 66, 67, 68, 69, 71]

theorem rows04 : Rows keys04 :=
  (cons result57 (cons result58 (cons result59 (cons result60 (cons result61 (cons result62 (cons result65 (cons result66 (cons result67 (cons result68 (cons result69 (cons result71 empty))))))))))))

end Levine.RankThreeLowCharts
