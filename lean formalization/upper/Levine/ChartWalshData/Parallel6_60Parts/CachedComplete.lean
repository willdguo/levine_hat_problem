import Levine.ChartWalshData.Parallel6_60Parts.CachedRows0
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows4
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows8
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows12
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows16
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows20
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows24
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows28
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows32
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows36
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows40
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows44
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows48
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows52
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows53
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows54
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows55
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows56
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows57
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows59
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows60
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows61
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows65
import Levine.ChartWalshData.Parallel6_60Parts.CachedRows66

namespace Levine.ChartWalshPrice.Adaptive.Parallel6_60Parts
open SpaceCensus PhysicalChartRanks SevenProduct PhysicalCutMasks.Exterior ChartWalsh
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem cached_covers : complete 6 plan = true := complete_of_cached_parts (join (join (join (join cachedRows0 (join cachedRows4 cachedRows8)) (join cachedRows12 (join cachedRows16 cachedRows20))) (join (join cachedRows24 (join cachedRows28 cachedRows32)) (join cachedRows36 (join cachedRows40 cachedRows44)))) (join (join (join cachedRows48 (join cachedRows52 cachedRows53)) (join cachedRows54 (join cachedRows55 cachedRows56))) (join (join cachedRows57 (join cachedRows59 cachedRows60)) (join cachedRows61 (join cachedRows65 cachedRows66)))))
end Levine.ChartWalshPrice.Adaptive.Parallel6_60Parts
