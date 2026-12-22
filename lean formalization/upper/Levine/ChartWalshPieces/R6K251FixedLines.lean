import Levine.ChartWalshPieces.R6K251Rates1
import Levine.PolarBatchData
import Levine.FixedSpaces.Chart6_251Relabel

namespace Levine.ChartWalshPrice.Orbits6_251.Image4

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 262144
set_option Elab.async false

namespace Remainder

open LocalDoubleCut.Polar.Batch

private def fill := widen 10 4 0

private def blocks := masks 10 4 [
  0x3f403f403f403f403f403f403f403f403b403a4039403840134012400e40084]

private def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xf100f100f100f100f100f100f100f1025200f102520052015203f100d20271, fill 0x5001500150015001500150015001500136225001362266224e22280163220501⟩,
  ⟨fill 0x52005200520052005200520052005201880052018801880288005203080052, fill 0x6622662266226622662266226622662252806622528052802a80662207806622⟩,
  ⟨fill 0x188018801880188018801880188018802800188016401640264028803e40308, fill 0x52805280528052805280528052805280550052805028502828282a8005280780⟩,
  ⟨fill 0x1640164016401640164016401640164000002800000000000000264000003e4, fill 0x5028502850285028502850285028502800005500000000000000282800000528⟩], [
  ⟨0, 1, fill 0x55000000502850282828000005280000⟩,
  ⟨0, 2, fill 0x5002500250025002500250025002500252805002528052802a80280207800502⟩,
  ⟨0, 3, fill 0x5002500250025002500250025002500200005002000000000000280200000502⟩,
  ⟨1, 2, fill 0x502850285028502850285028502850281e1655001b274b220a36282803730528⟩,
  ⟨1, 3, fill 0x52805280528052805280528052805280000052800000000000002a8000000780⟩,
  ⟨2, 3, fill 0x1b751b751b751b751b751b751b751b7500001e110000000000000a3100000321⟩]⟩

private theorem noGraph : casesByBlock.test 6 251 4 blocks = true := by kernel_check_true

private def impossible (a b : ℕ) := decide (a < 16) && (lane 10 a blocks == b)

private theorem impossible_ok : Pivot.Spaces.Safe 6 251 impossible :=
  LocalDoubleCut.Polar.Batch.safe patterns6 casesByBlock noGraph

private def guard := Pivot.Spaces.alternate impossible Rates1.signed

private theorem guard_ok : Pivot.Spaces.Safe 6 251 guard :=
  Pivot.Spaces.Safe.alternate impossible_ok Rates1.signed_ok

end Remainder

private def fixed0 := Pivot.Spaces.alternate (GraphCutSpan.Fixed.gate FixedSpaces.Row6_251_36.target) (GraphCutSpan.Fixed.gate FixedSpaces.Row6_251_52.target)

private theorem fixed0_ok : Pivot.Spaces.Safe 6 251 fixed0 :=
  Pivot.Spaces.Safe.alternate FixedSpaces.Row6_251_36.safe FixedSpaces.Row6_251_52.safe

private def guard := Pivot.Spaces.alternate Remainder.guard fixed0

private theorem guard_ok : Pivot.Spaces.Safe 6 251 guard :=
  Pivot.Spaces.Safe.alternate Remainder.guard_ok fixed0_ok

private def scheme : Scheme 6 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩

private theorem sv : scheme.valid 6 4 = true := by kernel_check_true
private theorem basis_ok : Symmetry.readsBasis 6 scheme = true := by kernel_check_true

private def address : ℕ → ℕ := fun j => readGuide #[0x200000000000000000000000000000001c0000001800000014000000100000001e0000000000000000000000000000000c000000080000001a0000000000000000000000040000000000000000000000160000006600000000000000000000003a00000000000000000000000000000003000000010000100600000000] (j % 32)

private theorem region6_0 :
    Symmetry.checked 6 scheme guard address 6 0 0x8f000000008e4d8e = true := by kernel_check_true

