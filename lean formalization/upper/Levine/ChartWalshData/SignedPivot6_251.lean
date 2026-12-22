import Levine.ChartWalshPieces.R6K251Image1
import Levine.ChartWalshPieces.R6K251Image2
import Levine.ChartWalshPieces.R6K251FixedLines
import Levine.ChartWalshPieces.R6K251Image16
import Levine.ChartWalshPieces.R6K251Planes
import Levine.ChartWalshPieces.R6K251Image51
import Levine.ChartWalshPieces.R6K251Hyperplanes
import Levine.ChartWalshPieces.R6K251Image66
import Levine.ChartWalshImageCases
import Levine.FixedSpaces.Chart6_251Relabel

namespace Levine.ChartWalshPrice.SignedPivot6_251

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 262144
set_option Elab.async false

open Orbits6_251

private def guard := GraphCutSpan.Fixed.gate FixedSpaces.Row6_251_.target

private theorem guard_ok : Pivot.Spaces.Safe 6 251 guard :=
  FixedSpaces.Row6_251_.safe

private def bank : Star.Bank := fun _ => ⟨0, none⟩
private def hints : Guide := #[0x100000048010000470200004604000045080000441000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004320]

private def descent0 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 3, 0], [(6, 5), (5, 6), (6, 5), (4, 9), (4, 7), (4, 6), (4, 5), (4, 0), (1, 0)]⟩
private theorem descent0_ok : descent0.valid 251 = true := by kernel_check_true

private def descent1 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[2, 1, 3, 1, 0, 2, 3, 0], [(9, 8), (8, 9), (9, 8), (7, 9), (7, 8), (7, 3), (6, 5), (5, 6), (6, 5), (4, 9), (4, 7), (4, 6), (4, 5), (4, 3), (4, 0), (1, 3), (1, 0), (0, 3)]⟩
private theorem descent1_ok : descent1.valid 251 = true := by kernel_check_true

private def descent2 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(6, 5), (5, 6), (6, 5), (1, 3), (1, 2)]⟩
private theorem descent2_ok : descent2.valid 251 = true := by kernel_check_true

private def descent3 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[1, 3, 1, 0, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3, 1], [(9, 8), (9, 7), (9, 3), (8, 9), (8, 7), (8, 3), (7, 9), (7, 8), (7, 3), (6, 9), (6, 7), (6, 5), (6, 4), (6, 3), (6, 0), (5, 9), (5, 7), (5, 6), (5, 3), (5, 0), (4, 5), (5, 4), (2, 3), (2, 0), (1, 3), (1, 2), (0, 3)]⟩
private theorem descent3_ok : descent3.valid 251 = true := by kernel_check_true

private theorem finished : Star.Tail (fun p =>
    (Star.test rotation6 plan pool guard hints bank p = true ∨
      Star.Resolved 6 251 (pool.extend plan p) guard p) ∨ Star.Redirect 6 251 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=1) (by decide) (Or.inr Orbits6_251.Image1.passed)
      (Star.Tail.step (a:=2) (by decide) (Or.inr Orbits6_251.Image2.passed)
      (Star.Tail.step (a:=3) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=4) (by decide) (Or.inr Orbits6_251.Image4.passed)
      (Star.Tail.step (a:=5) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=6) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=7) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=8) (by decide) (Or.inr Orbits6_251.Image8.passed)
      (Star.Tail.step (a:=9) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=10) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=11) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=12) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=14) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=15) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=16) (by decide) (Or.inr Orbits6_251.Image16.passed)
      (Star.Tail.step (a:=17) (by decide) (Or.inr Orbits6_251.Image17.passed)
      (Star.Tail.step (a:=18) (by decide) (Or.inr Orbits6_251.Image18.passed)
      (Star.Tail.step (a:=19) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=20) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=21) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=22) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=23) (by decide) (Or.inr Orbits6_251.Image23.passed)
      (Star.Tail.step (a:=24) (by decide) (Or.inr Orbits6_251.Image24.passed)
      (Star.Tail.step (a:=25) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=26) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=27) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=28) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=29) (by decide) (Or.inr Orbits6_251.Image29.passed)
      (Star.Tail.step (a:=30) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=31) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=32) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=33) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=34) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=35) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=36) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=37) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=38) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=39) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=40) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=41) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=42) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=43) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=44) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=45) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=46) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=47) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=48) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=49) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=50) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=51) (by decide) (Or.inr Orbits6_251.Image51.passed)
      (Star.Tail.step (a:=52) (by decide) (Or.inr Orbits6_251.Image52.passed)
      (Star.Tail.step (a:=53) (by decide) (Or.inr Orbits6_251.Image53.passed)
      (Star.Tail.step (a:=54) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=55) (by decide) (Or.inr Orbits6_251.Image55.passed)
      (Star.Tail.step (a:=56) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=57) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=58) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=59) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=60) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=61) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=62) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=63) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=64) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=65) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=66) (by decide) (Or.inr Orbits6_251.Image66.passed)
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem checked : PhysicalChartRanks.Checked (Archive.basis 6 251) :=
  Star.checked_of_descent (Archive.dims6 251 (by decide) (by decide))
    patterns6 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=rotation6) rotation6_ok bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot6_251
