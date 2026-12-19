import Levine.RankThreeLowCharts.Insert
import Levine.RankThreeLowCharts.Replay0188
import Levine.RankThreeLowCharts.Replay0189
import Levine.RankThreeLowCharts.Replay0190
import Levine.RankThreeLowCharts.Replay0194
import Levine.RankThreeLowCharts.Replay0195
import Levine.RankThreeLowCharts.Replay0197
import Levine.RankThreeLowCharts.Replay0200
import Levine.RankThreeLowCharts.Replay0219
import Levine.RankThreeLowCharts.Replay0220
import Levine.RankThreeLowCharts.Replay0222
import Levine.RankThreeLowCharts.Replay0227
import Levine.RankThreeLowCharts.Replay0234

namespace Levine.RankThreeLowCharts

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

private theorem result188 : Row 188 :=
  of_insert 188 (by decide) row188 index188 (by kernel_check_true) tags188 replay188

private theorem result189 : Row 189 :=
  of_insert 189 (by decide) row189 index189 (by kernel_check_true) tags189 replay189

private theorem result190 : Row 190 :=
  of_insert 190 (by decide) row190 index190 (by kernel_check_true) tags190 replay190

private theorem result194 : Row 194 :=
  of_insert 194 (by decide) row194 index194 (by kernel_check_true) tags194 replay194

private theorem result195 : Row 195 :=
  of_insert 195 (by decide) row195 index195 (by kernel_check_true) tags195 replay195

private theorem result197 : Row 197 :=
  of_insert 197 (by decide) row197 index197 (by kernel_check_true) tags197 replay197

private theorem result200 : Row 200 :=
  of_insert 200 (by decide) row200 index200 (by kernel_check_true) tags200 replay200

private theorem result219 : Row 219 :=
  of_insert 219 (by decide) row219 index219 (by kernel_check_true) tags219 replay219

private theorem result220 : Row 220 :=
  of_replay 220 (by decide) row220 none (by kernel_check_true) tags220 replay220

private theorem result222 : Row 222 :=
  of_replay 222 (by decide) row222 none (by kernel_check_true) tags222 replay222

private theorem result227 : Row 227 :=
  of_insert 227 (by decide) row227 index227 (by kernel_check_true) tags227 replay227

private theorem result234 : Row 234 :=
  of_insert 234 (by decide) row234 index234 (by kernel_check_true) tags234 replay234

def keys12 : List ℕ := [188, 189, 190, 194, 195, 197, 200, 219, 220, 222, 227, 234]

theorem rows12 : Rows keys12 :=
  (cons result188 (cons result189 (cons result190 (cons result194 (cons result195 (cons result197 (cons result200 (cons result219 (cons result220 (cons result222 (cons result227 (cons result234 empty))))))))))))

end Levine.RankThreeLowCharts
