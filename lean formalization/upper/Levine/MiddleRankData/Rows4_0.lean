import Levine.MiddleRankTest
import Levine.Quotient.CensusBoolean

namespace Levine.MiddleRankCosts
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

-- Separate kernel checks keep reduction memory bounded.
private def part0 : List (ℕ × Receipt) := [
  ⟨169, ⟨54, [0, 16, 32, 48, 64, 128, 185, 192], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x10431031041841040c40c5402⟩]⟩⟩,
  ⟨171, ⟨54, [0, 16, 32, 48, 64, 128, 192, 241], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x30c32460c9306246246189784⟩]⟩⟩]

private theorem part0_ok : part0.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part1 : List (ℕ × Receipt) := [
  ⟨177, ⟨54, [0, 16, 32, 48, 64, 128, 182, 209], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x50050831872871061461c7603⟩]⟩⟩,
  ⟨184, ⟨54, [0, 16, 32, 48, 64, 146, 178, 210], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x50c71863062492460c8203784⟩]⟩⟩]

private theorem part1_ok : part1.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part2 : List (ℕ × Receipt) := [
  ⟨186, ⟨54, [0, 16, 32, 48, 64, 128, 185, 249], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x10420820c1083082042081201⟩]⟩⟩,
  ⟨201, ⟨54, [0, 16, 32, 48, 64, 128, 192, 254], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2043083081083082042040201⟩]⟩⟩]

private theorem part2_ok : part2.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part3 : List (ℕ × Receipt) := [
  ⟨259, ⟨54, [0, 16, 32, 48, 64, 80, 128, 246], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x50c31831441431440c4080402⟩]⟩⟩,
  ⟨269, ⟨54, [0, 16, 32, 48, 64, 80, 164, 213], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x60cc3033092493063060c3905⟩]⟩⟩]

private theorem part3_ok : part3.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part4 : List (ℕ × Receipt) := [
  ⟨278, ⟨54, [0, 16, 32, 48, 64, 80, 154, 164], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x10410810c20c10420c2082201⟩]⟩⟩,
  ⟨284, ⟨54, [0, 16, 32, 48, 64, 80, 177, 246], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20410820c30800c2042042201⟩]⟩⟩]

private theorem part4_ok : part4.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part5 : List (ℕ × Receipt) := [
  ⟨289, ⟨54, [0, 16, 32, 48, 64, 113, 128, 185], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x3083003081082082082000201⟩]⟩⟩,
  ⟨295, ⟨54, [0, 16, 32, 48, 64, 113, 154, 192], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x40420440c21460c41440c6402⟩]⟩⟩]

private theorem part5_ok : part5.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part6 : List (ℕ × Receipt) := [
  ⟨326, ⟨54, [0, 16, 32, 48, 64, 121, 128, 177], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1144144145148146106108603⟩]⟩⟩,
  ⟨327, ⟨54, [0, 16, 32, 48, 64, 121, 128, 182], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x21031031030c40840c40c5402⟩]⟩⟩]

private theorem part6_ok : part6.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part7 : List (ℕ × Receipt) := [
  ⟨388, ⟨54, [0, 16, 32, 48, 64, 80, 236], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x6007088206146147146140603⟩]⟩⟩,
  ⟨404, ⟨54, [0, 16, 32, 48, 64, 80, 128, 182], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20010830c2042082042082201⟩]⟩⟩]

private theorem part7_ok : part7.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part8 : List (ℕ × Receipt) := [
  ⟨418, ⟨54, [0, 16, 32, 48, 64, 80, 178], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x2000082082082082082082201⟩]⟩⟩,
  ⟨430, ⟨54, [0, 16, 32, 48, 64, 80, 196, 250], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20c2042082082082082040201⟩]⟩⟩]

private theorem part8_ok : part8.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part9 : List (ℕ × Receipt) := [
  ⟨522, ⟨54, [0, 16, 32, 48, 64, 108, 128, 185, 236], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20820410c3082082042002201⟩]⟩⟩,
  ⟨523, ⟨54, [0, 16, 32, 48, 64, 108, 153, 160, 214], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x1042082081041041042002181⟩]⟩⟩]

private theorem part9_ok : part9.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part10 : List (ℕ × Receipt) := [
  ⟨527, ⟨54, [0, 16, 32, 48, 64, 108, 145, 186, 214], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x20020820810430820c2042201⟩]⟩⟩,
  ⟨625, ⟨54, [0, 16, 32, 48, 64, 80, 128, 160, 250], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x41082082082082082043201⟩]⟩⟩]

private theorem part10_ok : part10.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

private def part11 : List (ℕ × Receipt) := [
  ⟨629, ⟨54, [0, 16, 32, 48, 64, 80, 128, 192, 241], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x10810820420c2082082002201⟩]⟩⟩,
  ⟨641, ⟨54, [0, 16, 32, 48, 64, 80, 150, 160, 236], 0, 16, [⟨7, 16, WeightedStarData.ticket 0x820420820420820c2082201⟩]⟩⟩]

private theorem part11_ok : part11.all (fun w => test 4 w.1 w.2) = true := by
  kernel_check_true

def rows4_0 : List (ℕ × Receipt) :=
  part0 ++ part1 ++ part2 ++ part3 ++ part4 ++ part5 ++ part6 ++ part7 ++ part8 ++ part9 ++ part10 ++ part11

theorem rows4_0_checked : rows4_0.all (fun w => test 4 w.1 w.2) = true := by
  simp only [rows4_0, List.all_append, part0_ok, part1_ok, part2_ok, part3_ok, part4_ok, part5_ok, part6_ok, part7_ok, part8_ok, part9_ok, part10_ok, part11_ok, Bool.and_true]

end Levine.MiddleRankCosts
