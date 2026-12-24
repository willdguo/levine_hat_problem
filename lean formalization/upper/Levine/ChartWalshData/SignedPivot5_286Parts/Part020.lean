import Levine.ChartWalshData.SignedPivot5_286Parts.Part019

namespace Levine.ChartWalshPrice.SignedPivot5_286

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem inverse : layout.invertible = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_286


namespace Levine.ChartWalshPrice.SignedPivot5_286

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def pagePrices : ℕ → List ℕ
  | 0 => [0]
  | 1 => [1, 20]
  | 2 => [1, 20, 2, 3, 4]
  | 3 => [2, 4, 1, 20, 5]
  | 4 => [5, 1, 4, 2, 6]
  | 5 => [2, 1, 20, 6, 4]
  | 6 => [1]
  | 7 => [6, 4, 2]
  | 8 => [6, 2, 1, 20]
  | 9 => [1, 6, 4, 2]
  | 10 => [1, 0, 20]
  | 11 => [1, 6]
  | 12 => [5, 1, 6, 4]
  | 13 => [1, 4, 7]
  | 14 => [6, 7, 4]
  | 15 => [6, 7, 4]
  | _ => []

def address : ℕ → ℕ → ℕ

  | _, _ => 0

def lastPlan := pool.extend plan 66
def checkPage :=
  Pages.checkOrGuard 5 4 grid4.rotate layout scheme lastPlan pagePrices guard address

end Levine.ChartWalshPrice.SignedPivot5_286


namespace Levine.ChartWalshPrice.SignedPivot5_286

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page0 : Segment checkPage 0 1 :=
  @segment _ 0 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot5_286


namespace Levine.ChartWalshPrice.SignedPivot5_286

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page1 : Segment checkPage 1 2 :=
  @segment _ 1 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot5_286
