import Levine.ChartWalshData.Parallel6_60Parts.Price0Head
import Levine.ChartWalshData.Parallel6_60Parts.Price0Bits0
import Levine.ChartWalshData.Parallel6_60Parts.Price0Bits4
import Levine.ChartWalshData.Parallel6_60Parts.Price0Bits8
import Levine.ChartWalshData.Parallel6_60Parts.Price0Bits12

namespace Levine.ChartWalshPrice.Adaptive.Parallel6_60Parts
open SpaceCensus PhysicalChartRanks SevenProduct PhysicalCutMasks.Exterior ChartWalsh
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem shape0 : shape 6 (fastColumn 6 60) price0 = true :=
  shape_of_parts price0 head0 (join (join bits0_0 bits0_4) (join bits0_8 bits0_12))
end Levine.ChartWalshPrice.Adaptive.Parallel6_60Parts
