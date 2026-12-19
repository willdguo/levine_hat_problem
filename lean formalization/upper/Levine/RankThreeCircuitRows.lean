import Levine.RankThreeCircuitRows.Block00
import Levine.RankThreeCircuitRows.Block01
import Levine.RankThreeCircuitRows.Block02
import Levine.RankThreeCircuitRows.Block03
import Levine.RankThreeCircuitRows.Block04
import Levine.RankThreeCircuitRows.Block05
import Levine.RankThreeCircuitRows.Block06
import Levine.RankThreeCircuitRows.Block07
import Levine.RankThreeCircuitRows.Block08
import Levine.RankThreeCircuitRows.Block09
import Levine.RankThreeCircuitRows.Block10
import Levine.RankThreeCircuitRows.Block11
import Levine.RankThreeCircuitRows.Block12
import Levine.RankThreeCircuitRows.Block13
import Levine.RankThreeCircuitRows.Block14
import Levine.RankThreeCircuitRows.Block15
import Levine.RankThreeCircuitRows.Block16
import Levine.RankThreeCircuitRows.Block17
import Levine.RankThreeCircuitRows.Block18
import Levine.RankThreeCircuitRows.Block19
import Levine.RankThreeCircuitRows.Block20
import Levine.RankThreeCircuitRows.Block21
import Levine.RankThreeCircuitRows.Block22
import Levine.RankThreeCircuitRows.Block23
import Levine.RankThreeCircuitRows.Block24
import Levine.RankThreeCircuitRows.Block25

namespace Levine.RankThreeCircuitCharts
open SpaceCensus PhysicalChartRanks

private def blocks : Array (Array Verified) := #[
  circuitBlock0, circuitBlock1, circuitBlock2, circuitBlock3, circuitBlock4, circuitBlock5, circuitBlock6, circuitBlock7, circuitBlock8, circuitBlock9, circuitBlock10, circuitBlock11, circuitBlock12, circuitBlock13, circuitBlock14, circuitBlock15, circuitBlock16, circuitBlock17, circuitBlock18, circuitBlock19, circuitBlock20, circuitBlock21, circuitBlock22, circuitBlock23, circuitBlock24, circuitBlock25]

