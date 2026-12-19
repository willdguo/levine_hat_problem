import Levine.RankThreeLowCharts.Unsigned
import Levine.RankThreeLowCharts.Replay0530
import Levine.RankThreeLowCharts.Replay0532
import Levine.RankThreeLowCharts.Replay0535
import Levine.RankThreeLowCharts.Replay0536
import Levine.RankThreeLowCharts.Replay0547
import Levine.RankThreeLowCharts.Replay0564
import Levine.RankThreeLowCharts.Replay0567
import Levine.RankThreeLowCharts.Replay0584
import Levine.RankThreeLowCharts.Replay0585
import Levine.RankThreeLowCharts.Replay0586
import Levine.RankThreeLowCharts.Replay0594
import Levine.RankThreeLowCharts.Replay0595

namespace Levine.RankThreeLowCharts

open MiddleRankIndex SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem checked530 : PhysicalChartRanks.Checked (Archive.basis 3 530) :=
  unsigned 530 (by decide) row530 (by kernel_check_true) tags530 replay530

theorem checked532 : PhysicalChartRanks.Checked (Archive.basis 3 532) :=
  unsigned 532 (by decide) row532 (by kernel_check_true) tags532 replay532

theorem checked535 : PhysicalChartRanks.Checked (Archive.basis 3 535) :=
  unsigned 535 (by decide) row535 (by kernel_check_true) tags535 replay535

theorem checked536 : PhysicalChartRanks.Checked (Archive.basis 3 536) :=
  unsigned 536 (by decide) row536 (by kernel_check_true) tags536 replay536

theorem checked547 : PhysicalChartRanks.Checked (Archive.basis 3 547) :=
  unsigned 547 (by decide) row547 (by kernel_check_true) tags547 replay547

theorem checked564 : PhysicalChartRanks.Checked (Archive.basis 3 564) :=
  unsigned 564 (by decide) row564 (by kernel_check_true) tags564 replay564

theorem checked567 : PhysicalChartRanks.Checked (Archive.basis 3 567) :=
  unsigned 567 (by decide) row567 (by kernel_check_true) tags567 replay567

theorem checked584 : PhysicalChartRanks.Checked (Archive.basis 3 584) :=
  unsigned 584 (by decide) row584 (by kernel_check_true) tags584 replay584

theorem checked585 : PhysicalChartRanks.Checked (Archive.basis 3 585) :=
  unsigned 585 (by decide) row585 (by kernel_check_true) tags585 replay585

theorem checked586 : PhysicalChartRanks.Checked (Archive.basis 3 586) :=
  unsigned 586 (by decide) row586 (by kernel_check_true) tags586 replay586

theorem checked594 : PhysicalChartRanks.Checked (Archive.basis 3 594) :=
  unsigned 594 (by decide) row594 (by kernel_check_true) tags594 replay594

theorem checked595 : PhysicalChartRanks.Checked (Archive.basis 3 595) :=
  unsigned 595 (by decide) row595 (by kernel_check_true) tags595 replay595

def verifiedUnsigned13 : Verified 3 := Verified.ofList [
  Verified.single checked530,
  Verified.single checked532,
  Verified.single checked535,
  Verified.single checked536,
  Verified.single checked547,
  Verified.single checked564,
  Verified.single checked567,
  Verified.single checked584,
  Verified.single checked585,
  Verified.single checked586,
  Verified.single checked594,
  Verified.single checked595]

end Levine.RankThreeLowCharts
