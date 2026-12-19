import Levine.ChartWalshPieces.R6K251Rates1
import Levine.PolarBatchData

namespace Levine.ChartWalshPrice.Orbits6_251.Image1

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 262144
set_option Elab.async false

open LocalDoubleCut.Polar.Batch

private def fill := widen 10 4 0

private def blocks := masks 10 4 [
  0x3f103f103e103a10391038101f101e101910181017101610111010100b100a1]

private def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x52005202520052025200520052015201520052005201520152005200d20052, fill 0x66226622362266223622662266224e224e22662266224e224e22662263226622⟩,
  ⟨fill 0x188018801880164018801880264026402640264026402640264026403e403e4, fill 0x5280528052805028528052802828282828282828282828282828282805280528⟩,
  ⟨fill 0x280028002800188028002800180018001800180028802880288028803080308, fill 0x5500550055005280550055002d002d002d002d002a802a802a802a8007800780⟩], [
  ⟨0, 1, fill 0x5500550055005280550055002d002d002d002d002a802a802a802a8007800780⟩,
  ⟨0, 2, fill 0x5280528052805028528052802828282828282828282828282828282805280528⟩,
  ⟨1, 2, fill 0x4e564e561e534b321e064e0324770c720c27242222760a730a26222303360633⟩]⟩

private theorem noGraph : casesByBlock.test 6 251 4 blocks = true := by kernel_check_true

private def impossible (a b : ℕ) := decide (a < 16) && (lane 10 a blocks == b)

private theorem impossible_ok : Pivot.Spaces.Safe 6 251 impossible :=
  LocalDoubleCut.Polar.Batch.safe patterns6 casesByBlock noGraph

private def guard := Pivot.Spaces.alternate impossible Rates1.signed

private theorem guard_ok : Pivot.Spaces.Safe 6 251 guard :=
  Pivot.Spaces.Safe.alternate impossible_ok Rates1.signed_ok

private def scheme : Scheme 6 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩

private theorem sv : scheme.valid 6 1 = true := by kernel_check_true
private theorem basis_ok : Symmetry.readsBasis 6 scheme = true := by kernel_check_true

private def address : ℕ → ℕ := fun j => readGuide #[0x16000000140000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000010000000000000000000000031000000230000000e0000000c0000000a000000080000000000000000000000070000002f0000000600000004000000150000000300000000000000000000000200000000000000170000000000000807000008050000001c0000001a00000027000000000000000000000018] (j % 58)

private theorem region6_0 :
    Symmetry.checked 6 scheme guard address 6 0 0xc7000000cfcfcec8 = true := by kernel_check_true

private def seeds : ℕ := 0xc7000000cfcfcec8
private theorem guarded : Symmetry.Sealed 6 251 scheme seeds :=
  Symmetry.seal_guard patterns6 guard_ok region6_0

private def cash0 : ℕ := 0x801000000000117

private theorem earned0 :
    Symmetry.earned rotation6 scheme (pool.extend plan 1) [2, 8] cash0 = true :=
  by kernel_check_true

private theorem seal0 : Symmetry.Sealed 6 251 scheme cash0 :=
  Symmetry.seal_price (rot:=rotation6) rotation6_ok patterns6 sv basis_ok (reject 1) earned0

private def move0 : Symmetry.Lift 6 6 := ⟨⟨[0, 1, 3, 1, 0, 2, 1, 3, 1, 2], [(9, 8), (8, 9), (9, 8), (7, 9), (7, 8), (7, 3), (6, 5), (5, 6), (6, 5), (1, 2), (0, 3)]⟩, [(5, 4), (4, 5), (4, 3), (5, 4), (2, 1), (1, 2), (2, 1)], []⟩
private def move1 : Symmetry.Lift 6 6 := ⟨⟨[1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1], [(9, 8), (9, 7), (9, 3), (8, 7), (7, 8), (8, 7), (2, 3), (0, 3)]⟩, [(4, 3), (3, 5), (3, 4), (4, 3)], []⟩
private def move2 : Symmetry.Lift 6 6 := ⟨⟨[0, 1, 3, 1, 0], [(6, 5), (5, 6), (6, 5), (1, 2)]⟩, [(2, 1), (1, 2), (2, 1)], []⟩

private def steps : List (Symmetry.Lift 6 6) := [move0, move1, move2]

private theorem validSteps : steps.all (Symmetry.Lift.valid 251 scheme) = true :=
  by kernel_check_true

private def start := (seeds ||| cash0)

private theorem initial : Symmetry.Sealed 6 251 scheme start :=
  (Symmetry.join guarded seal0)

private theorem coverage : Symmetry.complete start steps = true := by kernel_check_true

theorem passed : Star.Redirect 6 251 (pool.extend plan 1) 1 :=
  Symmetry.redirect patterns6 sv initial validSteps coverage

end Levine.ChartWalshPrice.Orbits6_251.Image1
