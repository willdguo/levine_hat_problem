import Levine.MiddleRankTest
import Levine.Quotient.CensusBoolean

namespace Levine.MiddleRankCosts
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Separate kernel checks keep reduction memory bounded.
private def part0 : List (ℕ × Receipt) := [
  ⟨646, ⟨54, [0, 16, 32, 48, 64, 80, 128, 218, 250], 0, 16, [⟨7, 16, WeightedStarData.ticket 0xc3083042082082082040201⟩]⟩⟩,
  ⟨649, ⟨54, [0, 16, 32, 48, 64, 80, 150, 160, 234], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x41083082042082082082201⟩]⟩⟩]

private theorem part0_ok : part0.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part1 : List (ℕ × Receipt) := [
  ⟨650, ⟨54, [0, 16, 32, 48, 64, 80, 128, 164, 225], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x30c21431041031030c2002382⟩]⟩⟩,
  ⟨683, ⟨54, [0, 16, 32, 48, 64, 80, 150, 168, 232], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x10410420820810830820c2201⟩]⟩⟩]

private theorem part1_ok : part1.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part2 : List (ℕ × Receipt) := [
  ⟨693, ⟨54, [0, 16, 32, 48, 64, 80, 225, 241], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x10c10440420c2082002042201⟩]⟩⟩,
  ⟨705, ⟨54, [0, 16, 32, 48, 64, 80, 164, 213, 228], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x30410c10c2082082082001201⟩]⟩⟩]

private theorem part2_ok : part2.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part3 : List (ℕ × Receipt) := [
  ⟨949, ⟨54, [0, 16, 32, 48, 64, 80, 108, 124, 145, 214], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x10410830810420c2082082201⟩]⟩⟩,
  ⟨952, ⟨54, [0, 16, 32, 48, 64, 80, 108, 124, 128, 164], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1081082042041041042080181⟩]⟩⟩]

private theorem part3_ok : part3.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part4 : List (ℕ × Receipt) := [
  ⟨993, ⟨54, [0, 16, 32, 48, 128, 161, 177, 214, 242], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20830031000020820c2042201⟩]⟩⟩,
  ⟨1012, ⟨54, [0, 16, 32, 48, 64, 80, 113, 128, 236], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2082002082082082082002201⟩]⟩⟩]

private theorem part4_ok : part4.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part5 : List (ℕ × Receipt) := [
  ⟨1013, ⟨54, [0, 16, 32, 48, 64, 80, 113, 160, 236], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1042002082082082082083201⟩]⟩⟩,
  ⟨1022, ⟨54, [0, 16, 32, 48, 64, 80, 113, 128, 164], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1042002082082082082003201⟩]⟩⟩]

private theorem part5_ok : part5.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part6 : List (ℕ × Receipt) := [
  ⟨1036, ⟨54, [0, 16, 32, 48, 64, 80, 113, 153, 213], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x3001082082082082082042201⟩]⟩⟩,
  ⟨1038, ⟨54, [0, 16, 32, 48, 64, 80, 113, 192, 228], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20c2041103082002082002201⟩]⟩⟩]

private theorem part6_ok : part6.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part7 : List (ℕ × Receipt) := [
  ⟨1043, ⟨54, [0, 16, 32, 48, 64, 80, 113, 200, 232], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x21460450c30c4144144004402⟩]⟩⟩,
  ⟨1052, ⟨54, [0, 16, 32, 48, 64, 80, 113, 145, 241], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x3001082082082082082042201⟩]⟩⟩]

private theorem part7_ok : part7.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part8 : List (ℕ × Receipt) := [
  ⟨1135, ⟨54, [0, 16, 32, 48, 64, 108, 128, 186, 214, 250], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20010c10420820c20c2042201⟩]⟩⟩,
  ⟨1151, ⟨54, [0, 16, 32, 48, 64, 108, 131, 147, 186, 192], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1042042041041041082042181⟩]⟩⟩]

private theorem part8_ok : part8.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part9 : List (ℕ × Receipt) := [
  ⟨1181, ⟨54, [0, 16, 32, 48, 64, 80, 131, 147, 186], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x420420820810c30420c2201⟩]⟩⟩,
  ⟨1221, ⟨54, [0, 16, 32, 48, 64, 96, 150, 186, 225, 241], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x30820c2081042082082040201⟩]⟩⟩]

private theorem part9_ok : part9.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part10 : List (ℕ × Receipt) := [
  ⟨1264, ⟨54, [0, 16, 32, 48, 64, 108, 154, 186, 225, 241], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2081082041041041082040181⟩]⟩⟩,
  ⟨1279, ⟨54, [0, 16, 32, 48, 64, 108, 160, 195, 211, 242], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x10810420830820820420c1201⟩]⟩⟩]

private theorem part10_ok : part10.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part11 : List (ℕ × Receipt) := [
  ⟨1314, ⟨54, [0, 16, 32, 48, 114, 178, 192, 225, 241], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x10c20030c2002002102082201⟩]⟩⟩,
  ⟨1327, ⟨54, [0, 16, 32, 48, 64, 80, 108, 186, 214, 242], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1041040082081081002042181⟩]⟩⟩]

private theorem part11_ok : part11.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

def rows4_1 : List (ℕ × Receipt) :=
  part0 ++ part1 ++ part2 ++ part3 ++ part4 ++ part5 ++ part6 ++ part7 ++ part8 ++ part9 ++ part10 ++ part11

theorem rows4_1_checked : rows4_1.all (fun w => test 4 w.1 w.2) = true := by
  simp only [rows4_1, List.all_append, part0_ok, part1_ok, part2_ok, part3_ok, part4_ok, part5_ok, part6_ok, part7_ok, part8_ok, part9_ok, part10_ok, part11_ok, Bool.and_true]

end Levine.MiddleRankCosts
