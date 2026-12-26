import Levine.ChartWalshData.SignedPivot4_1283Batched.Batch008

namespace Levine.ChartWalshPrice.SignedPivot4_1283

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 4 1283 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns4 tickets)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1283

namespace Levine.ChartWalshPrice.SignedPivot4_1283

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩]

end Levine.ChartWalshPrice.SignedPivot4_1283

namespace Levine.ChartWalshPrice.SignedPivot4_1283

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 1283) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1283

namespace Levine.ChartWalshPrice.SignedPivot4_1283

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_1283

namespace Levine.ChartWalshPrice.SignedPivot4_1283

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 1283 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_1283

namespace Levine.ChartWalshPrice.SignedPivot4_1283

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme1 : Scheme 4 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun j => readGuide #[0x4002000000400000003c00000000000000380000300a00000000] (j % 7)

def scheme2 : Scheme 4 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => readGuide #[0x4800005016000000000000503a00000000000000000000004400000000000000500000504a0000004c] (j % 12)

def scheme3 : Scheme 4 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => readGuide #[0x580000007200000054000020160000005c] (j % 5)

def scheme4 : Scheme 4 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun j => match j with
      | 5 => 24578
      | 10 => 96
      | 12 => 100
      | 14 => 104
      | _ => 0

def scheme5 : Scheme 4 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun j => readGuide #[0x6c0000503e000000740000600600000070000000000000201a] (j % 8)

def scheme6 : Scheme 4 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun j => readGuide #[0x840000000000000080000050060000007c000000000000000000000000000000000000504e000020060000008800000078] (j % 13)

def scheme7 : Scheme 4 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr7 : ℕ → ℕ := fun j => readGuide #[0x980000009400000000000000000000009000005012000000000000601e000000000000601a0000008c] (j % 11)

def scheme8 : Scheme 4 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => readGuide #[0xa4000000000000200a00000000000000a0000050220000009c00000000000050360000502a0000502e] (j % 11)

def scheme9 : Scheme 4 := ⟨[9], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr9 : ℕ → ℕ := fun j => readGuide #[0x760000000000002012000000000000000000000000000000a80000505200005032000000ac00000000] (j % 11)

def scheme10 : Scheme 4 := ⟨[10], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr10 : ℕ → ℕ := fun j => readGuide #[0xbc00000000000000b800000000000000b400000000000000b0000000000000500a0000501a00005002] (j % 11)

def scheme11 : Scheme 4 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr11 : ℕ → ℕ := fun j => match j with
      | 1 => 20518
      | 2 => 192
      | 3 => 20550
      | 8 => 196
      | _ => 0

def scheme12 : Scheme 4 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr12 : ℕ → ℕ := fun j => readGuide #[0xcc0000600a000000c80000000000003002000050420000201e] (j % 7)

def scheme13 : Scheme 4 := ⟨[13], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr13 : ℕ → ℕ := fun j => readGuide #[0xd800000000000000d40000600e000000d00000202200000000] (j % 8)

def scheme14 : Scheme 4 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr14 : ℕ → ℕ := fun j => readGuide #[0xe400000000000000000000500e0000000000000000000000e0000000000000000000000000000030060000501e000000dc] (j % 13)

def scheme15 : Scheme 4 := ⟨[15], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr15 : ℕ → ℕ := fun j => readGuide #[0xf000000000000000ec0000200e000000000000000000000000000000000000000000006016000000e800006012000000f4] (j % 14)

def scheme16 : Scheme 8 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr16 : ℕ → ℕ := fun _ => 0

def scheme17 : Scheme 8 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr17 : ℕ → ℕ := fun _ => 0

def scheme18 : Scheme 8 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr18 : ℕ → ℕ := fun j => match j with
      | 84 => 4
      | 116 => 8
      | 119 => 12
      | _ => 0

def scheme19 : Scheme 8 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr19 : ℕ → ℕ := fun j => match j with
      | 116 => 16
      | _ => 0