private def seeds : ℕ := 0x8f000000008e4d8e
private theorem guarded : Symmetry.Sealed 6 251 scheme seeds :=
  Symmetry.seal_guard patterns6 guard_ok region6_0

private def cash0 : ℕ := 0x10000010001

private theorem earned0 :
    Symmetry.earned rotation6 scheme (pool.extend plan 4) [1] cash0 = true :=
  by kernel_check_true

private theorem seal0 : Symmetry.Sealed 6 251 scheme cash0 :=
  Symmetry.seal_price (rot:=rotation6) rotation6_ok patterns6 sv basis_ok (reject 4) earned0

private def move0 : Symmetry.Lift 6 6 := ⟨⟨[0, 2, 3, 0, 1, 3, 1, 2], [(9, 8), (8, 9), (9, 8), (7, 9), (7, 8), (7, 3), (6, 5), (5, 6), (6, 5), (4, 9), (4, 7), (4, 6), (4, 5), (4, 3), (4, 0), (1, 0), (0, 3)]⟩, [(5, 4), (5, 0), (4, 5), (4, 3), (4, 0), (5, 4), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)], []⟩
private def move1 : Symmetry.Lift 6 6 := ⟨⟨[0, 3, 0, 1, 0, 3, 0, 1], [(9, 7), (7, 9), (9, 7), (6, 9), (6, 7), (6, 5), (6, 4), (6, 0), (5, 4), (4, 5), (5, 4), (2, 0), (1, 0)]⟩, [(5, 3), (3, 5), (3, 2), (5, 3), (1, 0), (0, 2), (0, 1), (1, 0)], []⟩
private def move2 : Symmetry.Lift 6 6 := ⟨⟨[1, 0, 2, 1, 3, 1, 2, 3, 0, 1], [(8, 9), (8, 7), (8, 3), (6, 4), (5, 9), (5, 7), (5, 6), (5, 0), (4, 6), (6, 4), (2, 3), (2, 0)]⟩, [(5, 4), (5, 1), (3, 4), (3, 1), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 2), (0, 1), (1, 0)], []⟩

private def steps : List (Symmetry.Lift 6 6) := [move0, move1, move2]

private theorem validSteps : steps.all (Symmetry.Lift.valid 251 scheme) = true :=
  by kernel_check_true

private def start := (seeds ||| cash0)

private theorem initial : Symmetry.Sealed 6 251 scheme start :=
  (Symmetry.join guarded seal0)

private theorem coverage : Symmetry.complete start steps = true := by kernel_check_true

theorem passed : Star.Redirect 6 251 (pool.extend plan 4) 4 :=
  Symmetry.redirect patterns6 sv initial validSteps coverage

end Levine.ChartWalshPrice.Orbits6_251.Image4

namespace Levine.ChartWalshPrice.Orbits6_251.Image8

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 262144
set_option Elab.async false

namespace Remainder

open LocalDoubleCut.Polar.Batch

private def fill := widen 10 4 0

private def blocks := masks 10 4 [
  0x3f803f803f803f803f803f803f803a8039802a80298028801e801b801a80188]

private def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xf100f100f100f100f100f100f100f1025200f10252005201520152005203f1, fill 0x5001500150015001500150015001500136225001362266224e224e2266222801⟩,
  ⟨fill 0x52005200520052005200520052005202800052016401640264028801200052, fill 0x66226622662266226622662266226622550066225028502828282a8028106622⟩,
  ⟨fill 0x280028002800280028002800280016403000188018801880288018002880264, fill 0x5500550055005500550055005500502878005280528052802a802d002a802828⟩,
  ⟨fill 0x300030003000300030003000300028000000280000000000000000001800288, fill 0x780078007800780078007800780055000000550000000000000000002d002a80⟩], [
  ⟨0, 1, fill 0x78000000528052802a802d0000000000⟩,
  ⟨0, 2, fill 0x50025002500250025002500250025002550050025028502828282a802d002802⟩,
  ⟨0, 3, fill 0x500250025002500250025002500250020000500200000000000000002a802802⟩,
  ⟨1, 2, fill 0x7800780078007800780078007800550034075500132743220b730e1728022a80⟩,
  ⟨1, 3, fill 0x5500550055005500550055005500502800005280000000000000000028022828⟩,
  ⟨2, 3, fill 0x34553455345534553455345534551c310000161100000000000000000e100b21⟩]⟩

