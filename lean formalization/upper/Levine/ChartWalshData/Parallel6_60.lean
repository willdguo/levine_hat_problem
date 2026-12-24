import Levine.ChartWalshData.Parallel6_60Parts.Valid
import Levine.ChartWalshData.Parallel6_60Parts.CachedComplete

namespace Levine.ChartWalshPrice.Parallel6_60
open SpaceCensus
open Adaptive.Parallel6_60Parts

theorem checked : PhysicalChartRanks.Checked (Archive.basis 6 60) :=
  Adaptive.checked (Archive.dims6 60 (by decide) (by decide)) plan valid_plan cached_covers

end Levine.ChartWalshPrice.Parallel6_60
