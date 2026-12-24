import Levine.ChartWalshData.Parallel6_60Parts.CachedHelpers

namespace Levine.ChartWalshPrice.Adaptive.Parallel6_60Parts
open SpaceCensus PhysicalChartRanks SevenProduct PhysicalCutMasks.Exterior ChartWalsh
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def row59 : FourSubspaces.Index := ⟨59, by decide⟩

def row59Candidates : List ℕ := [0, 33320, 33864, 1632, 36960, 4680, 5160, 38400]

theorem row59ChoicesCovered :
    (choices row59).all (fun a => row59Candidates.any (fun b => b == a)) = true := by
  kernel_check_true

end Levine.ChartWalshPrice.Adaptive.Parallel6_60Parts
