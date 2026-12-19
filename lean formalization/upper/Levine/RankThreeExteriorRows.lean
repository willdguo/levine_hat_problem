import Levine.RankThreeExteriorRows.Block00
import Levine.RankThreeExteriorRows.Block01
import Levine.RankThreeExteriorRows.Block02
import Levine.RankThreeExteriorRows.Block03
import Levine.RankThreeExteriorRows.Block04
import Levine.RankThreeExteriorRows.Block05
import Levine.RankThreeExteriorRows.Block06
import Levine.RankThreeExteriorRows.Block07
import Levine.RankThreeExteriorRows.Block08
import Levine.RankThreeExteriorRows.Block09
import Levine.RankThreeExteriorRows.Block10
import Levine.RankThreeExteriorRows.Block11
import Levine.RankThreeExteriorRows.Block12
import Levine.RankThreeExteriorRows.Block13
import Levine.RankThreeExteriorRows.Block14
import Levine.RankThreeExteriorRows.Block15
import Levine.RankThreeExteriorRows.Block16
import Levine.RankThreeExteriorRows.Block17
import Levine.RankThreeExteriorRows.Block18
import Levine.RankThreeExteriorRows.Block19
import Levine.RankThreeExteriorRows.Block20
import Levine.RankThreeExteriorRows.Block21
import Levine.RankThreeExteriorRows.Block22
import Levine.RankThreeExteriorRows.Block23
import Levine.RankThreeExteriorRows.Block24
import Levine.RankThreeExteriorRows.Block25

namespace Levine.RankThreeExteriorCharts
open SpaceCensus PhysicalChartRanks

private def blocks : Array (Array Verified) := #[
  exteriorBlock0, exteriorBlock1, exteriorBlock2, exteriorBlock3, exteriorBlock4, exteriorBlock5, exteriorBlock6, exteriorBlock7, exteriorBlock8, exteriorBlock9, exteriorBlock10, exteriorBlock11, exteriorBlock12, exteriorBlock13, exteriorBlock14, exteriorBlock15, exteriorBlock16, exteriorBlock17, exteriorBlock18, exteriorBlock19, exteriorBlock20, exteriorBlock21, exteriorBlock22, exteriorBlock23, exteriorBlock24, exteriorBlock25]

