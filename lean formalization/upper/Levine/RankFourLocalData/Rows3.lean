import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Separate kernel checks keep reduction memory bounded.
private def part0 : List (ℕ × Certificate) := [
  ⟨3685, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x41041041002041041041100)]⟩⟩]

private theorem part0_ok : part0.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part1 : List (ℕ × Certificate) := [
  ⟨3687, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x1042041042042081042081180)]⟩⟩]

private theorem part1_ok : part1.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part2 : List (ℕ × Certificate) := [
  ⟨3690, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x1041001002002041041041100)]⟩⟩]

private theorem part2_ok : part2.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part3 : List (ℕ × Certificate) := [
  ⟨3696, ⟨.star (WeightedStarData.ticket 0x41041041002041041041100), [.marked 0, .star (WeightedStarData.ticket 0x41041041002041041041100)]⟩⟩]

private theorem part3_ok : part3.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part4 : List (ℕ × Certificate) := [
  ⟨3699, ⟨.star (WeightedStarData.ticket 0x41041041002041041041100), [.marked 0, .star (WeightedStarData.ticket 0x41041041002041041041100)]⟩⟩]

private theorem part4_ok : part4.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part5 : List (ℕ × Certificate) := [
  ⟨3720, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x1001041041002041041040100)]⟩⟩]

private theorem part5_ok : part5.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part6 : List (ℕ × Certificate) := [
  ⟨3733, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x1084042103043042143041280)]⟩⟩]

private theorem part6_ok : part6.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part7 : List (ℕ × Certificate) := [
  ⟨3764, ⟨.marked 6, [.marked 6, .star (WeightedStarData.ticket 0x1082041042001081081041180)]⟩⟩]

private theorem part7_ok : part7.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part8 : List (ℕ × Certificate) := [
  ⟨3802, ⟨.star (WeightedStarData.ticket 0x1042042082042082042081180), [.marked 5, .star (WeightedStarData.ticket 0x10420420800420410420c1180), .star (WeightedStarData.ticket 0x2001041041042043042081180), .star (WeightedStarData.ticket 0x10420420800030c2041081180)]⟩⟩]

private theorem part8_ok : part8.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part9 : List (ℕ × Certificate) := [
  ⟨3806, ⟨.marked 12, [.marked 12, .marked 0, .star (WeightedStarData.ticket 0x1001081001042041040041100)]⟩⟩]

private theorem part9_ok : part9.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part10 : List (ℕ × Certificate) := [
  ⟨3808, ⟨.star (WeightedStarData.ticket 0x1042041001042002042041100), [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x1041041041041040041001100), .star (WeightedStarData.ticket 0x1042002083041080080002180), .star (WeightedStarData.ticket 0x1040041001042080042041100)]⟩⟩]

private theorem part10_ok : part10.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part11 : List (ℕ × Certificate) := [
  ⟨3811, ⟨.star (WeightedStarData.ticket 0x1001042041041042042002100), [.marked 3, .marked 0, .star (WeightedStarData.ticket 0x1041081001040041041040100), .star (WeightedStarData.ticket 0x2002001041041041041000100)]⟩⟩]

private theorem part11_ok : part11.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part12 : List (ℕ × Certificate) := [
  ⟨3813, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x1042041043083041042040180), .star (WeightedStarData.ticket 0x1040042002043042081082180)]⟩⟩]

private theorem part12_ok : part12.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part13 : List (ℕ × Certificate) := [
  ⟨3816, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x10c30c11040420410c4041280), .star (WeightedStarData.ticket 0x20810c2042044081082042200)]⟩⟩]

private theorem part13_ok : part13.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part14 : List (ℕ × Certificate) := [
  ⟨3819, ⟨.star (WeightedStarData.ticket 0x4101081084085101041043280), [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x4101081084085101041043280), .star (WeightedStarData.ticket 0x20400430410420400800c1180)]⟩⟩]

private theorem part14_ok : part14.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part15 : List (ℕ × Certificate) := [
  ⟨3820, ⟨.marked 5, [.marked 5, .star (WeightedStarData.ticket 0x41041001041041042080100)]⟩⟩]

private theorem part15_ok : part15.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

def rows3 : List (ℕ × Certificate) :=
  part0 ++ part1 ++ part2 ++ part3 ++ part4 ++ part5 ++ part6 ++ part7 ++ part8 ++ part9 ++ part10 ++ part11 ++ part12 ++ part13 ++ part14 ++ part15

theorem rows3_checked : rows3.all (fun w => test w.1 w.2) = true := by
  simp only [rows3, List.all_append, part0_ok, part1_ok, part2_ok, part3_ok, part4_ok, part5_ok, part6_ok, part7_ok, part8_ok, part9_ok, part10_ok, part11_ok, part12_ok, part13_ok, part14_ok, part15_ok, Bool.and_true]

end Levine.RankFourLocal
