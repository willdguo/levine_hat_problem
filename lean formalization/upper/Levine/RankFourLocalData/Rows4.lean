import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Separate kernel checks keep reduction memory bounded.
private def part0 : List (ℕ × Certificate) := [
  ⟨3827, ⟨.marked 1, [.marked 1, .marked 0, .star (WeightedStarData.ticket 0x1041081001041040041001100), .star (WeightedStarData.ticket 0x30011030420820c00c3041200)]⟩⟩]

private theorem part0_ok : part0.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part1 : List (ℕ × Certificate) := [
  ⟨3832, ⟨.star (WeightedStarData.ticket 0x2040041041042002002042100), [.marked 15, .marked 7, .star (WeightedStarData.ticket 0x1041041040042080041001100)]⟩⟩]

private theorem part1_ok : part1.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part2 : List (ℕ × Certificate) := [
  ⟨3833, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x1081000042041040041001100), .star (WeightedStarData.ticket 0x42041041042041001040100)]⟩⟩]

private theorem part2_ok : part2.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part3 : List (ℕ × Certificate) := [
  ⟨3841, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x1041041001082040041001100), .star (WeightedStarData.ticket 0x1040001002042041040042100), .star (WeightedStarData.ticket 0x1041001001041080041001100)]⟩⟩]

private theorem part3_ok : part3.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part4 : List (ℕ × Certificate) := [
  ⟨3842, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x1041041041041040041001100)]⟩⟩]

private theorem part4_ok : part4.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part5 : List (ℕ × Certificate) := [
  ⟨3861, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x40081040042041041041100)]⟩⟩]

private theorem part5_ok : part5.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part6 : List (ℕ × Certificate) := [
  ⟨3872, ⟨.marked 4, [.marked 4, .marked 7, .star (WeightedStarData.ticket 0x1041041041042000002002100)]⟩⟩]

private theorem part6_ok : part6.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part7 : List (ℕ × Certificate) := [
  ⟨3876, ⟨.marked 6, [.marked 6, .star (WeightedStarData.ticket 0x2043042082042102042041200)]⟩⟩]

private theorem part7_ok : part7.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part8 : List (ℕ × Certificate) := [
  ⟨3891, ⟨.marked 7, [.marked 7, .star (WeightedStarData.ticket 0x41041040041040042041100)]⟩⟩]

private theorem part8_ok : part8.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part9 : List (ℕ × Certificate) := [
  ⟨3897, ⟨.star (WeightedStarData.ticket 0x2002001041041042002081100), [.marked 3, .marked 0, .star (WeightedStarData.ticket 0x41001041041041042040100), .star (WeightedStarData.ticket 0x1041041041040081002040100), .star (WeightedStarData.ticket 0x1041042001041042002000100)]⟩⟩]

private theorem part9_ok : part9.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part10 : List (ℕ × Certificate) := [
  ⟨3957, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x40410840840820410c4041280), .star (WeightedStarData.ticket 0x11010820810c2041084103280), .star (WeightedStarData.ticket 0x10c1041043045083102104280)]⟩⟩]

private theorem part10_ok : part10.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part11 : List (ℕ × Certificate) := [
  ⟨3968, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x1001041040042041041041100)]⟩⟩]

private theorem part11_ok : part11.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part12 : List (ℕ × Certificate) := [
  ⟨3980, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x10c10420c3084041083041200)]⟩⟩]

private theorem part12_ok : part12.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part13 : List (ℕ × Certificate) := [
  ⟨4027, ⟨.marked 3, [.marked 3, .star (WeightedStarData.ticket 0x20810810440c11040850c1280)]⟩⟩]

private theorem part13_ok : part13.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part14 : List (ℕ × Certificate) := [
  ⟨4043, ⟨.marked 3, [.marked 3, .star (WeightedStarData.ticket 0x1081081081043041042040180)]⟩⟩]

private theorem part14_ok : part14.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part15 : List (ℕ × Certificate) := [
  ⟨4046, ⟨.marked 3, [.marked 3, .star (WeightedStarData.ticket 0x2041041041081083042040180)]⟩⟩]

private theorem part15_ok : part15.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

def rows4 : List (ℕ × Certificate) :=
  part0 ++ part1 ++ part2 ++ part3 ++ part4 ++ part5 ++ part6 ++ part7 ++ part8 ++ part9 ++ part10 ++ part11 ++ part12 ++ part13 ++ part14 ++ part15

theorem rows4_checked : rows4.all (fun w => test w.1 w.2) = true := by
  simp only [rows4, List.all_append, part0_ok, part1_ok, part2_ok, part3_ok, part4_ok, part5_ok, part6_ok, part7_ok, part8_ok, part9_ok, part10_ok, part11_ok, part12_ok, part13_ok, part14_ok, part15_ok, Bool.and_true]

end Levine.RankFourLocal
