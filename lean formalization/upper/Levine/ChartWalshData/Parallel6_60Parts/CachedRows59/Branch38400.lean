import Levine.ChartWalshData.Parallel6_60Parts.CachedRows59.Common

namespace Levine.ChartWalshPrice.Adaptive.Parallel6_60Parts
open SpaceCensus PhysicalChartRanks SevenProduct PhysicalCutMasks.Exterior ChartWalsh
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

/-- One exact original first-direction subtree; candidate search visited 313
nodes. The boolean theorem is independently checked by the kernel. -/
theorem branch59_38400 :
    visit row59 (cachedPays row59) 5 [38400] = true := by
  kernel_check_true

end Levine.ChartWalshPrice.Adaptive.Parallel6_60Parts