/-- A positive entry selects a chart in the certificate tables. -/
private def offsets : Array ℕ := #[
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 3,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 6, 0, 0, 7, 8,
  9, 0, 10, 0, 0, 0, 0, 0, 0, 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 13, 14, 0, 0,
  0, 0, 15, 0, 0, 16, 0, 0, 0, 0, 0, 17, 18, 0, 0, 0, 0, 0, 0, 19, 0, 0, 20, 0, 0, 0, 0, 0, 0, 21, 22, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 24, 25, 0,
  26, 0, 0, 27, 28, 0, 0, 0, 0, 0, 0, 0, 0, 29, 30, 0, 0, 0, 0, 31, 0, 0, 0, 0, 0, 0, 32, 0, 0, 0, 33, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 34, 0, 0, 0, 0, 0, 0, 0, 0, 35, 0, 0, 36, 37, 0, 38, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 39, 0, 0, 0, 0, 0, 0, 0, 0, 0, 40, 0, 0, 0, 41, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 42, 0, 0, 0, 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 44, 0, 0, 0, 0, 45, 0,
  0, 46, 47, 0, 48, 0, 0, 0, 0, 49, 0, 0, 0, 0, 0, 0, 50, 0, 51, 0, 0, 52, 0, 0, 0, 0, 53, 0, 54, 55, 56, 57, 0, 0, 58, 59,
  0, 0, 60, 61, 62, 0, 0, 0, 63, 0, 0, 64, 0, 0, 65, 0, 66, 67, 0, 0, 0, 0, 0, 0, 0, 0, 68, 0, 69, 70, 0, 0, 0, 0, 0, 71,
  0, 0, 0, 0, 72, 0, 0, 73, 0, 0, 0, 0, 0, 0, 0, 74, 0, 0, 0, 0, 0, 75, 0, 76, 77, 0, 0, 78, 0, 79, 0, 0, 0, 80, 0, 0,
  0, 0, 0, 0, 0, 81, 0, 0, 0, 0, 82, 0, 0, 0, 83, 0, 0, 84, 0, 0, 0, 85, 0, 0, 0, 86, 87, 0, 0, 88, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 89, 0, 0, 0, 90, 0, 0, 91, 0, 0, 92, 0, 93, 0, 0, 0, 94, 0, 95, 96, 0, 0, 97, 98, 0, 0, 0, 0, 99, 0, 0,
  0, 0, 100, 0, 0, 101, 102, 0, 0, 0, 103, 0, 104, 0, 0, 0, 0, 0, 105, 106, 0, 107, 0, 0, 0, 0, 0, 0, 0, 0, 0, 108, 0, 0, 0, 0,
  109, 110, 0, 0, 0, 0, 0, 111, 0, 0, 0, 0, 0, 0, 0, 0, 112, 113, 0, 114, 0, 0, 0, 0, 0, 0, 115, 116, 117, 0, 118, 0, 0, 0, 119, 0,
  120, 121, 0, 122, 0, 0, 0, 0, 0, 123, 124, 0, 125, 0, 0, 126, 127, 0, 128, 0, 129, 0, 0, 0, 130, 0, 0, 131, 132, 0, 0, 0, 0, 133, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 134, 135, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 136, 0, 0, 137, 0, 138,
  139, 0, 0, 0, 0, 0, 0, 140, 141, 0, 0, 0, 0, 0, 142, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 143, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 144, 0, 0, 0, 0, 145, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 146, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 147, 148, 0, 0, 0, 149, 0, 0, 0, 0, 0, 0, 150, 0, 151, 152, 153, 0, 154, 0, 0, 0,
  0, 0, 0, 0, 155, 0, 156, 0, 157, 0, 0, 158, 159, 160, 161, 162, 0, 163, 164, 165, 166, 0, 0, 0, 167, 168, 0, 0, 0, 0, 169, 0, 0, 170, 0, 0,
  0, 0, 0, 0, 0, 0, 171, 172, 0, 173, 0, 174, 0, 0, 0, 175, 0, 0, 176, 0, 0, 0, 0, 0, 177, 178, 0, 179, 180, 0, 0, 0, 0, 0, 0, 181,
  0, 182, 0, 0, 0, 0, 0, 183, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 184, 0, 0, 185, 0, 0, 186, 0, 0, 187, 0, 188, 189, 0,
  190, 191, 192, 193, 0, 0, 0, 0, 0, 0, 0, 0, 194, 0, 195, 0, 0, 0, 196, 197, 0, 198, 0, 199, 0, 200, 0, 201, 202, 0, 0, 0, 0, 0, 0, 203,
  0, 0, 204, 0, 0, 205, 0, 206, 0, 0, 207, 208, 0, 209, 0, 0, 210, 211, 212, 0, 213, 0, 0, 0, 0, 214, 0, 215, 0, 0, 0, 0, 0, 0, 0, 0,
  216, 217, 0, 0, 218, 0, 0, 0, 0, 219, 220, 0, 221, 222, 0, 223, 0, 0, 0, 224, 0, 0, 225, 0, 226, 0, 0, 0, 0, 0, 0, 0, 0, 227, 228, 0,
  229, 230, 0, 0, 0, 0, 0, 231, 0, 232, 0, 0, 233, 234, 235, 0, 0, 0, 236, 0, 0, 0, 0, 237, 0, 238, 0, 0, 0, 0, 239, 240, 0, 0, 0, 0,
  0, 0, 241, 242, 243, 0, 244, 0, 245, 246, 247, 248, 0, 0, 249, 0, 0, 0, 250, 251, 0, 0, 0, 0, 0, 0, 0, 252, 253, 254, 0, 0, 0, 0, 0, 0,
  255, 0, 256, 257, 0, 258, 0, 259, 260, 261, 0, 0, 262, 263, 0, 0, 264, 265, 266, 267, 268, 269, 270, 0, 271, 0, 0, 272, 0, 273, 274, 0, 275, 276, 0, 277,
  0, 278, 0, 279, 0, 0, 0, 0, 280, 0, 281, 282, 283, 0, 0, 284, 0, 0, 0, 0, 0, 0, 285, 0, 286, 287, 288, 0, 0, 0, 0, 0, 0, 289, 290, 0,
  291, 292, 0, 0, 0, 0, 293, 294, 0, 295, 0, 296, 0, 297, 298, 0, 299, 0, 300, 301, 0, 302, 0, 0, 0, 303, 0, 0, 304, 0, 305, 0, 0, 0, 0, 306,
  0, 0, 0, 0, 307, 0, 0, 0, 0, 0]

private def rowAt (k : ℕ) : Option Verified := do
  let code ← offsets[k]?
  guard (0 < code)
  let block ← blocks[(code-1)/12]?
  block[(code-1)%12]?

def selected (k : ℕ) := (rowAt k).any (fun row => row.val.chart == k)

theorem checked (k : Fin (Archive.count 3)) (h : selected k.val = true) :
    Checked (Archive.basis 3 k.val) := by
  cases entry : rowAt k.val with
  | none => simp [selected, entry] at h
  | some row =>
    have eq : row.val.chart = k.val := by simpa [selected, entry] using h
    rw [← eq]
    intro n i j
    exact row.val.checked (by rw [eq]; exact k.isLt) row.property i j

end Levine.RankThreeExteriorCharts
