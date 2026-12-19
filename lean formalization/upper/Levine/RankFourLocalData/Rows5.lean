import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Separate kernel checks keep reduction memory bounded.
private def part0 : List (ℕ × Certificate) := [
  ⟨4061, ⟨.marked 7, [.marked 7, .star (WeightedStarData.ticket 0x10440820420c51010810c4280)]⟩⟩]

private theorem part0_ok : part0.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part1 : List (ℕ × Certificate) := [
  ⟨4066, ⟨.marked 7, [.marked 7, .star (WeightedStarData.ticket 0x1001041040042041080041100)]⟩⟩]

private theorem part1_ok : part1.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part2 : List (ℕ × Certificate) := [
  ⟨4067, ⟨.marked 7, [.marked 7, .star (WeightedStarData.ticket 0x1001041041001040081041100)]⟩⟩]

private theorem part2_ok : part2.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part3 : List (ℕ × Certificate) := [
  ⟨4129, ⟨.marked 7, [.marked 7, .marked 0, .star (WeightedStarData.ticket 0x10c10c30410c3100080084280)]⟩⟩]

private theorem part3_ok : part3.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part4 : List (ℕ × Certificate) := [
  ⟨4135, ⟨.star (WeightedStarData.ticket 0x20810440830440c1081080200), [.marked 0, .star (WeightedStarData.ticket 0x2041041001040040040002100), .star (WeightedStarData.ticket 0x20810440830440c1081080200), .star (WeightedStarData.ticket 0x2081044083041040080083200)]⟩⟩]

private theorem part4_ok : part4.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part5 : List (ℕ × Certificate) := [
  ⟨4167, ⟨.star (WeightedStarData.ticket 0x30840c1144084041081042280), [.marked 0, .star (WeightedStarData.ticket 0x30840c1144084041081042280)]⟩⟩]

private theorem part5_ok : part5.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part6 : List (ℕ × Certificate) := [
  ⟨4265, ⟨.star (WeightedStarData.ticket 0x1041001002002002042041100), [.marked 9, .star (WeightedStarData.ticket 0x1041001002002002042041100)]⟩⟩]

private theorem part6_ok : part6.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part7 : List (ℕ × Certificate) := [
  ⟨4269, ⟨.marked 10, [.marked 10, .marked 2, .star (WeightedStarData.ticket 0x1001042041041041001040100)]⟩⟩]

private theorem part7_ok : part7.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part8 : List (ℕ × Certificate) := [
  ⟨4281, ⟨.marked 14, [.marked 14, .marked 0, .star (WeightedStarData.ticket 0x1081082042043042001041180), .star (WeightedStarData.ticket 0x31431041860810410860c3380)]⟩⟩]

private theorem part8_ok : part8.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part9 : List (ℕ × Certificate) := [
  ⟨4285, ⟨.star (WeightedStarData.ticket 0x1041081082002000040041100), [.marked 0, .star (WeightedStarData.ticket 0x1041081082002000040041100), .star (WeightedStarData.ticket 0x41081041042040000041100), .star (WeightedStarData.ticket 0x41042000042080040041100), .star (WeightedStarData.ticket 0x41042041002001001041100)]⟩⟩]

private theorem part9_ok : part9.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part10 : List (ℕ × Certificate) := [
  ⟨4377, ⟨.marked 8, [.marked 8, .star (WeightedStarData.ticket 0x1040041041081041001040100)]⟩⟩]

private theorem part10_ok : part10.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part11 : List (ℕ × Certificate) := [
  ⟨4396, ⟨.marked 2, [.marked 2, .marked 12, .star (WeightedStarData.ticket 0x2002082040083041042041180)]⟩⟩]

private theorem part11_ok : part11.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part12 : List (ℕ × Certificate) := [
  ⟨4418, ⟨.marked 10, [.marked 10, .marked 0, .star (WeightedStarData.ticket 0x1001042041041041001040100)]⟩⟩]

private theorem part12_ok : part12.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part13 : List (ℕ × Certificate) := [
  ⟨4447, ⟨.marked 11, [.marked 11, .marked 0, .star (WeightedStarData.ticket 0x1041041041041000040041100)]⟩⟩]

private theorem part13_ok : part13.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part14 : List (ℕ × Certificate) := [
  ⟨4520, ⟨.marked 4, [.marked 4, .marked 0, .star (WeightedStarData.ticket 0x41080041001041041041100)]⟩⟩]

private theorem part14_ok : part14.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part15 : List (ℕ × Certificate) := [
  ⟨4527, ⟨.marked 10, [.marked 10, .marked 11, .star (WeightedStarData.ticket 0x1001042041041041001040100)]⟩⟩]

private theorem part15_ok : part15.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

def rows5 : List (ℕ × Certificate) :=
  part0 ++ part1 ++ part2 ++ part3 ++ part4 ++ part5 ++ part6 ++ part7 ++ part8 ++ part9 ++ part10 ++ part11 ++ part12 ++ part13 ++ part14 ++ part15

theorem rows5_checked : rows5.all (fun w => test w.1 w.2) = true := by
  simp only [rows5, List.all_append, part0_ok, part1_ok, part2_ok, part3_ok, part4_ok, part5_ok, part6_ok, part7_ok, part8_ok, part9_ok, part10_ok, part11_ok, part12_ok, part13_ok, part14_ok, part15_ok, Bool.and_true]

end Levine.RankFourLocal
