import Levine.ChartWalshData.SignedPivot5_2279Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem inverse : layout.invertible = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2279


namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def pagePrices : ℕ → List ℕ
  | 0 => [0]
  | 1 => [0, 1]
  | 2 => [1]
  | 3 => [1]
  | 4 => [1, 2, 3]
  | 5 => [1]
  | 6 => [1]
  | 7 => [1]
  | 8 => [1]
  | 9 => [1]
  | 10 => [1]
  | 11 => [1]
  | 12 => [1]
  | 13 => [3, 1]
  | 14 => [1]
  | 15 => [1]
  | _ => []

def address : ℕ → ℕ → ℕ

  | _, _ => 0

def lastPlan := pool.extend plan 66
def checkPage :=
  Pages.checkOrGuard 5 4 grid4.rotate layout scheme lastPlan pagePrices guard address

end Levine.ChartWalshPrice.SignedPivot5_2279


namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page0 : Segment checkPage 0 1 :=
  @segment _ 0 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot5_2279


namespace Levine.ChartWalshPrice.SignedPivot5_2279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page1 : Segment checkPage 1 2 :=
  @segment _ 1 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot5_2279
