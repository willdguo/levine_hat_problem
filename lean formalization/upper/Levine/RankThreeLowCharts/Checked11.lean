import Levine.RankThreeLowCharts.Bridge
import Levine.RankThreeLowCharts.Replay0161
import Levine.RankThreeLowCharts.Replay0162
import Levine.RankThreeLowCharts.Replay0164
import Levine.RankThreeLowCharts.Replay0165
import Levine.RankThreeLowCharts.Replay0167
import Levine.RankThreeLowCharts.Replay0170
import Levine.RankThreeLowCharts.Replay0173
import Levine.RankThreeLowCharts.Replay0174
import Levine.RankThreeLowCharts.Replay0176
import Levine.RankThreeLowCharts.Replay0178
import Levine.RankThreeLowCharts.Replay0182
import Levine.RankThreeLowCharts.Replay0183

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result161 : Row 161 :=
  of_replay 161 (by decide) row161 (some index161) (by kernel_check_true) tags161 replay161

private theorem result162 : Row 162 :=
  of_replay 162 (by decide) row162 none (by kernel_check_true) tags162 replay162

private theorem result164 : Row 164 :=
  of_replay 164 (by decide) row164 none (by kernel_check_true) tags164 replay164

private theorem result165 : Row 165 :=
  of_replay 165 (by decide) row165 (some index165) (by kernel_check_true) tags165 replay165

private theorem result167 : Row 167 :=
  of_replay 167 (by decide) row167 none (by kernel_check_true) tags167 replay167

private theorem result170 : Row 170 :=
  of_replay 170 (by decide) row170 (some index170) (by kernel_check_true) tags170 replay170

private theorem result173 : Row 173 :=
  of_replay 173 (by decide) row173 (some index173) (by kernel_check_true) tags173 replay173

private theorem result174 : Row 174 :=
  of_replay 174 (by decide) row174 (some index174) (by kernel_check_true) tags174 replay174

private theorem result176 : Row 176 :=
  of_replay 176 (by decide) row176 none (by kernel_check_true) tags176 replay176

private theorem result178 : Row 178 :=
  of_replay 178 (by decide) row178 (some index178) (by kernel_check_true) tags178 replay178

private theorem result182 : Row 182 :=
  of_replay 182 (by decide) row182 (some index182) (by kernel_check_true) tags182 replay182

private theorem result183 : Row 183 :=
  of_replay 183 (by decide) row183 (some index183) (by kernel_check_true) tags183 replay183

def keys11 : List ℕ := [161, 162, 164, 165, 167, 170, 173, 174, 176, 178, 182, 183]

theorem rows11 : Rows keys11 :=
  (cons result161 (cons result162 (cons result164 (cons result165 (cons result167 (cons result170 (cons result173 (cons result174 (cons result176 (cons result178 (cons result182 (cons result183 empty))))))))))))

end Levine.RankThreeLowCharts
