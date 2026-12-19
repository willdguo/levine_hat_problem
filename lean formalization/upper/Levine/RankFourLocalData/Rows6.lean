import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Separate kernel checks keep reduction memory bounded.
private def part0 : List (ℕ × Certificate) := [
  ⟨4535, ⟨.marked 7, [.marked 7, .marked 10, .star (WeightedStarData.ticket 0x41002041001041041041100)]⟩⟩]

private theorem part0_ok : part0.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part1 : List (ℕ × Certificate) := [
  ⟨4539, ⟨.marked 9, [.marked 9, .star (WeightedStarData.ticket 0x81041041041001001080100)]⟩⟩]

private theorem part1_ok : part1.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part2 : List (ℕ × Certificate) := [
  ⟨4566, ⟨.marked 5, [.marked 5, .marked 9, .star (WeightedStarData.ticket 0x2040041041041001001041100), .star (WeightedStarData.ticket 0x10420c30c10830010c3002200)]⟩⟩]

private theorem part2_ok : part2.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part3 : List (ℕ × Certificate) := [
  ⟨4575, ⟨.marked 9, [.marked 9, .marked 15, .star (WeightedStarData.ticket 0x1001081000042040042041100)]⟩⟩]

private theorem part3_ok : part3.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part4 : List (ℕ × Certificate) := [
  ⟨4598, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x81041040002001041042100), .star (WeightedStarData.ticket 0x10c2041083041001041042180)]⟩⟩]

private theorem part4_ok : part4.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part5 : List (ℕ × Certificate) := [
  ⟨4600, ⟨.marked 10, [.marked 10, .marked 0, .star (WeightedStarData.ticket 0x2081082082042041041001180)]⟩⟩]

private theorem part5_ok : part5.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part6 : List (ℕ × Certificate) := [
  ⟨4626, ⟨.marked 12, [.marked 12, .marked 0, .star (WeightedStarData.ticket 0x20820c40410430c3083082280)]⟩⟩]

private theorem part6_ok : part6.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part7 : List (ℕ × Certificate) := [
  ⟨4627, ⟨.marked 12, [.marked 12, .marked 0, .star (WeightedStarData.ticket 0x1081041000041041041040100)]⟩⟩]

private theorem part7_ok : part7.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part8 : List (ℕ × Certificate) := [
  ⟨4632, ⟨.marked 3, [.marked 3, .marked 0, .star (WeightedStarData.ticket 0x20c3083001083101085082280), .star (WeightedStarData.ticket 0x2041041000002041041002100)]⟩⟩]

private theorem part8_ok : part8.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part9 : List (ℕ × Certificate) := [
  ⟨4714, ⟨.marked 4, [.marked 4, .marked 15, .star (WeightedStarData.ticket 0x1001081001081001081001100)]⟩⟩]

private theorem part9_ok : part9.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part10 : List (ℕ × Certificate) := [
  ⟨4726, ⟨.marked 8, [.marked 8, .marked 9, .star (WeightedStarData.ticket 0x1041001042042001001041100), .star (WeightedStarData.ticket 0x1041041002042001041001100)]⟩⟩]

private theorem part10_ok : part10.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part11 : List (ℕ × Certificate) := [
  ⟨4765, ⟨.marked 3, [.marked 3, .star (WeightedStarData.ticket 0x41041001042042001041100)]⟩⟩]

private theorem part11_ok : part11.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part12 : List (ℕ × Certificate) := [
  ⟨4770, ⟨.star (WeightedStarData.ticket 0x10000410410010410410410c0), [.marked 3, .star (WeightedStarData.ticket 0x40002042001041081041100), .star (WeightedStarData.ticket 0x1001001041041041041040100), .star (WeightedStarData.ticket 0x1001001041041042001041100), .star (WeightedStarData.ticket 0x820411030420c10c3042200)]⟩⟩]

private theorem part12_ok : part12.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part13 : List (ℕ × Certificate) := [
  ⟨4781, ⟨.marked 3, [.marked 3, .marked 9, .star (WeightedStarData.ticket 0x1041001001042080041041100)]⟩⟩]

private theorem part13_ok : part13.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part14 : List (ℕ × Certificate) := [
  ⟨4793, ⟨.marked 3, [.marked 3, .marked 9, .star (WeightedStarData.ticket 0x2080042043041082002080180), .star (WeightedStarData.ticket 0x10410c3081003002041081180)]⟩⟩]

private theorem part14_ok : part14.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part15 : List (ℕ × Certificate) := [
  ⟨4834, ⟨.star (WeightedStarData.ticket 0x1041042081043082042042180), [.marked 9, .marked 11, .star (WeightedStarData.ticket 0x1041042081043082042042180)]⟩⟩]

private theorem part15_ok : part15.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

def rows6 : List (ℕ × Certificate) :=
  part0 ++ part1 ++ part2 ++ part3 ++ part4 ++ part5 ++ part6 ++ part7 ++ part8 ++ part9 ++ part10 ++ part11 ++ part12 ++ part13 ++ part14 ++ part15

theorem rows6_checked : rows6.all (fun w => test w.1 w.2) = true := by
  simp only [rows6, List.all_append, part0_ok, part1_ok, part2_ok, part3_ok, part4_ok, part5_ok, part6_ok, part7_ok, part8_ok, part9_ok, part10_ok, part11_ok, part12_ok, part13_ok, part14_ok, part15_ok, Bool.and_true]

end Levine.RankFourLocal