def scheme20 : Scheme 8 := ⟨[3, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr20 : ℕ → ℕ := fun j => match j with
      | 118 => 74
      | _ => 0

def scheme21 : Scheme 8 := ⟨[2, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr21 : ℕ → ℕ := fun j => match j with
      | 7 => 78
      | _ => 0

def scheme22 : Scheme 8 := ⟨[1, 6], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr22 : ℕ → ℕ := fun j => match j with
      | 118 => 82
      | _ => 0

def scheme23 : Scheme 8 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr23 : ℕ → ℕ := fun j => match j with
      | 131 => 2
      | _ => 0

def scheme24 : Scheme 8 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr24 : ℕ → ℕ := fun j => match j with
      | 135 => 6
      | _ => 0

def scheme25 : Scheme 8 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr25 : ℕ → ℕ := fun _ => 0

def scheme26 : Scheme 8 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr26 : ℕ → ℕ := fun j => match j with
      | 20 => 20
      | 56 => 86
      | 131 => 10
      | _ => 0

def scheme27 : Scheme 8 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr27 : ℕ → ℕ := fun j => match j with
      | 131 => 14
      | 135 => 18
      | _ => 0

def scheme28 : Scheme 8 := ⟨[1, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr28 : ℕ → ℕ := fun _ => 0

def scheme29 : Scheme 8 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr29 : ℕ → ℕ := fun j => match j with
      | 87 => 90
      | 117 => 22
      | _ => 0

def scheme30 : Scheme 8 := ⟨[5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr30 : ℕ → ℕ := fun _ => 0

def scheme31 : Scheme 8 := ⟨[6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr31 : ℕ → ℕ := fun _ => 0

def scheme32 : Scheme 8 := ⟨[7, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr32 : ℕ → ℕ := fun j => match j with
      | 85 => 4098
      | 117 => 26
      | 221 => 24
      | _ => 0

def scheme33 : Scheme 8 := ⟨[5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr33 : ℕ → ℕ := fun _ => 0

def scheme34 : Scheme 8 := ⟨[4, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr34 : ℕ → ℕ := fun _ => 0

def scheme35 : Scheme 8 := ⟨[7, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr35 : ℕ → ℕ := fun _ => 0

def scheme36 : Scheme 8 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr36 : ℕ → ℕ := fun j => match j with
      | 26 => 28
      | _ => 0

def scheme37 : Scheme 8 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr37 : ℕ → ℕ := fun j => match j with
      | 3 => 30
      | 97 => 32
      | _ => 0

def scheme38 : Scheme 8 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr38 : ℕ → ℕ := fun j => match j with
      | 58 => 36
      | 82 => 34
      | 87 => 94
      | 243 => 40
      | _ => 0

def scheme39 : Scheme 8 := ⟨[7, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr39 : ℕ → ℕ := fun j => match j with
      | 133 => 38
      | _ => 0

def scheme40 : Scheme 8 := ⟨[4, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr40 : ℕ → ℕ := fun j => match j with
      | 37 => 8194
      | 43 => 42
      | _ => 0

def scheme41 : Scheme 8 := ⟨[5, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr41 : ℕ → ℕ := fun _ => 0

def scheme42 : Scheme 8 := ⟨[2, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr42 : ℕ → ℕ := fun j => readGuide #[0x3e000000000000003a0000003000000046000000000000002c000000000000000000000000000000320000000000000042000000000000002e000000000000003600000000] (j % 18)

def scheme43 : Scheme 8 := ⟨[3, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr43 : ℕ → ℕ := fun _ => 0

def scheme44 : Scheme 8 := ⟨[7, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr44 : ℕ → ℕ := fun j => match j with
      | 252 => 98
      | _ => 0

def scheme45 : Scheme 8 := ⟨[6, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr45 : ℕ → ℕ := fun j => match j with
      | 186 => 52
      | _ => 0

def scheme46 : Scheme 8 := ⟨[5, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr46 : ℕ → ℕ := fun _ => 0

def scheme47 : Scheme 8 := ⟨[4, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr47 : ℕ → ℕ := fun _ => 0

def scheme48 : Scheme 8 := ⟨[3, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr48 : ℕ → ℕ := fun j => match j with
      | 3 => 102
      | 35 => 106
      | _ => 0

def scheme49 : Scheme 8 := ⟨[2, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr49 : ℕ → ℕ := fun _ => 0

def scheme50 : Scheme 8 := ⟨[1, 14], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr50 : ℕ → ℕ := fun j => match j with
      | 118 => 110
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [12, 1, 13, 14, 15, 16], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [13, 1, 11, 17, 18], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [13, 4, 17, 19], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [2, 13, 18], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [13, 2, 20, 0, 21], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [20, 11, 22, 23], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [19, 2, 0, 9, 17], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [20, 11, 24], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [19, 20, 13, 11, 25], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [20, 0, 16, 26], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [20, 1, 2, 19, 24, 26, 27], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [19, 0, 11, 25, 14], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [0, 20, 27, 19, 24, 15, 28], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [20, 0, 27, 14, 18, 29], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [20, 0, 8, 14, 19], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 12, 1, 13, 14, 15, 16, 2, 17, 18, 19, 20], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 12, 1, 18, 21, 22, 23, 20, 13, 16, 24], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 12, 1, 13, 25, 2, 22, 3, 26, 27, 28], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 12, 1, 29, 22, 21, 30, 3, 14, 16], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 12, 1, 29, 22, 18, 4, 31, 2, 13, 32, 33], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 12, 1, 20, 22, 15, 34, 28, 18, 5, 35], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 12, 3, 20, 29, 2, 22, 13, 36, 32, 23, 37, 38, 39], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [1, 12, 18, 0, 39, 14, 2, 40, 41, 35, 28, 38, 20], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 12, 1, 2, 14, 37, 28, 42, 38, 13, 43, 44, 45, 46], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [1, 12, 0, 29, 14, 16, 47, 2, 37, 48, 49, 38, 50], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [1, 12, 29, 0, 18, 51, 14, 40, 2, 20, 13, 52], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 12, 1, 13, 18, 34, 15, 53, 2, 39, 54], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 12, 1, 15, 39, 18, 52, 23, 55, 14, 6, 56], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [1, 12, 0, 57, 2, 37, 14, 58, 40, 59, 60], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [1, 12, 29, 18, 0, 40, 2, 21, 36, 22, 7, 61], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [1, 12, 0, 21, 62, 63, 3, 15, 42, 58, 51, 64, 65, 66, 67, 68, 69], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [1, 12, 0, 18, 29, 39, 60, 62, 31, 70], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 12, 18, 1, 57, 21, 29, 2, 38, 35, 14, 65, 59], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 12, 13, 18, 1, 28, 2, 35, 59, 39], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0, 12, 63, 1, 18, 14, 71, 29, 72, 73, 2, 35, 15, 8, 9, 74], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0, 12, 36, 1, 37, 75, 18, 15, 8, 63, 10, 76], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 1, 12, 57, 18, 36, 58, 37, 62, 17, 22, 77], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 12, 75, 1, 14, 18, 13, 78, 3, 30, 57], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 12, 18, 1, 75, 14, 60, 79, 2, 28, 80], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [0, 12, 75, 1, 14, 2, 63, 18, 55, 81, 82], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 12, 37, 20, 1, 18, 83, 84, 81], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 1, 12, 11, 39, 14, 36, 81, 29, 17, 74, 34], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 12, 1, 29, 14, 18, 85, 2, 8, 65, 55, 21], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [1, 12, 29, 0, 71, 22, 18, 51, 2, 81, 14, 15, 39], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [1, 12, 25, 0, 13, 29, 15, 86, 79, 51, 87], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [1, 12, 29, 21, 63, 0, 14, 38, 88, 72, 87, 34], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [1, 12, 18, 0, 35, 2, 87, 63], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [1, 12, 0, 62, 78, 85, 18, 22, 4], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 12, 1, 13, 28, 37, 14, 53, 74, 87], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 12, 29, 1, 75, 18, 65, 37, 17, 23, 47, 89], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x70030000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_1283