private theorem noGraph : casesByBlock.test 6 251 4 blocks = true := by kernel_check_true

private def impossible (a b : ℕ) := decide (a < 16) && (lane 10 a blocks == b)

private theorem impossible_ok : Pivot.Spaces.Safe 6 251 impossible :=
  LocalDoubleCut.Polar.Batch.safe patterns6 casesByBlock noGraph

private def guard := Pivot.Spaces.alternate impossible Rates1.signed

private theorem guard_ok : Pivot.Spaces.Safe 6 251 guard :=
  Pivot.Spaces.Safe.alternate impossible_ok Rates1.signed_ok

end Remainder

private def guard := Pivot.Spaces.alternate Remainder.guard (GraphCutSpan.Fixed.gate FixedSpaces.Row6_251_136.target)

private theorem guard_ok : Pivot.Spaces.Safe 6 251 guard :=
  Pivot.Spaces.Safe.alternate Remainder.guard_ok FixedSpaces.Row6_251_136.safe

private def scheme : Scheme 6 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩

private theorem sv : scheme.valid 6 8 = true := by kernel_check_true
private theorem basis_ok : Symmetry.readsBasis 6 scheme = true := by kernel_check_true

private def address : ℕ → ℕ := fun j => readGuide #[0x14000000100000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000800000004000000000000000000000012000000000000002400000000000000000000005200000022000000200000001c0000002600000000000000000000000a0000005a00000000000000010000003600000000000000000000000000000000000000560000100200000018] (j % 42)

private theorem region6_0 :
    Symmetry.checked 6 scheme guard address 6 0 0x860007004d864d86 = true := by kernel_check_true

private def seeds : ℕ := 0x860007004d864d86
private theorem guarded : Symmetry.Sealed 6 251 scheme seeds :=
  Symmetry.seal_guard patterns6 guard_ok region6_0

private def cash0 : ℕ := 0x100800000010001

private theorem earned0 :
    Symmetry.earned rotation6 scheme (pool.extend plan 8) [1, 10] cash0 = true :=
  by kernel_check_true

private theorem seal0 : Symmetry.Sealed 6 251 scheme cash0 :=
  Symmetry.seal_price (rot:=rotation6) rotation6_ok patterns6 sv basis_ok (reject 8) earned0

private def move0 : Symmetry.Lift 6 6 := ⟨⟨[0, 3, 0, 1, 0, 3, 0, 1], [(9, 7), (7, 9), (9, 7), (6, 9), (6, 7), (6, 5), (6, 4), (6, 0), (5, 4), (4, 5), (5, 4), (2, 0), (1, 0)]⟩, [(5, 3), (3, 5), (3, 2), (5, 3), (1, 0), (0, 2), (0, 1), (1, 0)], []⟩
private def move1 : Symmetry.Lift 6 6 := ⟨⟨[0, 1, 3, 1, 0], [(6, 5), (5, 6), (6, 5), (1, 2)]⟩, [(2, 1), (1, 2), (2, 1)], []⟩

private def steps : List (Symmetry.Lift 6 6) := [move0, move1, move0]

private theorem validSteps : steps.all (Symmetry.Lift.valid 251 scheme) = true :=
  by kernel_check_true

private def start := (seeds ||| cash0)

private theorem initial : Symmetry.Sealed 6 251 scheme start :=
  (Symmetry.join guarded seal0)

private theorem coverage : Symmetry.complete start steps = true := by kernel_check_true

theorem passed : Star.Redirect 6 251 (pool.extend plan 8) 8 :=
  Symmetry.redirect patterns6 sv initial validSteps coverage

end Levine.ChartWalshPrice.Orbits6_251.Image8
