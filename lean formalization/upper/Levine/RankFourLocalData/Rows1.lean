import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Separate kernel checks keep reduction memory bounded.
private def part0 : List (ℕ × Certificate) := [
  ⟨1781, ⟨.star (WeightedStarData.ticket 0x1042042083001083040042180), [.marked 0, .star (WeightedStarData.ticket 0x1042042083001083040042180), .star (WeightedStarData.ticket 0x1001041042041001040001100), .star (WeightedStarData.ticket 0x10c4041084084044080041280), .star (WeightedStarData.ticket 0x10420410800420c2040041180)]⟩⟩]

private theorem part0_ok : part0.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part1 : List (ℕ × Certificate) := [
  ⟨1791, ⟨.marked 6, [.marked 6, .marked 0, .star (WeightedStarData.ticket 0x1000042001041040082041100)]⟩⟩]

private theorem part1_ok : part1.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part2 : List (ℕ × Certificate) := [
  ⟨1798, ⟨.star (WeightedStarData.ticket 0x2040002041041042040002100), [.marked 0, .star (WeightedStarData.ticket 0x2040002041041042040002100), .star (WeightedStarData.ticket 0x30820810460431441400c5380)]⟩⟩]

private theorem part2_ok : part2.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part3 : List (ℕ × Certificate) := [
  ⟨1834, ⟨.marked 5, [.marked 5, .marked 0, .star (WeightedStarData.ticket 0x30c3041101104084041100280)]⟩⟩]

private theorem part3_ok : part3.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part4 : List (ℕ × Certificate) := [
  ⟨1861, ⟨.marked 6, [.marked 6, .marked 7, .star (WeightedStarData.ticket 0x1041082002041042042081180)]⟩⟩]

private theorem part4_ok : part4.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part5 : List (ℕ × Certificate) := [
  ⟨1871, ⟨.star (WeightedStarData.ticket 0x1001080042041042080001100), [.marked 0, .star (WeightedStarData.ticket 0x1001080042041042080001100)]⟩⟩]

private theorem part5_ok : part5.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part6 : List (ℕ × Certificate) := [
  ⟨1874, ⟨.marked 12, [.marked 12, .marked 0, .star (WeightedStarData.ticket 0xc1041002082082042002180)]⟩⟩]

private theorem part6_ok : part6.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part7 : List (ℕ × Certificate) := [
  ⟨1893, ⟨.star (WeightedStarData.ticket 0x2001041042002042040040100), [.marked 0, .star (WeightedStarData.ticket 0x2001041042002042040040100), .star (WeightedStarData.ticket 0x2001041041041002040040100)]⟩⟩]

private theorem part7_ok : part7.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part8 : List (ℕ × Certificate) := [
  ⟨1894, ⟨.star (WeightedStarData.ticket 0x2041041041002041040080100), [.marked 0, .star (WeightedStarData.ticket 0x2041041041002041040080100), .star (WeightedStarData.ticket 0x1041041081080041000001100)]⟩⟩]

private theorem part8_ok : part8.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part9 : List (ℕ × Certificate) := [
  ⟨1897, ⟨.star (WeightedStarData.ticket 0x40830410410440c3080042200), [.marked 0, .star (WeightedStarData.ticket 0x40830410410440c3080042200), .star (WeightedStarData.ticket 0x10c40850810851410c0042300), .star (WeightedStarData.ticket 0x2082042082042002040000180), .star (WeightedStarData.ticket 0x50c40810850411410c0082300), .star (WeightedStarData.ticket 0x1000001081001041040042100)]⟩⟩]

private theorem part9_ok : part9.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part10 : List (ℕ × Certificate) := [
  ⟨1910, ⟨.marked 9, [.marked 9, .marked 11, .star (WeightedStarData.ticket 0x1042083000082081043001180), .star (WeightedStarData.ticket 0x1001081002002040041041100), .star (WeightedStarData.ticket 0x1041041041001041041040100)]⟩⟩]

private theorem part10_ok : part10.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part11 : List (ℕ × Certificate) := [
  ⟨1940, ⟨.star (WeightedStarData.ticket 0x2081041040002042040040100), [.marked 0, .star (WeightedStarData.ticket 0x2081041040002042040040100), .star (WeightedStarData.ticket 0x2001041042000042040040100)]⟩⟩]

private theorem part11_ok : part11.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part12 : List (ℕ × Certificate) := [
  ⟨1946, ⟨.marked 11, [.marked 11, .marked 0, .star (WeightedStarData.ticket 0x1081001000042040042041100)]⟩⟩]

private theorem part12_ok : part12.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part13 : List (ℕ × Certificate) := [
  ⟨1950, ⟨.marked 12, [.marked 12, .marked 0, .star (WeightedStarData.ticket 0x2001041041041041041000100)]⟩⟩]

private theorem part13_ok : part13.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part14 : List (ℕ × Certificate) := [
  ⟨1989, ⟨.marked 0, [.marked 0, .star (WeightedStarData.ticket 0x10810c20430c20c0083041200), .star (WeightedStarData.ticket 0x10830c20430420c0040042200), .star (WeightedStarData.ticket 0x1000042041001080040041100), .star (WeightedStarData.ticket 0x1042001041080040041100), .star (WeightedStarData.ticket 0x1041041002041000041001100), .star (WeightedStarData.ticket 0x1000042041001000042041100), .star (WeightedStarData.ticket 0x1042001041000042041100)]⟩⟩]

private theorem part14_ok : part14.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part15 : List (ℕ × Certificate) := [
  ⟨2142, ⟨.marked 5, [.marked 5, .marked 0, .star (WeightedStarData.ticket 0x2044042083044042042103280), .star (WeightedStarData.ticket 0x41001000041042041041100)]⟩⟩]

private theorem part15_ok : part15.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

def rows1 : List (ℕ × Certificate) :=
  part0 ++ part1 ++ part2 ++ part3 ++ part4 ++ part5 ++ part6 ++ part7 ++ part8 ++ part9 ++ part10 ++ part11 ++ part12 ++ part13 ++ part14 ++ part15

theorem rows1_checked : rows1.all (fun w => test w.1 w.2) = true := by
  simp only [rows1, List.all_append, part0_ok, part1_ok, part2_ok, part3_ok, part4_ok, part5_ok, part6_ok, part7_ok, part8_ok, part9_ok, part10_ok, part11_ok, part12_ok, part13_ok, part14_ok, part15_ok, Bool.and_true]

end Levine.RankFourLocal
