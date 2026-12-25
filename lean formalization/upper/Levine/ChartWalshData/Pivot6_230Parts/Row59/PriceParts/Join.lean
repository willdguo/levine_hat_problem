import Levine.ChartWalshData.Pivot6_230Parts.Row59.Common
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Piece0
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Piece1
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Piece2
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Piece3
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Piece4
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Piece5
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Piece6
import Levine.ChartWalshData.Pivot6_230Parts.Row59.PriceParts.Piece7

namespace Levine.ChartWalshPrice.Pivot6_230.Parts
open Adaptive SpaceCensus PhysicalCutMasks.Exterior SevenProduct
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open ChartWalsh.Lanes
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem row59HolesPieces : row59Holes = (((row59HolesPiece0 ||| row59HolesPiece1) ||| (row59HolesPiece2 ||| row59HolesPiece3)) ||| ((row59HolesPiece4 ||| row59HolesPiece5) ||| (row59HolesPiece6 ||| row59HolesPiece7))) := rfl
theorem row59MaskPieces : row59Mask = (((row59MaskPiece0 ||| row59MaskPiece1) ||| (row59MaskPiece2 ||| row59MaskPiece3)) ||| ((row59MaskPiece4 ||| row59MaskPiece5) ||| (row59MaskPiece6 ||| row59MaskPiece7))) := by decide +kernel

theorem row59_join0 (a h h' m m' : ℕ)
    (q : (a ||| h) &&& m = m) (q' : (a ||| h') &&& m' = m') :
    (a ||| (h ||| h')) &&& (m ||| m') = (m ||| m') := by
  apply Nat.eq_of_testBit_eq
  intro i
  have e := congrArg (fun x : ℕ => x.testBit i) q
  have e' := congrArg (fun x : ℕ => x.testBit i) q'
  simp only [Nat.testBit_and, Nat.testBit_or] at e e' ⊢
  cases ha : a.testBit i <;> cases hh : h.testBit i <;>
    cases hh' : h'.testBit i <;> cases hm : m.testBit i <;>
    cases hm' : m'.testBit i <;> simp_all

theorem row59_join1 (a h h' : ℕ)
    (q : a &&& h = h) (q' : a &&& h' = h') :
    a &&& (h ||| h') = (h ||| h') := by
  apply Nat.eq_of_testBit_eq
  intro i
  have e := congrArg (fun x : ℕ => x.testBit i) q
  have e' := congrArg (fun x : ℕ => x.testBit i) q'
  simp only [Nat.testBit_and, Nat.testBit_or] at e e' ⊢
  cases ha : a.testBit i <;> cases hh : h.testBit i <;>
    cases hh' : h'.testBit i <;> simp_all

end Levine.ChartWalshPrice.Pivot6_230.Parts
