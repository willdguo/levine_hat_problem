import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Separate kernel checks keep reduction memory bounded.
private def part0 : List (ℕ × Certificate) := [
  ⟨4845, ⟨.marked 3, [.marked 3, .star (WeightedStarData.ticket 0x4042043082043104045042280), .star (WeightedStarData.ticket 0x1001001041041041041040100)]⟩⟩]

private theorem part0_ok : part0.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part1 : List (ℕ × Certificate) := [
  ⟨4866, ⟨.star (WeightedStarData.ticket 0x1041041041041002042041100), [.marked 5, .marked 3]⟩⟩]

private theorem part1_ok : part1.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part2 : List (ℕ × Certificate) := [
  ⟨4877, ⟨.star (WeightedStarData.ticket 0x1001082001041042002042100), [.marked 3, .star (WeightedStarData.ticket 0x41001041041002042080100), .star (WeightedStarData.ticket 0x1041040081041041042000100), .star (WeightedStarData.ticket 0x1020430810430c2043041200)]⟩⟩]

private theorem part2_ok : part2.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part3 : List (ℕ × Certificate) := [
  ⟨4958, ⟨.star (WeightedStarData.ticket 0x1001002041081002042042100), [.marked 7, .marked 1]⟩⟩]

private theorem part3_ok : part3.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part4 : List (ℕ × Certificate) := [
  ⟨5017, ⟨.marked 9, [.marked 9, .marked 7, .star (WeightedStarData.ticket 0x1081082042043041041041180)]⟩⟩]

private theorem part4_ok : part4.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part5 : List (ℕ × Certificate) := [
  ⟨5026, ⟨.marked 4, [.marked 4, .marked 9, .star (WeightedStarData.ticket 0x10810430c3084083083082280)]⟩⟩]

private theorem part5_ok : part5.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part6 : List (ℕ × Certificate) := [
  ⟨5042, ⟨.marked 5, [.marked 5, .star (WeightedStarData.ticket 0x41082042041043043040180)]⟩⟩]

private theorem part6_ok : part6.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part7 : List (ℕ × Certificate) := [
  ⟨5057, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x41041082001001041001100)]⟩⟩]

private theorem part7_ok : part7.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part8 : List (ℕ × Certificate) := [
  ⟨5221, ⟨.star (WeightedStarData.ticket 0x2041041042040042082000100), [.marked 0, .star (WeightedStarData.ticket 0x20c0103041082083083082280)]⟩⟩]

private theorem part8_ok : part8.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part9 : List (ℕ × Certificate) := [
  ⟨5276, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x2084003083105002042101280)]⟩⟩]

private theorem part9_ok : part9.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part10 : List (ℕ × Certificate) := [
  ⟨5281, ⟨.marked 9, [.marked 9, .star (WeightedStarData.ticket 0x1041001001042041041040100)]⟩⟩]

private theorem part10_ok : part10.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part11 : List (ℕ × Certificate) := [
  ⟨5290, ⟨.marked 2, [.marked 2, .marked 5, .star (WeightedStarData.ticket 0x1041041042001041040041100)]⟩⟩]

private theorem part11_ok : part11.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part12 : List (ℕ × Certificate) := [
  ⟨5292, ⟨.marked 10, [.marked 10, .star (WeightedStarData.ticket 0x1041041042041000041041100)]⟩⟩]

private theorem part12_ok : part12.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part13 : List (ℕ × Certificate) := [
  ⟨5305, ⟨.marked 4, [.marked 4, .marked 0, .star (WeightedStarData.ticket 0x2041081041041041082041180)]⟩⟩]

private theorem part13_ok : part13.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part14 : List (ℕ × Certificate) := [
  ⟨5311, ⟨.marked 10, [.marked 10, .star (WeightedStarData.ticket 0x1041001041042000041081100)]⟩⟩]

private theorem part14_ok : part14.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part15 : List (ℕ × Certificate) := [
  ⟨5318, ⟨.marked 12, [.marked 12, .marked 0, .star (WeightedStarData.ticket 0x30830810830830820c4041280)]⟩⟩]

private theorem part15_ok : part15.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

def rows7 : List (ℕ × Certificate) :=
  part0 ++ part1 ++ part2 ++ part3 ++ part4 ++ part5 ++ part6 ++ part7 ++ part8 ++ part9 ++ part10 ++ part11 ++ part12 ++ part13 ++ part14 ++ part15

theorem rows7_checked : rows7.all (fun w => test w.1 w.2) = true := by
  simp only [rows7, List.all_append, part0_ok, part1_ok, part2_ok, part3_ok, part4_ok, part5_ok, part6_ok, part7_ok, part8_ok, part9_ok, part10_ok, part11_ok, part12_ok, part13_ok, part14_ok, part15_ok, Bool.and_true]

end Levine.RankFourLocal