private def offsets : Array ℕ := #[
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  2, 3, 4, 0, 0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 0, 7, 8, 0, 9, 0, 0, 0, 10, 0, 0, 0, 0,
  0, 0, 0, 0, 11, 12, 13, 14, 0, 0, 0, 15, 16, 0, 0, 0, 17, 0, 0, 0, 0, 18, 19, 0, 20, 0, 0, 21, 22, 23, 0, 0, 24, 25, 0, 0,
  0, 26, 0, 0, 0, 27, 0, 0, 28, 0, 0, 0, 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 30, 31, 0, 0, 0, 0, 0, 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 33, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 34, 0, 0, 0, 0, 0, 0, 0, 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 36, 0, 0, 0, 0, 0, 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  38, 0, 0, 39, 0, 0, 0, 40, 0, 0, 0, 0, 41, 0, 42, 0, 0, 0, 0, 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 44, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 45, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 46, 0, 0,
  0, 0, 0, 0, 0, 47, 0, 0, 0, 0, 0, 0, 0, 48, 0, 49, 0, 0, 0, 0, 0, 0, 50, 0, 0, 0, 0, 51, 0, 0, 0, 0, 0, 0, 0, 0,
  52, 0, 0, 0, 53, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 54, 0, 0, 0, 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 56, 57, 58, 59, 0, 60, 0, 0, 0, 0, 0, 0, 0, 0, 61, 0, 0, 0, 0, 62, 0, 0, 0, 63, 64, 0, 0, 65, 0, 0, 0, 0, 0,
  66, 0, 0, 0, 0, 0, 67, 68, 0, 0, 69, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 70, 71, 0, 0, 0, 0, 0, 0, 72, 73, 0, 0,
  0, 0, 0, 0, 0, 0, 74, 0, 0, 0, 0, 0, 0, 75, 0, 0, 0, 0, 76, 0, 0, 0, 0, 77, 78, 0, 0, 0, 0, 0, 0, 79, 0, 0, 80, 0,
  81, 82, 0, 83, 0, 84, 85, 0, 0, 0, 0, 0, 86, 0, 0, 0, 0, 87, 0, 88, 0, 0, 0, 0, 0, 0, 0, 0, 89, 0, 0, 90, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 91, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 92,
  0, 0, 0, 93, 0, 0, 0, 94, 0, 0, 95, 0, 0, 96, 0, 0, 0, 0, 97, 0, 0, 0, 0, 0, 0, 98, 0, 0, 0, 0, 99, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 100, 0, 0, 0, 0, 0, 101, 0, 0, 0, 0, 0, 102, 0, 0, 0, 0, 0, 0, 0, 0, 103, 0, 0, 0, 104, 0, 0,
  0, 0, 0, 105, 0, 106, 0, 0, 107, 0, 108, 0, 0, 109, 110, 0, 0, 0, 0, 0, 0, 111, 0, 0, 0, 0, 0, 0, 0, 112, 0, 113, 114, 115, 0, 0,
  0, 0, 116, 0, 117, 118, 0, 0, 0, 0, 0, 119, 0, 120, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 121, 122, 0, 0, 0, 0, 0, 123, 0, 124, 0,
  0, 0, 0, 125, 0, 126, 0, 0, 0, 0, 0, 0, 0, 0, 0, 127, 0, 128, 0, 0, 0, 0, 0, 0, 0, 129, 0, 0, 130, 131, 0, 0, 0, 0, 0, 0,
  0, 0, 132, 0, 0, 0, 133, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 134, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 135, 0, 0, 136, 0, 0, 0, 0, 0, 0, 0, 0, 137, 0, 0, 0, 0, 0, 0, 138, 0, 0, 139,
  0, 140, 0, 0, 0, 0, 0, 0, 0, 0, 141, 142, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 143, 144, 0, 0, 145, 146, 0, 0, 0,
  0, 147, 0, 0, 148, 0, 0, 0, 0, 0, 149, 0, 150, 0, 0, 0, 0, 0, 0, 0, 151, 0, 0, 0, 0, 0, 152, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  153, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 154, 155, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 156, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 157, 0, 0, 158, 159, 0, 160, 0, 161, 0,
  162, 0, 0, 163, 164, 0, 0, 0, 0, 0, 0, 0, 0, 0, 165, 166, 0, 0, 0, 167, 0, 0, 168, 0, 169, 0, 170, 0, 0, 0, 171, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 172, 0, 0, 0, 0, 0, 173, 0, 0, 0, 0, 174, 0, 175, 0, 0, 176, 0, 177, 0, 0, 178, 0, 179, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 180, 0, 0, 0, 181, 182, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 183, 0, 0, 184, 0, 0, 0, 0,
  0, 0, 185, 0, 186, 187, 188, 0, 0, 189, 0, 0, 0, 190, 0, 0, 191, 0, 0, 0, 192, 0, 0, 0, 0, 0, 0, 0, 0, 193, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 194, 0, 195, 0, 0, 0, 0, 0, 0, 0, 0, 0, 196, 0, 197, 198, 0, 0, 199, 0, 0, 200, 0, 0, 0, 201, 0, 0,
  202, 0, 0, 203, 0, 0, 0, 0, 0, 0]

private def rowAt (k : ℕ) : Option Verified := do
  let code ← offsets[k]?
  guard (0 < code)
  let block ← blocks[(code-1)/8]?
  block[(code-1)%8]?

def selected (k : ℕ) := (rowAt k).any (fun row => row.val.cube.val.chart == k)

theorem checked (k : Fin (Archive.count 3)) (h : selected k.val = true) :
    Checked (Archive.basis 3 k.val) := by
  cases entry : rowAt k.val with
  | none => simp [selected, entry] at h
  | some row =>
    have eq : row.val.cube.val.chart = k.val := by simpa [selected, entry] using h
    rw [← eq]
    intro n i j
    exact row.val.checked (by rw [eq]; exact k.isLt) row.property i j

end Levine.RankThreeCircuitCharts
