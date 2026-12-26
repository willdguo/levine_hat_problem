import Levine.ChartWalshData.StreamCompact4_4406Parts.Scores
import Levine.ChartWalshData.StreamCompact4_4406Parts.Price
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part00
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part14
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part17
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part18
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part19
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part20
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part21
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part22
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part23
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part24
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part25
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part26
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part27
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part28
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part29
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part30
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part31
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part32
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part33
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part34
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part35
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part36
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part37
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part38
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part39
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part40
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part41
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part42
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part43
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part44
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part45
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part46
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part47
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part48
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part49
import Levine.ChartWalshData.StreamCompact4_4406Parts.Part50

namespace Levine.ChartWalshPrice.StreamCompact4_4406
open Adaptive SpaceCensus
open GraphCutSpan.Kernel ChartWalsh.Intervals

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem all_lifts (p : FourSubspaces.Index) : Pivot.Spaces.test 4 plan (LocalDoubleCut.Polar.Star4406.guard (evidence.fast scores 4406)) hints p = true :=
  ChartWalsh.Intervals.all (combine (combine (combine (combine (combine part0 part14) (combine part17 part18)) (combine (combine part19 part20) (combine part21 (combine part22 part23)))) (combine (combine (combine part24 part25) (combine part26 part27)) (combine (combine part28 part29) (combine part30 (combine part31 part32))))) (combine (combine (combine (combine part33 part34) (combine part35 part36)) (combine (combine part37 part38) (combine part39 (combine part40 part41)))) (combine (combine (combine part42 part43) (combine part44 part45)) (combine (combine part46 part47) (combine part48 (combine part49 part50)))))) p

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 4406) :=
  Pivot.Spaces.checked_of_tests (Archive.dims4 4406 (by decide) (by decide))
    patterns4 plan (LocalDoubleCut.Polar.Star4406.guard (evidence.fast scores 4406)) hints valid_prices
    (LocalDoubleCut.Polar.Star4406.safe (Pivot.Stream.fast_safe patterns4 evidence scores scores_ok)) all_lifts

end Levine.ChartWalshPrice.StreamCompact4_4406
