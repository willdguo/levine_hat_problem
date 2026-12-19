import Levine.MiddleRankTest
import Levine.Quotient.CensusBoolean

namespace Levine.MiddleRankCosts
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Separate kernel checks keep reduction memory bounded.
private def part0 : List (ℕ × Receipt) := [
  ⟨3851, ⟨54, [0, 16, 32, 48, 64, 98, 124, 185, 197, 224, 241], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1040081041042002082081181⟩]⟩⟩,
  ⟨3963, ⟨54, [0, 16, 32, 48, 64, 124, 128, 170, 214, 226], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2081041103083042082040201⟩]⟩⟩]

private theorem part0_ok : part0.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part1 : List (ℕ × Receipt) := [
  ⟨3964, ⟨54, [0, 16, 32, 48, 64, 124, 147, 160, 185, 241], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1041000041041001041040101⟩]⟩⟩,
  ⟨3976, ⟨54, [0, 16, 32, 48, 64, 124, 128, 170, 180, 226], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20c1082082083042082040201⟩]⟩⟩]

private theorem part1_ok : part1.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part2 : List (ℕ × Receipt) := [
  ⟨3993, ⟨54, [0, 16, 32, 48, 64, 124, 136, 162, 180, 226, 244], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1081040041041001041000101⟩]⟩⟩,
  ⟨4117, ⟨54, [0, 16, 32, 48, 64, 106, 124, 128, 145, 214, 226], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2082041081041081041041181⟩]⟩⟩]

private theorem part2_ok : part2.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part3 : List (ℕ × Receipt) := [
  ⟨4120, ⟨54, [], 0, 0, [⟨7, 16, WeightedStarData.ticket 0x7182145105084143083105483⟩, ⟨8, 32, WeightedStarData.ticket 0x1081081041042002002040100⟩]⟩⟩,
  ⟨4122, ⟨54, [0, 16, 32, 48, 64, 128, 170, 200, 214, 234, 252], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x41041040041001041041101⟩]⟩⟩]

private theorem part3_ok : part3.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part4 : List (ℕ × Receipt) := [
  ⟨4128, ⟨54, [0, 16, 32, 48, 96, 147, 160, 177, 200, 214, 234], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x81081041081081041082181⟩]⟩⟩,
  ⟨4424, ⟨54, [0, 16, 32, 64, 80, 124, 128, 153, 185, 208], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1041041001001041041001101⟩]⟩⟩]

private theorem part4_ok : part4.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part5 : List (ℕ × Receipt) := [
  ⟨4428, ⟨54, [0, 16, 32, 64, 80, 124, 148, 179, 194, 243], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1042042041041083041041181⟩]⟩⟩,
  ⟨4439, ⟨54, [0, 16, 32, 64, 80, 124, 128, 144, 214, 241], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2081042041081001081041181⟩]⟩⟩]

private theorem part5_ok : part5.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part6 : List (ℕ × Receipt) := [
  ⟨4470, ⟨54, [0, 16, 32, 64, 108, 124, 128, 153, 160, 192, 245], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1041041001001041041001101⟩]⟩⟩,
  ⟨4487, ⟨54, [0, 16, 32, 64, 108, 124, 128, 160, 194, 243], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2041001041041083081042181⟩]⟩⟩]

private theorem part6_ok : part6.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part7 : List (ℕ × Receipt) := [
  ⟨4533, ⟨54, [0, 16, 32, 64, 96, 148, 180, 194, 248], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20020820c1083082042082201⟩]⟩⟩,
  ⟨4573, ⟨54, [0, 16, 32, 64, 121, 130, 179, 212], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x4004188184208006206108603⟩]⟩⟩]

private theorem part7_ok : part7.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part8 : List (ℕ × Receipt) := [
  ⟨4574, ⟨54, [0, 16, 32, 64, 121, 128, 144, 192], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20820420c1043043081082201⟩]⟩⟩,
  ⟨4599, ⟨54, [0, 16, 32, 64, 89, 96, 128, 144, 217, 248], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x10420820820820c1003083201⟩]⟩⟩]

private theorem part8_ok : part8.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part9 : List (ℕ × Receipt) := [
  ⟨4622, ⟨54, [0, 16, 32, 96, 112, 128, 177, 194, 232, 248], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1041082041041042042042181⟩]⟩⟩,
  ⟨4638, ⟨54, [0, 16, 32, 64, 96, 162, 180, 194, 212, 229], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2082041082002041041041181⟩]⟩⟩]

private theorem part9_ok : part9.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part10 : List (ℕ × Receipt) := [
  ⟨4668, ⟨54, [0, 16, 32, 64, 113, 144, 162, 188, 192], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20020021020020c20c2042201⟩]⟩⟩,
  ⟨4733, ⟨54, [0, 16, 32, 80, 112, 128, 167, 194, 232, 248], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1001042082042040002082181⟩]⟩⟩]

private theorem part10_ok : part10.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part11 : List (ℕ × Receipt) := [
  ⟨4878, ⟨54, [], 0, 0, [⟨7, 16, WeightedStarData.ticket 0x30c51031440c41441040c3402⟩, ⟨8, 32, WeightedStarData.ticket 0x1041081041001042042001100⟩]⟩⟩,
  ⟨5033, ⟨54, [0, 16, 32, 48, 64, 130, 148, 160, 190, 194, 212], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x10c2082080083083083082282⟩]⟩⟩]

private theorem part11_ok : part11.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

def rows4_5 : List (ℕ × Receipt) :=
  part0 ++ part1 ++ part2 ++ part3 ++ part4 ++ part5 ++ part6 ++ part7 ++ part8 ++ part9 ++ part10 ++ part11

theorem rows4_5_checked : rows4_5.all (fun w => test 4 w.1 w.2) = true := by
  simp only [rows4_5, List.all_append, part0_ok, part1_ok, part2_ok, part3_ok, part4_ok, part5_ok, part6_ok, part7_ok, part8_ok, part9_ok, part10_ok, part11_ok, Bool.and_true]

end Levine.MiddleRankCosts
