import Levine.MiddleRankTest
import Levine.Quotient.CensusBoolean

namespace Levine.MiddleRankCosts
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Separate kernel checks keep reduction memory bounded.
private def part0 : List (ℕ × Receipt) := [
  ⟨3016, ⟨54, [0, 16, 32, 48, 64, 80, 124, 128, 226], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2080041081041041081081181⟩]⟩⟩,
  ⟨3028, ⟨54, [0, 16, 32, 48, 64, 80, 124, 128, 180], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20420810810c20830810c0201⟩]⟩⟩]

private theorem part0_ok : part0.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part1 : List (ℕ × Receipt) := [
  ⟨3040, ⟨54, [0, 16, 32, 48, 64, 80, 124, 128, 180], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20810820810820830810c0201⟩]⟩⟩,
  ⟨3167, ⟨54, [0, 16, 32, 48, 64, 80, 124, 128, 208, 226], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2080002041081041041082181⟩]⟩⟩]

private theorem part1_ok : part1.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part2 : List (ℕ × Receipt) := [
  ⟨3209, ⟨54, [0, 16, 32, 48, 64, 96, 113, 147, 208, 226], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2080002041081041041082181⟩]⟩⟩,
  ⟨3216, ⟨54, [0, 16, 32, 48, 64, 96, 113, 128, 180, 197], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20c2002081001041081080181⟩]⟩⟩]

private theorem part2_ok : part2.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part3 : List (ℕ × Receipt) := [
  ⟨3304, ⟨54, [0, 16, 32, 48, 64, 80, 98, 124, 170, 234], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x10800c2081041042080041181⟩]⟩⟩,
  ⟨3309, ⟨54, [0, 16, 32, 48, 64, 80, 98, 124, 147, 160, 185], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x82041081041041081081181⟩]⟩⟩]

private theorem part3_ok : part3.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part4 : List (ℕ × Receipt) := [
  ⟨3310, ⟨54, [0, 16, 32, 48, 64, 80, 98, 124, 128, 216, 252], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20410c1080081041081041181⟩]⟩⟩,
  ⟨3331, ⟨54, [0, 16, 32, 48, 64, 80, 98, 124, 185, 226, 244], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x51020c71841461031c31c6583⟩]⟩⟩]

private theorem part4_ok : part4.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part5 : List (ℕ × Receipt) := [
  ⟨3389, ⟨54, [0, 16, 32, 48, 64, 108, 124, 170, 180, 226, 244], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2040080082041042042041181⟩]⟩⟩,
  ⟨3393, ⟨54, [0, 16, 32, 48, 64, 108, 124, 144, 162, 226], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1081042080041041081081181⟩]⟩⟩]

private theorem part5_ok : part5.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part6 : List (ℕ × Receipt) := [
  ⟨3399, ⟨54, [0, 16, 32, 48, 64, 108, 124, 180, 216, 226], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x820810c2082082082081201⟩]⟩⟩,
  ⟨3435, ⟨54, [0, 16, 32, 48, 64, 124, 128, 145, 177, 226], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1041002042081041081081181⟩]⟩⟩]

private theorem part6_ok : part6.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part7 : List (ℕ × Receipt) := [
  ⟨3444, ⟨54, [0, 16, 32, 48, 64, 124, 180, 200, 209], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20800c1082082083081081201⟩]⟩⟩,
  ⟨3449, ⟨54, [0, 16, 32, 48, 64, 124, 130, 148, 213, 232], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2080042081080081081041181⟩]⟩⟩]

private theorem part7_ok : part7.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part8 : List (ℕ × Receipt) := [
  ⟨3484, ⟨54, [0, 16, 32, 48, 64, 80, 128, 145, 177, 234, 252], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2041041042041042042041181⟩]⟩⟩,
  ⟨3518, ⟨54, [0, 16, 32, 48, 80, 124, 162, 188, 192, 217, 249], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x10400820410810410c1081181⟩]⟩⟩]

private theorem part8_ok : part8.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part9 : List (ℕ × Receipt) := [
  ⟨3519, ⟨54, [0, 16, 32, 48, 80, 124, 128, 145, 177, 234, 244], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1081082001041041041082181⟩]⟩⟩,
  ⟨3525, ⟨54, [0, 16, 32, 48, 98, 124, 136, 145, 177, 234, 244], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2081081080001041081081181⟩]⟩⟩]

private theorem part9_ok : part9.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part10 : List (ℕ × Receipt) := [
  ⟨3688, ⟨54, [0, 16, 32, 48, 64, 96, 128, 180, 197, 249], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x830820c10420430c1042201⟩]⟩⟩,
  ⟨3703, ⟨54, [0, 16, 32, 48, 64, 124, 128, 214, 252], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20c30430c1083042042040201⟩]⟩⟩]

private theorem part10_ok : part10.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part11 : List (ℕ × Receipt) := [
  ⟨3734, ⟨54, [0, 16, 32, 48, 64, 124, 170, 180, 214, 244], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1041041041041001001001101⟩]⟩⟩,
  ⟨3787, ⟨54, [], 0, 0, [⟨7, 16, WeightedStarData.ticket 0x30850c41840c51440c40c3402⟩, ⟨8, 32, WeightedStarData.ticket 0x1042042081003083043081180⟩]⟩⟩]

private theorem part11_ok : part11.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

def rows4_4 : List (ℕ × Receipt) :=
  part0 ++ part1 ++ part2 ++ part3 ++ part4 ++ part5 ++ part6 ++ part7 ++ part8 ++ part9 ++ part10 ++ part11

theorem rows4_4_checked : rows4_4.all (fun w => test 4 w.1 w.2) = true := by
  simp only [rows4_4, List.all_append, part0_ok, part1_ok, part2_ok, part3_ok, part4_ok, part5_ok, part6_ok, part7_ok, part8_ok, part9_ok, part10_ok, part11_ok, Bool.and_true]

end Levine.MiddleRankCosts
