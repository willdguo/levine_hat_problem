import Levine.ChartWalshPieces.R6K251Rates1
import Levine.PolarBatchData

namespace Levine.ChartWalshPrice.Orbits6_251.Image2

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 262144
set_option Elab.async false

open LocalDoubleCut.Polar.Batch

private def fill := widen 10 3 0

private def blocks := masks 10 3 [
  0x3a20392038201720112010200b200a2]

private def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x16400f10188026403f10264027103e4, fill 0x50285001528028282801282805010528⟩,
  ⟨fill 0x1880188025202880264028803e40308, fill 0x5280528036222a8028282a8005280780⟩,
  ⟨fill 0x25200520280015202880152030800d2, fill 0x3622662255004e222a804e2207806322⟩,
  ⟨fill 0x280000000000052000000520000, fill 0x5500000000006622000066220000⟩], [
  ⟨0, 1, fill 0x1b33500255000a7728020a2205020332⟩,
  ⟨0, 2, fill 0x528000001e022a8028022a8005020780⟩,
  ⟨0, 3, fill 0x5002000000000000000000000000⟩,
  ⟨1, 2, fill 0x50285500528028280a25282803350528⟩,
  ⟨1, 3, fill 0x1e05000000002a80000007800000⟩,
  ⟨2, 3, fill 0x5280000000002828000005280000⟩]⟩

private theorem noGraph : casesByBlock.test 6 251 3 blocks = true := by kernel_check_true

private def impossible (a b : ℕ) := decide (a < 8) && (lane 10 a blocks == b)

private theorem impossible_ok : Pivot.Spaces.Safe 6 251 impossible :=
  LocalDoubleCut.Polar.Batch.safe patterns6 casesByBlock noGraph

private def guard := Pivot.Spaces.alternate impossible Rates1.signed

private theorem guard_ok : Pivot.Spaces.Safe 6 251 guard :=
  Pivot.Spaces.Safe.alternate impossible_ok Rates1.signed_ok

private def scheme : Scheme 6 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩

private theorem sv : scheme.valid 6 2 = true := by kernel_check_true
private theorem basis_ok : Symmetry.readsBasis 6 scheme = true := by kernel_check_true

private def address : ℕ → ℕ := fun j => readGuide #[0x80000000000000000000000000000000000000021000000060000000400000000000000010000000000000000000000020000000000000000000000250000001f0000000e0000000c0000000a00000000000000190000100100000000] (j % 26)

private theorem region6_0 :
    Symmetry.checked 6 scheme guard address 6 0 0x700000000874d86 = true := by kernel_check_true

private def seeds : ℕ := 0x700000000874d86
private theorem guarded : Symmetry.Sealed 6 251 scheme seeds :=
  Symmetry.seal_guard patterns6 guard_ok region6_0

private def cash0 : ℕ := 0x8000000000000001

private theorem earned0 :
    Symmetry.earned rotation6 scheme (pool.extend plan 2) [0, 9] cash0 = true :=
  by kernel_check_true

private theorem seal0 : Symmetry.Sealed 6 251 scheme cash0 :=
  Symmetry.seal_price (rot:=rotation6) rotation6_ok patterns6 sv basis_ok (reject 2) earned0

private def move0 : Symmetry.Lift 6 6 := ⟨⟨[0, 3, 0, 1, 0, 2, 3, 0, 1, 2, 3, 1, 2], [(9, 3), (8, 9), (9, 8), (7, 8), (8, 7), (6, 9), (6, 7), (6, 5), (6, 4), (6, 3), (6, 0), (5, 4), (4, 5), (5, 4), (2, 0), (1, 0), (0, 3)]⟩, [(5, 4), (5, 2), (4, 5), (4, 3), (4, 2), (3, 4), (3, 2), (1, 0), (0, 2), (0, 1), (1, 0)], []⟩
private def move1 : Symmetry.Lift 6 6 := ⟨⟨[1, 0, 2, 1, 3, 1, 2, 3, 1, 0, 3, 1, 3, 0], [(8, 9), (8, 7), (8, 3), (6, 9), (6, 7), (6, 0), (5, 6), (5, 4), (6, 5), (4, 6), (6, 4), (2, 3), (2, 0), (1, 2), (1, 0)]⟩, [(5, 4), (5, 2), (3, 4), (3, 2), (2, 0), (0, 2), (0, 1), (1, 0)], []⟩
private def move2 : Symmetry.Lift 6 6 := ⟨⟨[0, 3, 0], [(6, 5), (5, 6), (6, 5), (4, 9), (4, 7), (4, 6), (4, 5), (4, 0), (1, 0)]⟩, [(5, 0), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)], []⟩

private def steps : List (Symmetry.Lift 6 6) := [move0, move1, move2]

private theorem validSteps : steps.all (Symmetry.Lift.valid 251 scheme) = true :=
  by kernel_check_true

private def start := (seeds ||| cash0)

private theorem initial : Symmetry.Sealed 6 251 scheme start :=
  (Symmetry.join guarded seal0)

private theorem coverage : Symmetry.complete start steps = true := by kernel_check_true

theorem passed : Star.Redirect 6 251 (pool.extend plan 2) 2 :=
  Symmetry.redirect patterns6 sv initial validSteps coverage

end Levine.ChartWalshPrice.Orbits6_251.Image2
