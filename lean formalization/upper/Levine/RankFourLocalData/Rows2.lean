import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Separate kernel checks keep reduction memory bounded.
private def part0 : List (ℕ × Certificate) := [
  ⟨3121, ⟨.marked 5, [.marked 5, .marked 0, .star (WeightedStarData.ticket 0x2042043043042081043002200)]⟩⟩]

private theorem part0_ok : part0.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part1 : List (ℕ × Certificate) := [
  ⟨3126, ⟨.marked 3, [.marked 3, .marked 0, .star (WeightedStarData.ticket 0x1001001041040042041002100)]⟩⟩]

private theorem part1_ok : part1.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part2 : List (ℕ × Certificate) := [
  ⟨3165, ⟨.marked 5, [.marked 5, .marked 3, .star (WeightedStarData.ticket 0x1081041042041041001000100)]⟩⟩]

private theorem part2_ok : part2.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part3 : List (ℕ × Certificate) := [
  ⟨3205, ⟨.marked 7, [.marked 7, .marked 6, .star (WeightedStarData.ticket 0x1081041042041041001000100)]⟩⟩]

private theorem part3_ok : part3.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part4 : List (ℕ × Certificate) := [
  ⟨3238, ⟨.marked 2, [.marked 2, .marked 0, .star (WeightedStarData.ticket 0x10410410430440c31030c4280)]⟩⟩]

private theorem part4_ok : part4.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part5 : List (ℕ × Certificate) := [
  ⟨3239, ⟨.star (WeightedStarData.ticket 0x1041041040002081041041100), [.marked 5, .marked 0, .star (WeightedStarData.ticket 0x1041041040002081041041100)]⟩⟩]

private theorem part5_ok : part5.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part6 : List (ℕ × Certificate) := [
  ⟨3264, ⟨.marked 5, [.marked 5, .marked 0, .star (WeightedStarData.ticket 0x30c20830c1041083144040280), .star (WeightedStarData.ticket 0x1041041041042080080100)]⟩⟩]

private theorem part6_ok : part6.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part7 : List (ℕ × Certificate) := [
  ⟨3306, ⟨.marked 5, [.marked 5, .marked 3, .star (WeightedStarData.ticket 0x1081082082080082002040180)]⟩⟩]

private theorem part7_ok : part7.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part8 : List (ℕ × Certificate) := [
  ⟨3318, ⟨.marked 10, [.marked 10, .star (WeightedStarData.ticket 0x2042041082042001041041180)]⟩⟩]

private theorem part8_ok : part8.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part9 : List (ℕ × Certificate) := [
  ⟨3366, ⟨.marked 3, [.marked 3, .marked 0, .star (WeightedStarData.ticket 0x10400c10420c2081081040180)]⟩⟩]

private theorem part9_ok : part9.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part10 : List (ℕ × Certificate) := [
  ⟨3451, ⟨.marked 3, [.marked 3, .marked 0, .star (WeightedStarData.ticket 0x30c20460851840c6041103380), .star (WeightedStarData.ticket 0x30c20460850440c6181103380)]⟩⟩]

private theorem part10_ok : part10.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part11 : List (ℕ × Certificate) := [
  ⟨3471, ⟨.marked 6, [.marked 6, .marked 0, .star (WeightedStarData.ticket 0x1001040042081041001041100)]⟩⟩]

private theorem part11_ok : part11.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part12 : List (ℕ × Certificate) := [
  ⟨3510, ⟨.marked 11, [.marked 11, .marked 0, .star (WeightedStarData.ticket 0x40041001042081042040100), .star (WeightedStarData.ticket 0x1040041000042082041040100), .star (WeightedStarData.ticket 0x42041001041001001042100)]⟩⟩]

private theorem part12_ok : part12.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part13 : List (ℕ × Certificate) := [
  ⟨3624, ⟨.marked 3, [.marked 3, .star (WeightedStarData.ticket 0x81001001041081041040100)]⟩⟩]

private theorem part13_ok : part13.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part14 : List (ℕ × Certificate) := [
  ⟨3680, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x2042000042083081041081180)]⟩⟩]

private theorem part14_ok : part14.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part15 : List (ℕ × Certificate) := [
  ⟨3682, ⟨.star (WeightedStarData.ticket 0x41041041002041041041100), [.marked 0, .star (WeightedStarData.ticket 0x41041041002041041041100)]⟩⟩]

private theorem part15_ok : part15.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

def rows2 : List (ℕ × Certificate) :=
  part0 ++ part1 ++ part2 ++ part3 ++ part4 ++ part5 ++ part6 ++ part7 ++ part8 ++ part9 ++ part10 ++ part11 ++ part12 ++ part13 ++ part14 ++ part15

theorem rows2_checked : rows2.all (fun w => test w.1 w.2) = true := by
  simp only [rows2, List.all_append, part0_ok, part1_ok, part2_ok, part3_ok, part4_ok, part5_ok, part6_ok, part7_ok, part8_ok, part9_ok, part10_ok, part11_ok, part12_ok, part13_ok, part14_ok, part15_ok, Bool.and_true]

end Levine.RankFourLocal
