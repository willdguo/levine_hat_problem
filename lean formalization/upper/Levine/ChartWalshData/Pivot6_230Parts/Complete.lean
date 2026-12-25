import Levine.ChartWalshData.Pivot6_230Parts.Row0
import Levine.ChartWalshData.Pivot6_230Parts.Row4
import Levine.ChartWalshData.Pivot6_230Parts.Row8
import Levine.ChartWalshData.Pivot6_230Parts.Row12
import Levine.ChartWalshData.Pivot6_230Parts.Row16
import Levine.ChartWalshData.Pivot6_230Parts.Row20
import Levine.ChartWalshData.Pivot6_230Parts.Row24
import Levine.ChartWalshData.Pivot6_230Parts.Row28
import Levine.ChartWalshData.Pivot6_230Parts.Row32
import Levine.ChartWalshData.Pivot6_230Parts.Row36
import Levine.ChartWalshData.Pivot6_230Parts.Row40
import Levine.ChartWalshData.Pivot6_230Parts.Row44
import Levine.ChartWalshData.Pivot6_230Parts.Row48
import Levine.ChartWalshData.Pivot6_230Parts.Row51
import Levine.ChartWalshData.Pivot6_230Parts.Row52
import Levine.ChartWalshData.Pivot6_230Parts.Row53
import Levine.ChartWalshData.Pivot6_230Parts.Row54
import Levine.ChartWalshData.Pivot6_230Parts.Row55
import Levine.ChartWalshData.Pivot6_230Parts.Row56
import Levine.ChartWalshData.Pivot6_230Parts.Row57
import Levine.ChartWalshData.Pivot6_230Parts.Row58
import Levine.ChartWalshData.Pivot6_230Parts.Row59
import Levine.ChartWalshData.Pivot6_230Parts.Row60
import Levine.ChartWalshData.Pivot6_230Parts.Row61
import Levine.ChartWalshData.Pivot6_230Parts.Row62
import Levine.ChartWalshData.Pivot6_230Parts.Row63
import Levine.ChartWalshData.Pivot6_230Parts.Row64
import Levine.ChartWalshData.Pivot6_230Parts.Row65
import Levine.ChartWalshData.Pivot6_230Parts.Row66

namespace Levine.ChartWalshPrice.Pivot6_230.Parts
open Adaptive SpaceCensus PhysicalCutMasks.Exterior SevenProduct
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem covered (p : FourSubspaces.Index) : Pivot.Parallel.Bundle.test rotation6 plan .none hints bank p = true :=
  ChartWalsh.Intervals.all (combine (combine (combine (combine part0 (combine part4 part8)) (combine (combine part12 part16) (combine part20 part24))) (combine (combine part28 (combine part32 part36)) (combine (combine part40 part44) (combine part48 part51)))) (combine (combine (combine part52 (combine part53 part54)) (combine (combine part55 part56) (combine part57 part58))) (combine (combine (combine part59 part60) (combine part61 part62)) (combine (combine part63 part64) (combine part65 part66))))) p
end Levine.ChartWalshPrice.Pivot6_230.Parts
