import Levine.RankThreeLowCharts.Unsigned
import Levine.RankThreeLowCharts.Replay0011
import Levine.RankThreeLowCharts.Replay0015
import Levine.RankThreeLowCharts.Replay0017
import Levine.RankThreeLowCharts.Replay0018
import Levine.RankThreeLowCharts.Replay0019
import Levine.RankThreeLowCharts.Replay0021
import Levine.RankThreeLowCharts.Replay0022
import Levine.RankThreeLowCharts.Replay0026
import Levine.RankThreeLowCharts.Replay0027
import Levine.RankThreeLowCharts.Replay0028
import Levine.RankThreeLowCharts.Replay0029
import Levine.RankThreeLowCharts.Replay0032

namespace Levine.RankThreeLowCharts

open MiddleRankIndex SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem checked11 : PhysicalChartRanks.Checked (Archive.basis 3 11) :=
  unsigned 11 (by decide) row11 (by kernel_check_true) tags11 replay11

theorem checked15 : PhysicalChartRanks.Checked (Archive.basis 3 15) :=
  unsigned 15 (by decide) row15 (by kernel_check_true) tags15 replay15

theorem checked17 : PhysicalChartRanks.Checked (Archive.basis 3 17) :=
  unsigned 17 (by decide) row17 (by kernel_check_true) tags17 replay17

theorem checked18 : PhysicalChartRanks.Checked (Archive.basis 3 18) :=
  unsigned 18 (by decide) row18 (by kernel_check_true) tags18 replay18

theorem checked19 : PhysicalChartRanks.Checked (Archive.basis 3 19) :=
  unsigned 19 (by decide) row19 (by kernel_check_true) tags19 replay19

theorem checked21 : PhysicalChartRanks.Checked (Archive.basis 3 21) :=
  unsigned 21 (by decide) row21 (by kernel_check_true) tags21 replay21

theorem checked22 : PhysicalChartRanks.Checked (Archive.basis 3 22) :=
  unsigned 22 (by decide) row22 (by kernel_check_true) tags22 replay22

theorem checked26 : PhysicalChartRanks.Checked (Archive.basis 3 26) :=
  unsigned 26 (by decide) row26 (by kernel_check_true) tags26 replay26

theorem checked27 : PhysicalChartRanks.Checked (Archive.basis 3 27) :=
  unsigned 27 (by decide) row27 (by kernel_check_true) tags27 replay27

theorem checked28 : PhysicalChartRanks.Checked (Archive.basis 3 28) :=
  unsigned 28 (by decide) row28 (by kernel_check_true) tags28 replay28

theorem checked29 : PhysicalChartRanks.Checked (Archive.basis 3 29) :=
  unsigned 29 (by decide) row29 (by kernel_check_true) tags29 replay29

theorem checked32 : PhysicalChartRanks.Checked (Archive.basis 3 32) :=
  unsigned 32 (by decide) row32 (by kernel_check_true) tags32 replay32

def verifiedUnsigned00 : Verified 3 := Verified.ofList [
  Verified.single checked11,
  Verified.single checked15,
  Verified.single checked17,
  Verified.single checked18,
  Verified.single checked19,
  Verified.single checked21,
  Verified.single checked22,
  Verified.single checked26,
  Verified.single checked27,
  Verified.single checked28,
  Verified.single checked29,
  Verified.single checked32]

end Levine.RankThreeLowCharts
