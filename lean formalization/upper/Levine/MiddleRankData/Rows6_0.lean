import Levine.MiddleRankTest
import Levine.Quotient.CensusBoolean

namespace Levine.MiddleRankCosts
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Separate kernel checks keep reduction memory bounded.
private def part0 : List (ℕ × Receipt) := [
  ⟨141, ⟨218, [0, 16, 32, 48, 64, 80, 96, 128, 144, 160, 192, 272, 288, 320, 428, 444, 460, 492, 508, 512, 528, 544, 560, 576, 640, 656, 672, 704, 720, 736, 786, 818, 834, 850, 882, 978], 24, 48, [⟨8, 24, WeightedStarData.ticket 0x2082082082082082082080201⟩]⟩⟩]

private theorem part0_ok : part0.all (fun w => test 6 w.1 w.2) = true := by
  kernel_check_true

private def part1 : List (ℕ × Receipt) := [
  ⟨191, ⟨218, [0, 16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 256, 313, 345, 361, 377, 419, 505, 512, 594, 640, 689, 721, 737, 753, 786, 818, 834, 850, 882, 904, 920, 936, 968], 24, 48, [⟨8, 24, WeightedStarData.ticket 0x10420830c2082082002082201⟩]⟩⟩]

private theorem part1_ok : part1.all (fun w => test 6 w.1 w.2) = true := by
  kernel_check_true

private def part2 : List (ℕ × Receipt) := [
  ⟨459, ⟨218, [0, 16, 32, 48, 64, 80, 96, 112, 128, 144, 160, 176, 192, 208, 256, 272, 370, 492, 508, 512, 528, 544, 560, 576, 592, 640, 656, 672, 721, 736, 768, 818, 850, 882, 940, 977, 1010], 24, 48, [⟨8, 24, WeightedStarData.ticket 0x20c3002082082082082041201⟩]⟩⟩]

private theorem part2_ok : part2.all (fun w => test 6 w.1 w.2) = true := by
  kernel_check_true

def rows6_0 : List (ℕ × Receipt) :=
  part0 ++ part1 ++ part2

theorem rows6_0_checked : rows6_0.all (fun w => test 6 w.1 w.2) = true := by
  simp only [rows6_0, List.all_append, part0_ok, part1_ok, part2_ok, Bool.and_true]

end Levine.MiddleRankCosts
