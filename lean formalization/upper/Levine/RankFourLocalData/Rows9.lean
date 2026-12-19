import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Separate kernel checks keep reduction memory bounded.
private def part0 : List (ℕ × Certificate) := [
  ⟨5539, ⟨.marked 5, [.marked 5, .marked 0, .star (WeightedStarData.ticket 0x2083042041001042041081180)]⟩⟩]

private theorem part0_ok : part0.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part1 : List (ℕ × Certificate) := [
  ⟨5551, ⟨.marked 5, [.marked 5, .marked 0, .star (WeightedStarData.ticket 0x1041000041041001041042100)]⟩⟩]

private theorem part1_ok : part1.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part2 : List (ℕ × Certificate) := [
  ⟨5557, ⟨.marked 3, [.marked 3, .star (WeightedStarData.ticket 0x10420c00820c20c10820c1200)]⟩⟩]

private theorem part2_ok : part2.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part3 : List (ℕ × Certificate) := [
  ⟨5588, ⟨.marked 8, [.marked 8, .marked 0, .star (WeightedStarData.ticket 0x41041081040081001041100)]⟩⟩]

private theorem part3_ok : part3.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part4 : List (ℕ × Certificate) := [
  ⟨5602, ⟨.marked 1, [.marked 1, .star (WeightedStarData.ticket 0x42041041041040001081100)]⟩⟩]

private theorem part4_ok : part4.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part5 : List (ℕ × Certificate) := [
  ⟨5606, ⟨.marked 10, [.marked 10, .marked 0, .star (WeightedStarData.ticket 0x1042041041002001040041100), .star (WeightedStarData.ticket 0x41002041041040041081100)]⟩⟩]

private theorem part5_ok : part5.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part6 : List (ℕ × Certificate) := [
  ⟨5608, ⟨.marked 15, [.marked 15, .marked 4, .star (WeightedStarData.ticket 0x1041000042081001041041100)]⟩⟩]

private theorem part6_ok : part6.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part7 : List (ℕ × Certificate) := [
  ⟨5610, ⟨.marked 12, [.marked 12, .marked 13, .star (WeightedStarData.ticket 0x421010810c30c10810c1200)]⟩⟩]

private theorem part7_ok : part7.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part8 : List (ℕ × Certificate) := [
  ⟨5612, ⟨.marked 10, [.marked 10, .marked 0, .star (WeightedStarData.ticket 0x1041082081041082001081180)]⟩⟩]

private theorem part8_ok : part8.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part9 : List (ℕ × Certificate) := [
  ⟨5614, ⟨.marked 11, [.marked 11, .marked 14, .star (WeightedStarData.ticket 0x1082042043042041080080180)]⟩⟩]

private theorem part9_ok : part9.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part10 : List (ℕ × Certificate) := [
  ⟨5622, ⟨.marked 2, [.marked 2, .marked 10, .star (WeightedStarData.ticket 0x1041041041042001040041100)]⟩⟩]

private theorem part10_ok : part10.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part11 : List (ℕ × Certificate) := [
  ⟨5626, ⟨.star (WeightedStarData.ticket 0x2002001041042042042040100), [.marked 0, .star (WeightedStarData.ticket 0x20820c10c2043081041080200), .star (WeightedStarData.ticket 0x30810411050440410c3102280), .star (WeightedStarData.ticket 0x30840031030420c1041081280), .star (WeightedStarData.ticket 0x10430010c20410010c1082180)]⟩⟩]

private theorem part11_ok : part11.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part12 : List (ℕ × Certificate) := [
  ⟨5628, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x2041081043042042040081180)]⟩⟩]

private theorem part12_ok : part12.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part13 : List (ℕ × Certificate) := [
  ⟨5662, ⟨.marked 5, [.marked 5, .marked 0, .star (WeightedStarData.ticket 0x400820420810410810c1180)]⟩⟩]

private theorem part13_ok : part13.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part14 : List (ℕ × Certificate) := [
  ⟨5686, ⟨.star (WeightedStarData.ticket 0x2041002041000042042042100), [.marked 0, .star (WeightedStarData.ticket 0x30461850830840c3101043380)]⟩⟩]

private theorem part14_ok : part14.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part15 : List (ℕ × Certificate) := [
  ⟨5691, ⟨.marked 3, [.marked 3, .star (WeightedStarData.ticket 0x1041041041040081041040100)]⟩⟩]

private theorem part15_ok : part15.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

def rows9 : List (ℕ × Certificate) :=
  part0 ++ part1 ++ part2 ++ part3 ++ part4 ++ part5 ++ part6 ++ part7 ++ part8 ++ part9 ++ part10 ++ part11 ++ part12 ++ part13 ++ part14 ++ part15

theorem rows9_checked : rows9.all (fun w => test w.1 w.2) = true := by
  simp only [rows9, List.all_append, part0_ok, part1_ok, part2_ok, part3_ok, part4_ok, part5_ok, part6_ok, part7_ok, part8_ok, part9_ok, part10_ok, part11_ok, part12_ok, part13_ok, part14_ok, part15_ok, Bool.and_true]

end Levine.RankFourLocal
