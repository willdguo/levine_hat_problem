import Levine.RankThreeLowCharts.Unsigned
import Levine.RankThreeLowCharts.Replay1151
import Levine.RankThreeLowCharts.Replay1181
import Levine.RankThreeLowCharts.Replay1182
import Levine.RankThreeLowCharts.Replay1184
import Levine.RankThreeLowCharts.Replay1185
import Levine.RankThreeLowCharts.Replay1186
import Levine.RankThreeLowCharts.Replay1191
import Levine.RankThreeLowCharts.Replay1192
import Levine.RankThreeLowCharts.Replay1196
import Levine.RankThreeLowCharts.Replay1199
import Levine.RankThreeLowCharts.Replay1229
import Levine.RankThreeLowCharts.Replay1230

namespace Levine.RankThreeLowCharts

open MiddleRankIndex SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem checked1151 : PhysicalChartRanks.Checked (Archive.basis 3 1151) :=
  unsigned 1151 (by decide) row1151 (by kernel_check_true) tags1151 replay1151

theorem checked1181 : PhysicalChartRanks.Checked (Archive.basis 3 1181) :=
  unsigned 1181 (by decide) row1181 (by kernel_check_true) tags1181 replay1181

theorem checked1182 : PhysicalChartRanks.Checked (Archive.basis 3 1182) :=
  unsigned 1182 (by decide) row1182 (by kernel_check_true) tags1182 replay1182

theorem checked1184 : PhysicalChartRanks.Checked (Archive.basis 3 1184) :=
  unsigned 1184 (by decide) row1184 (by kernel_check_true) tags1184 replay1184

theorem checked1185 : PhysicalChartRanks.Checked (Archive.basis 3 1185) :=
  unsigned 1185 (by decide) row1185 (by kernel_check_true) tags1185 replay1185

theorem checked1186 : PhysicalChartRanks.Checked (Archive.basis 3 1186) :=
  unsigned 1186 (by decide) row1186 (by kernel_check_true) tags1186 replay1186

theorem checked1191 : PhysicalChartRanks.Checked (Archive.basis 3 1191) :=
  unsigned 1191 (by decide) row1191 (by kernel_check_true) tags1191 replay1191

theorem checked1192 : PhysicalChartRanks.Checked (Archive.basis 3 1192) :=
  unsigned 1192 (by decide) row1192 (by kernel_check_true) tags1192 replay1192

theorem checked1196 : PhysicalChartRanks.Checked (Archive.basis 3 1196) :=
  unsigned 1196 (by decide) row1196 (by kernel_check_true) tags1196 replay1196

theorem checked1199 : PhysicalChartRanks.Checked (Archive.basis 3 1199) :=
  unsigned 1199 (by decide) row1199 (by kernel_check_true) tags1199 replay1199

theorem checked1229 : PhysicalChartRanks.Checked (Archive.basis 3 1229) :=
  unsigned 1229 (by decide) row1229 (by kernel_check_true) tags1229 replay1229

theorem checked1230 : PhysicalChartRanks.Checked (Archive.basis 3 1230) :=
  unsigned 1230 (by decide) row1230 (by kernel_check_true) tags1230 replay1230

def verifiedUnsigned18 : Verified 3 := Verified.ofList [
  Verified.single checked1151,
  Verified.single checked1181,
  Verified.single checked1182,
  Verified.single checked1184,
  Verified.single checked1185,
  Verified.single checked1186,
  Verified.single checked1191,
  Verified.single checked1192,
  Verified.single checked1196,
  Verified.single checked1199,
  Verified.single checked1229,
  Verified.single checked1230]

end Levine.RankThreeLowCharts
