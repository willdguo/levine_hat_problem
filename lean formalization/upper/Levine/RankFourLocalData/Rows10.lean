import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Separate kernel checks keep reduction memory bounded.
private def part0 : List (ℕ × Certificate) := [
  ⟨5693, ⟨.marked 13, [.marked 13, .marked 0, .star (WeightedStarData.ticket 0x30430420830c20810400c1200)]⟩⟩]

private theorem part0_ok : part0.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part1 : List (ℕ × Certificate) := [
  ⟨5701, ⟨.marked 9, [.marked 9, .star (WeightedStarData.ticket 0x41001002041041041041100)]⟩⟩]

private theorem part1_ok : part1.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part2 : List (ℕ × Certificate) := [
  ⟨5792, ⟨.star (WeightedStarData.ticket 0x1081041040041042041001100), [.marked 5, .star (WeightedStarData.ticket 0x31020430c1041104101042280), .star (WeightedStarData.ticket 0x1081041040041042041001100), .star (WeightedStarData.ticket 0x30c2041104102043044081280)]⟩⟩]

private theorem part2_ok : part2.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part3 : List (ℕ × Certificate) := [
  ⟨5800, ⟨.star (WeightedStarData.ticket 0x2041040082041042041001100), [.marked 0, .star (WeightedStarData.ticket 0x20410c00c2082041042040180), .star (WeightedStarData.ticket 0x1041080082040041041040100), .star (WeightedStarData.ticket 0x1040041040041042041040100)]⟩⟩]

private theorem part3_ok : part3.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part4 : List (ℕ × Certificate) := [
  ⟨5805, ⟨.star (WeightedStarData.ticket 0x30c20451420431420450c2300), [.marked 0, .star (WeightedStarData.ticket 0x42001001041041082080100), .star (WeightedStarData.ticket 0x1040041000002041042081100), .star (WeightedStarData.ticket 0x42041041002041041001100), .star (WeightedStarData.ticket 0x30c20451420431420450c2300), .star (WeightedStarData.ticket 0x41041041002041041040100), .star (WeightedStarData.ticket 0x40041081001041040082100)]⟩⟩]

private theorem part4_ok : part4.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part5 : List (ℕ × Certificate) := [
  ⟨5807, ⟨.marked 3, [.marked 3, .star (WeightedStarData.ticket 0x1041001041042041041000100)]⟩⟩]

private theorem part5_ok : part5.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part6 : List (ℕ × Certificate) := [
  ⟨5818, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x41041041002040081040100)]⟩⟩]

private theorem part6_ok : part6.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part7 : List (ℕ × Certificate) := [
  ⟨5820, ⟨.marked 3, [.marked 3, .marked 11, .star (WeightedStarData.ticket 0x1041001041041041041040100)]⟩⟩]

private theorem part7_ok : part7.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part8 : List (ℕ × Certificate) := [
  ⟨5821, ⟨.marked 12, [.marked 12, .star (WeightedStarData.ticket 0x41041041081041001001100)]⟩⟩]

private theorem part8_ok : part8.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part9 : List (ℕ × Certificate) := [
  ⟨5826, ⟨.marked 3, [.marked 3, .marked 10, .star (WeightedStarData.ticket 0x41082082002041081082180)]⟩⟩]

private theorem part9_ok : part9.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part10 : List (ℕ × Certificate) := [
  ⟨5830, ⟨.marked 10, [.marked 10, .star (WeightedStarData.ticket 0x1042081042040041001100)]⟩⟩]

private theorem part10_ok : part10.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part11 : List (ℕ × Certificate) := [
  ⟨5841, ⟨.marked 6, [.marked 6, .marked 0, .star (WeightedStarData.ticket 0x1082081040043042002081180), .star (WeightedStarData.ticket 0x1001081001080081002041100), .star (WeightedStarData.ticket 0x1041001041001041081040100)]⟩⟩]

private theorem part11_ok : part11.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part12 : List (ℕ × Certificate) := [
  ⟨5865, ⟨.marked 9, [.marked 9, .star (WeightedStarData.ticket 0x1040041041041041001041100)]⟩⟩]

private theorem part12_ok : part12.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part13 : List (ℕ × Certificate) := [
  ⟨5868, ⟨.star (WeightedStarData.ticket 0x30c20411020840c1043042200), [.marked 7, .marked 10, .star (WeightedStarData.ticket 0x1041001041082042000040100)]⟩⟩]

private theorem part13_ok : part13.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part14 : List (ℕ × Certificate) := [
  ⟨5885, ⟨.star (WeightedStarData.ticket 0x2081042082082002002001180), [.marked 7, .star (WeightedStarData.ticket 0x2081042082082002002001180)]⟩⟩]

private theorem part14_ok : part14.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part15 : List (ℕ × Certificate) := [
  ⟨5887, ⟨.star (WeightedStarData.ticket 0x1082002083083082001042180), [.marked 7, .star (WeightedStarData.ticket 0x2041042042082043000081180), .star (WeightedStarData.ticket 0x1103041104084041084081280)]⟩⟩]

private theorem part15_ok : part15.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

def rows10 : List (ℕ × Certificate) :=
  part0 ++ part1 ++ part2 ++ part3 ++ part4 ++ part5 ++ part6 ++ part7 ++ part8 ++ part9 ++ part10 ++ part11 ++ part12 ++ part13 ++ part14 ++ part15

theorem rows10_checked : rows10.all (fun w => test w.1 w.2) = true := by
  simp only [rows10, List.all_append, part0_ok, part1_ok, part2_ok, part3_ok, part4_ok, part5_ok, part6_ok, part7_ok, part8_ok, part9_ok, part10_ok, part11_ok, part12_ok, part13_ok, part14_ok, part15_ok, Bool.and_true]

end Levine.RankFourLocal
