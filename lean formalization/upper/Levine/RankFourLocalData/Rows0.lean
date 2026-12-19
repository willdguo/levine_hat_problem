import Levine.RankFourLocalTest
import Levine.WeightedStarData
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourLocal
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Separate kernel checks keep reduction memory bounded.
private def part0 : List (ℕ × Certificate) := [
  ⟨526, ⟨.marked 10, [.marked 10, .marked 0, .star (WeightedStarData.ticket 0x20410440421040410440c2280)]⟩⟩]

private theorem part0_ok : part0.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part1 : List (ℕ × Certificate) := [
  ⟨995, ⟨.star (WeightedStarData.ticket 0x10810c2043043043080101200), [.marked 0, .star (WeightedStarData.ticket 0x10810c2043043043080101200)]⟩⟩]

private theorem part1_ok : part1.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part2 : List (ℕ × Certificate) := [
  ⟨1096, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x2081002041041040041100)]⟩⟩]

private theorem part2_ok : part2.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part3 : List (ℕ × Certificate) := [
  ⟨1111, ⟨.marked 5, [.marked 5, .marked 0, .star (WeightedStarData.ticket 0x2041042082042042002001180)]⟩⟩]

private theorem part3_ok : part3.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part4 : List (ℕ × Certificate) := [
  ⟨1124, ⟨.marked 10, [.marked 10, .marked 0, .star (WeightedStarData.ticket 0x41081042082040042082180)]⟩⟩]

private theorem part4_ok : part4.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part5 : List (ℕ × Certificate) := [
  ⟨1156, ⟨.marked 5, [.marked 5, .star (WeightedStarData.ticket 0x1082041081001081082041180)]⟩⟩]

private theorem part5_ok : part5.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part6 : List (ℕ × Certificate) := [
  ⟨1590, ⟨.marked 12, [.marked 12, .marked 0, .star (WeightedStarData.ticket 0x81081002043043041081180)]⟩⟩]

private theorem part6_ok : part6.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part7 : List (ℕ × Certificate) := [
  ⟨1646, ⟨.marked 9, [.marked 9, .marked 0, .star (WeightedStarData.ticket 0x2103143041104041085082300)]⟩⟩]

private theorem part7_ok : part7.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part8 : List (ℕ × Certificate) := [
  ⟨1656, ⟨.marked 5, [.marked 5, .star (WeightedStarData.ticket 0x31421031410420420c2045300)]⟩⟩]

private theorem part8_ok : part8.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part9 : List (ℕ × Certificate) := [
  ⟨1673, ⟨.marked 5, [.marked 5, .marked 7, .star (WeightedStarData.ticket 0x1001041041002041001041100)]⟩⟩]

private theorem part9_ok : part9.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part10 : List (ℕ × Certificate) := [
  ⟨1674, ⟨.marked 12, [.marked 12, .marked 0, .star (WeightedStarData.ticket 0x1042082041041041081001180)]⟩⟩]

private theorem part10_ok : part10.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part11 : List (ℕ × Certificate) := [
  ⟨1675, ⟨.marked 12, [.marked 12, .marked 0, .star (WeightedStarData.ticket 0x1000041081041040041041100)]⟩⟩]

private theorem part11_ok : part11.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part12 : List (ℕ × Certificate) := [
  ⟨1731, ⟨.star (WeightedStarData.ticket 0x20010410810830430400c1180), [.marked 0, .star (WeightedStarData.ticket 0x20010410810830430400c1180)]⟩⟩]

private theorem part12_ok : part12.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part13 : List (ℕ × Certificate) := [
  ⟨1736, ⟨.star (WeightedStarData.ticket 0x1041042041002042040001100), [.marked 0, .star (WeightedStarData.ticket 0x1041042041002042040001100)]⟩⟩]

private theorem part13_ok : part13.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part14 : List (ℕ × Certificate) := [
  ⟨1762, ⟨.marked 5, [.marked 5, .star (WeightedStarData.ticket 0x1041001041001042041041100), .star (WeightedStarData.ticket 0x20c3081186042082145084380), .star (WeightedStarData.ticket 0x41041041001041040040100)]⟩⟩]

private theorem part14_ok : part14.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

private def part15 : List (ℕ × Certificate) := [
  ⟨1776, ⟨.marked 6, [.marked 6, .marked 0, .star (WeightedStarData.ticket 0x1001041041001041001041100)]⟩⟩]

private theorem part15_ok : part15.all (fun w => test w.1 w.2) = true := by
  kernel_check_true

def rows0 : List (ℕ × Certificate) :=
  part0 ++ part1 ++ part2 ++ part3 ++ part4 ++ part5 ++ part6 ++ part7 ++ part8 ++ part9 ++ part10 ++ part11 ++ part12 ++ part13 ++ part14 ++ part15

theorem rows0_checked : rows0.all (fun w => test w.1 w.2) = true := by
  simp only [rows0, List.all_append, part0_ok, part1_ok, part2_ok, part3_ok, part4_ok, part5_ok, part6_ok, part7_ok, part8_ok, part9_ok, part10_ok, part11_ok, part12_ok, part13_ok, part14_ok, part15_ok, Bool.and_true]

end Levine.RankFourLocal
