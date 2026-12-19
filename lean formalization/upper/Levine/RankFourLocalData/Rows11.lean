import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Separate kernel checks keep reduction memory bounded.
private def part0 : List (ℕ × Certificate) := [
  ⟨5889, ⟨.star (WeightedStarData.ticket 0x1041041041042001041040100), [.marked 7, .star (WeightedStarData.ticket 0x1041041041042001041040100)]⟩⟩]

private theorem part0_ok : part0.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part1 : List (ℕ × Certificate) := [
  ⟨5909, ⟨.star (WeightedStarData.ticket 0x41040082042000042041100), [.marked 7, .marked 10, .star (WeightedStarData.ticket 0x40820411011050440410c2280), .star (WeightedStarData.ticket 0x41040082042000042041100)]⟩⟩]

private theorem part1_ok : part1.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part2 : List (ℕ × Certificate) := [
  ⟨5911, ⟨.star (WeightedStarData.ticket 0x1041041041042042042040100), [.marked 7, .marked 3, .star (WeightedStarData.ticket 0x41041001042041041040100)]⟩⟩]

private theorem part2_ok : part2.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part3 : List (ℕ × Certificate) := [
  ⟨5917, ⟨.marked 9, [.marked 9, .star (WeightedStarData.ticket 0x1081040042001040041040100)]⟩⟩]

private theorem part3_ok : part3.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part4 : List (ℕ × Certificate) := [
  ⟨5920, ⟨.marked 5, [.marked 5, .marked 13, .star (WeightedStarData.ticket 0x2082041082042041082180)]⟩⟩]

private theorem part4_ok : part4.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part5 : List (ℕ × Certificate) := [
  ⟨5923, ⟨.marked 3, [.marked 3, .star (WeightedStarData.ticket 0x1042041001041041042100)]⟩⟩]

private theorem part5_ok : part5.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part6 : List (ℕ × Certificate) := [
  ⟨5924, ⟨.star (WeightedStarData.ticket 0x82001082042041083041180), [.marked 3, .star (WeightedStarData.ticket 0x82001082042041083041180), .star (WeightedStarData.ticket 0x41041040041081041002100)]⟩⟩]

private theorem part6_ok : part6.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part7 : List (ℕ × Certificate) := [
  ⟨5926, ⟨.star (WeightedStarData.ticket 0x10830c1042043081044081200), [.marked 3, .star (WeightedStarData.ticket 0x10830c1042043081044081200), .star (WeightedStarData.ticket 0x1041041041041042001100)]⟩⟩]

private theorem part7_ok : part7.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part8 : List (ℕ × Certificate) := [
  ⟨5929, ⟨.marked 15, [.marked 15, .star (WeightedStarData.ticket 0x1002041001081041040001100), .star (WeightedStarData.ticket 0x2080042002082080082041180)]⟩⟩]

private theorem part8_ok : part8.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part9 : List (ℕ × Certificate) := [
  ⟨5935, ⟨.marked 1, [.marked 1, .star (WeightedStarData.ticket 0x2041042041040040081100)]⟩⟩]

private theorem part9_ok : part9.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part10 : List (ℕ × Certificate) := [
  ⟨5941, ⟨.marked 9, [.marked 9, .marked 1, .star (WeightedStarData.ticket 0x81041081001000041041100)]⟩⟩]

private theorem part10_ok : part10.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part11 : List (ℕ × Certificate) := [
  ⟨5947, ⟨.marked 5, [.marked 5, .marked 6, .star (WeightedStarData.ticket 0x1082081042043002040080180)]⟩⟩]

private theorem part11_ok : part11.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

def rows11 : List (ℕ × Certificate) :=
  part0 ++ part1 ++ part2 ++ part3 ++ part4 ++ part5 ++ part6 ++ part7 ++ part8 ++ part9 ++ part10 ++ part11

theorem rows11_checked : rows11.all (fun w => test w.1 w.2) = true := by
  simp only [rows11, List.all_append, part0_ok, part1_ok, part2_ok, part3_ok, part4_ok, part5_ok, part6_ok, part7_ok, part8_ok, part9_ok, part10_ok, part11_ok, Bool.and_true]

end Levine.RankFourLocal
