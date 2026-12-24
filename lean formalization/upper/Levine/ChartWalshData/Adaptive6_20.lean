import Levine.ChartWalshData.Adaptive6_20Parts.Valid
import Levine.ChartWalshData.Adaptive6_20Parts.CachedComplete

namespace Levine.ChartWalshPrice.Adaptive
open Adaptive6_20Parts

theorem checked6_20 : PhysicalChartRanks.Checked (SpaceCensus.Archive.basis 6 20) :=
  checked (SpaceCensus.Archive.dims6 20 (by decide) (by decide)) plan valid_plan cached_covers

end Levine.ChartWalshPrice.Adaptive
