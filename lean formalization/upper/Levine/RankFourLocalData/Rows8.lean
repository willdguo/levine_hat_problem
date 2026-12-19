import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Separate kernel checks keep reduction memory bounded.
private def part0 : List (ℕ × Certificate) := [
  ⟨5320, ⟨.marked 10, [.marked 10, .marked 0, .star (WeightedStarData.ticket 0x1001041041042040001081100)]⟩⟩]

private theorem part0_ok : part0.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part1 : List (ℕ × Certificate) := [
  ⟨5324, ⟨.star (WeightedStarData.ticket 0x3042041042042042082042180), [.marked 15, .marked 3]⟩⟩]

private theorem part1_ok : part1.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part2 : List (ℕ × Certificate) := [
  ⟨5366, ⟨.marked 10, [.marked 10, .star (WeightedStarData.ticket 0x42082082002001082081180)]⟩⟩]

private theorem part2_ok : part2.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part3 : List (ℕ × Certificate) := [
  ⟨5378, ⟨.marked 3, [.marked 3, .marked 0, .star (WeightedStarData.ticket 0x1041041042081081001000100), .star (WeightedStarData.ticket 0x1000041082040041001041100)]⟩⟩]

private theorem part3_ok : part3.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part4 : List (ℕ × Certificate) := [
  ⟨5388, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x1040001042081001001081100), .star (WeightedStarData.ticket 0x42041002041041041040100)]⟩⟩]

private theorem part4_ok : part4.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part5 : List (ℕ × Certificate) := [
  ⟨5402, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x1041082042002041082081180), .star (WeightedStarData.ticket 0x10420430410800c1043083200)]⟩⟩]

private theorem part5_ok : part5.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part6 : List (ℕ × Certificate) := [
  ⟨5417, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x41041002081041001041100)]⟩⟩]

private theorem part6_ok : part6.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part7 : List (ℕ × Certificate) := [
  ⟨5427, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x41041042041000041081100), .star (WeightedStarData.ticket 0x1081041001042041041000100)]⟩⟩]

private theorem part7_ok : part7.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part8 : List (ℕ × Certificate) := [
  ⟨5464, ⟨.marked 4, [.marked 4, .marked 3, .star (WeightedStarData.ticket 0x1040041001042040041042100)]⟩⟩]

private theorem part8_ok : part8.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part9 : List (ℕ × Certificate) := [
  ⟨5478, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x81041042002001041040100)]⟩⟩]

private theorem part9_ok : part9.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part10 : List (ℕ × Certificate) := [
  ⟨5482, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x3105043106041142083081300)]⟩⟩]

private theorem part10_ok : part10.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part11 : List (ℕ × Certificate) := [
  ⟨5486, ⟨.star (WeightedStarData.ticket 0x1041041042002001041041100), [.marked 0, .star (WeightedStarData.ticket 0x42041042001041041000100), .star (WeightedStarData.ticket 0x1040041080001042042041100), .star (WeightedStarData.ticket 0x30410c1144084041082084280), .star (WeightedStarData.ticket 0x1040041081040081040040100), .star (WeightedStarData.ticket 0x1040001081081001001042100), .star (WeightedStarData.ticket 0x1041041042002001041041100), .star (WeightedStarData.ticket 0x1041041002002041041040100)]⟩⟩]

private theorem part11_ok : part11.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part12 : List (ℕ × Certificate) := [
  ⟨5488, ⟨.marked 14, [.marked 14, .star (WeightedStarData.ticket 0x41042042001041001040100)]⟩⟩]

private theorem part12_ok : part12.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part13 : List (ℕ × Certificate) := [
  ⟨5494, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x41042001002041041040100)]⟩⟩]

private theorem part13_ok : part13.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part14 : List (ℕ × Certificate) := [
  ⟨5498, ⟨.marked 7, [.marked 7, .marked 6, .star (WeightedStarData.ticket 0x42041041041040041041100)]⟩⟩]

private theorem part14_ok : part14.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part15 : List (ℕ × Certificate) := [
  ⟨5511, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x3082043045101102041081280)]⟩⟩]

private theorem part15_ok : part15.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

def rows8 : List (ℕ × Certificate) :=
  part0 ++ part1 ++ part2 ++ part3 ++ part4 ++ part5 ++ part6 ++ part7 ++ part8 ++ part9 ++ part10 ++ part11 ++ part12 ++ part13 ++ part14 ++ part15

theorem rows8_checked : rows8.all (fun w => test w.1 w.2) = true := by
  simp only [rows8, List.all_append, part0_ok, part1_ok, part2_ok, part3_ok, part4_ok, part5_ok, part6_ok, part7_ok, part8_ok, part9_ok, part10_ok, part11_ok, part12_ok, part13_ok, part14_ok, part15_ok, Bool.and_true]

end Levine.RankFourLocal
