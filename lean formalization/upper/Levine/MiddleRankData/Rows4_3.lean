import Levine.MiddleRankTest
import Levine.Quotient.CensusBoolean

namespace Levine.MiddleRankCosts
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Separate kernel checks keep reduction memory bounded.
private def part0 : List (ℕ × Receipt) := [
  ⟨2207, ⟨54, [0, 16, 32, 48, 64, 80, 128, 226], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20420820c0082102042080201⟩]⟩⟩,
  ⟨2210, ⟨54, [0, 16, 32, 48, 64, 80, 128, 162, 226], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x810c2042041081081040181⟩]⟩⟩]

private theorem part0_ok : part0.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part1 : List (ℕ × Receipt) := [
  ⟨2216, ⟨54, [0, 16, 32, 48, 64, 80, 162, 180, 200], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x41041082081081041081181⟩]⟩⟩,
  ⟨2219, ⟨54, [0, 16, 32, 48, 64, 80, 162, 180, 200], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x41081042081081081041181⟩]⟩⟩]

private theorem part1_ok : part1.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part2 : List (ℕ × Receipt) := [
  ⟨2252, ⟨54, [0, 16, 32, 48, 64, 80, 96, 128, 150, 236], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x81041081081081081042181⟩]⟩⟩,
  ⟨2417, ⟨54, [0, 16, 32, 48, 64, 80, 96, 128], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1082081081041081041080181⟩]⟩⟩]

private theorem part2_ok : part2.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part3 : List (ℕ × Receipt) := [
  ⟨2460, ⟨54, [0, 16, 32, 48, 64, 124, 128, 145, 192, 214], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2041041080081081041081181⟩]⟩⟩,
  ⟨2461, ⟨54, [0, 16, 32, 48, 64, 124, 128, 234], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x820820420420c20c2080201⟩]⟩⟩]

private theorem part3_ok : part3.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part4 : List (ℕ × Receipt) := [
  ⟨2463, ⟨54, [0, 16, 32, 48, 64, 124, 128, 170, 180, 214], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1082041081081041041040181⟩]⟩⟩,
  ⟨2473, ⟨54, [0, 16, 32, 48, 64, 124, 128, 180, 211, 234], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20020810c00810410410c0181⟩]⟩⟩]

private theorem part4_ok : part4.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part5 : List (ℕ × Receipt) := [
  ⟨2518, ⟨54, [0, 16, 32, 48, 64, 128, 170, 192], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x10020820c2081001041002181⟩]⟩⟩,
  ⟨2548, ⟨54, [0, 16, 32, 48, 64, 147, 170, 192, 226], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x10420410c3081001041002181⟩]⟩⟩]

private theorem part5_ok : part5.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part6 : List (ℕ × Receipt) := [
  ⟨2617, ⟨54, [0, 16, 32, 48, 64, 124, 147, 170, 192, 214], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x82041042041041081042181⟩]⟩⟩,
  ⟨2619, ⟨54, [0, 16, 32, 48, 64, 124, 128, 144, 160, 234], 0, 16, [⟨7, 16, WeightedStarData.ticket 0xc1082080081081001042181⟩]⟩⟩]

private theorem part6_ok : part6.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part7 : List (ℕ × Receipt) := [
  ⟨2627, ⟨54, [0, 16, 32, 48, 64, 124, 128, 180, 213, 244], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x82001081081081081041181⟩]⟩⟩,
  ⟨2686, ⟨54, [0, 16, 32, 48, 64, 98, 124, 128, 213, 252], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x81082041041041081081181⟩]⟩⟩]

private theorem part7_ok : part7.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part8 : List (ℕ × Receipt) := [
  ⟨2693, ⟨54, [0, 16, 32, 48, 64, 98, 124, 170, 241], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x4100206102102082182102403⟩]⟩⟩,
  ⟨2695, ⟨54, [0, 16, 32, 48, 64, 98, 124, 128, 213, 252], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x10410c1042001081081080181⟩]⟩⟩]

private theorem part8_ok : part8.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part9 : List (ℕ × Receipt) := [
  ⟨2696, ⟨54, [0, 16, 32, 48, 64, 98, 124, 128, 160, 185], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x82041081041041081081181⟩]⟩⟩,
  ⟨2724, ⟨54, [0, 16, 32, 48, 64, 124, 177, 241], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2082082002002082082002201⟩]⟩⟩]

private theorem part9_ok : part9.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part10 : List (ℕ × Receipt) := [
  ⟨2751, ⟨54, [0, 16, 32, 48, 64, 128, 145, 161, 177], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1082042081041041041001181⟩]⟩⟩,
  ⟨2769, ⟨54, [0, 16, 32, 48, 64, 128, 145, 161, 177, 214], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1082042081041001081041181⟩]⟩⟩]

private theorem part10_ok : part10.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part11 : List (ℕ × Receipt) := [
  ⟨2777, ⟨54, [0, 16, 32, 48, 64, 80, 121, 177, 214], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2042081042041001041042181⟩]⟩⟩,
  ⟨3007, ⟨54, [0, 16, 32, 48, 64, 80, 128, 234], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x11030c30840830c4144100382⟩]⟩⟩]

private theorem part11_ok : part11.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

def rows4_3 : List (ℕ × Receipt) :=
  part0 ++ part1 ++ part2 ++ part3 ++ part4 ++ part5 ++ part6 ++ part7 ++ part8 ++ part9 ++ part10 ++ part11

theorem rows4_3_checked : rows4_3.all (fun w => test 4 w.1 w.2) = true := by
  simp only [rows4_3, List.all_append, part0_ok, part1_ok, part2_ok, part3_ok, part4_ok, part5_ok, part6_ok, part7_ok, part8_ok, part9_ok, part10_ok, part11_ok, Bool.and_true]

end Levine.MiddleRankCosts
