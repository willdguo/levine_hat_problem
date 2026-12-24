import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows0
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows2
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows4
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows6
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows8
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows10
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows12
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows14
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows16
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows18
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows20
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows22
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows24
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows26
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows28
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows30
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows32
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows34
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows36
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows38
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows40
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows42
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows44
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows46
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows48
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows50
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows52
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows54
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows56
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows58
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows60
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows62
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows64
import Levine.ChartWalshData.Adaptive6_20Parts.CachedRows66

namespace Levine.ChartWalshPrice.Adaptive.Adaptive6_20Parts
open SpaceCensus PhysicalChartRanks SevenProduct PhysicalCutMasks.Exterior ChartWalsh
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem cached_covers : complete 6 plan = true := complete_of_cached_parts (join (join (join (join (join cachedRows0 cachedRows2) (join cachedRows4 cachedRows6)) (join (join cachedRows8 cachedRows10) (join cachedRows12 cachedRows14))) (join (join (join cachedRows16 cachedRows18) (join cachedRows20 cachedRows22)) (join (join cachedRows24 cachedRows26) (join cachedRows28 (join cachedRows30 cachedRows32))))) (join (join (join (join cachedRows34 cachedRows36) (join cachedRows38 cachedRows40)) (join (join cachedRows42 cachedRows44) (join cachedRows46 cachedRows48))) (join (join (join cachedRows50 cachedRows52) (join cachedRows54 cachedRows56)) (join (join cachedRows58 cachedRows60) (join cachedRows62 (join cachedRows64 cachedRows66))))))
end Levine.ChartWalshPrice.Adaptive.Adaptive6_20Parts
