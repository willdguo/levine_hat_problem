import Levine.ChartWalshData.SignedPivot5_2120Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot5_2120

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 2120 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns5 tickets)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2120

namespace Levine.ChartWalshPrice.SignedPivot5_2120

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩]

end Levine.ChartWalshPrice.SignedPivot5_2120

namespace Levine.ChartWalshPrice.SignedPivot5_2120

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2120) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2120

namespace Levine.ChartWalshPrice.SignedPivot5_2120

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_2120

namespace Levine.ChartWalshPrice.SignedPivot5_2120

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 2120 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_2120

namespace Levine.ChartWalshPrice.SignedPivot5_2120

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme1 : Scheme 5 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun j => readGuide #[0x100200000000000000240000002000000000000000000000001c0000003800000002000000340000003000000000000000000000000000000000000000000000002c00000028] (j % 18)

def scheme2 : Scheme 5 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => match j with
      | 22 => 60
      | 27 => 64
      | _ => 0

def scheme3 : Scheme 5 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => readGuide #[0x50000000000000004c0000000000000000000000640000004800000060000000440000005c0000000a00000000000000000000000000000006000000000000005800000054] (j % 18)

def scheme4 : Scheme 5 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun j => readGuide #[0x68000000740000000e000000000000007000000080000000000000007c00000078000000000000006c00000000] (j % 12)

def scheme5 : Scheme 5 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun j => readGuide #[0x9c000000880000000000000098000000000000008400000094000000900000001200000000000000a40000008c000000a0] (j % 13)

def scheme6 : Scheme 5 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun j => readGuide #[0xac000000b4000000a800000000000000b0000000c000000000000000bc000000b8000000000000002600000000] (j % 12)

def scheme7 : Scheme 5 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr7 : ℕ → ℕ := fun j => readGuide #[0x16000000c800000000000000d800000000000000c4000000d4000000d00000000000000000000000e0000000cc000000dc] (j % 13)

def scheme8 : Scheme 5 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => readGuide #[0xf0000000ec000000e400000000000000e8000000f80000000000000000000000f4000000000000000000000000] (j % 12)

def scheme9 : Scheme 5 := ⟨[9], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr9 : ℕ → ℕ := fun j => readGuide #[0x2a000000fc000000000000000000000000000000000000000000000100000001100000002e0000010c0000010800000104] (j % 13)

def scheme10 : Scheme 5 := ⟨[10], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr10 : ℕ → ℕ := fun j => match j with
      | 17 => 4102
      | 19 => 276
      | 27 => 280
      | _ => 0

def scheme11 : Scheme 5 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr11 : ℕ → ℕ := fun j => readGuide #[0x11c0000013800000134000001300000012c0000012800000124000000000000000000000000000000000000000000000000000001200000001a] (j % 17)

def scheme12 : Scheme 5 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr12 : ℕ → ℕ := fun j => readGuide #[0x1400000000000000000000000000000100e0000013c0000000000000000000000000000100a0000014400000000000000000000014c00000148] (j % 15)

def scheme13 : Scheme 5 := ⟨[13], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr13 : ℕ → ℕ := fun j => readGuide #[0x158000000000000000000000154000000000000016c000001500000016800000000000001640000001e0000000000000000000000000000000000000000000001600000015c] (j % 18)

def scheme14 : Scheme 5 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr14 : ℕ → ℕ := fun j => match j with
      | 22 => 368
      | 27 => 372
      | _ => 0

def scheme15 : Scheme 5 := ⟨[15], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr15 : ℕ → ℕ := fun j => readGuide #[0x1800000018c0000002200000188000001840000017c00000000000000000000017800000190] (j % 10)

def scheme16 : Scheme 10 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr16 : ℕ → ℕ := fun _ => 0

def scheme17 : Scheme 10 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr17 : ℕ → ℕ := fun _ => 0

def scheme18 : Scheme 10 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr18 : ℕ → ℕ := fun _ => 0

def scheme19 : Scheme 10 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr19 : ℕ → ℕ := fun _ => 0

def scheme20 : Scheme 10 := ⟨[3, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr20 : ℕ → ℕ := fun _ => 0

def scheme21 : Scheme 10 := ⟨[2, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr21 : ℕ → ℕ := fun _ => 0

def scheme22 : Scheme 10 := ⟨[1, 6], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr22 : ℕ → ℕ := fun _ => 0

def scheme23 : Scheme 10 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr23 : ℕ → ℕ := fun _ => 0

def scheme24 : Scheme 10 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr24 : ℕ → ℕ := fun _ => 0

def scheme25 : Scheme 10 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr25 : ℕ → ℕ := fun _ => 0

def scheme26 : Scheme 10 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr26 : ℕ → ℕ := fun _ => 0

def scheme27 : Scheme 10 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr27 : ℕ → ℕ := fun _ => 0

def scheme28 : Scheme 10 := ⟨[1, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr28 : ℕ → ℕ := fun _ => 0

def scheme29 : Scheme 10 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr29 : ℕ → ℕ := fun _ => 0

def scheme30 : Scheme 10 := ⟨[5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr30 : ℕ → ℕ := fun _ => 0

def scheme31 : Scheme 10 := ⟨[6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr31 : ℕ → ℕ := fun _ => 0

def scheme32 : Scheme 10 := ⟨[7, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr32 : ℕ → ℕ := fun _ => 0

def scheme33 : Scheme 10 := ⟨[5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr33 : ℕ → ℕ := fun _ => 0

def scheme34 : Scheme 10 := ⟨[4, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr34 : ℕ → ℕ := fun _ => 0

def scheme35 : Scheme 10 := ⟨[7, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr35 : ℕ → ℕ := fun _ => 0

def scheme36 : Scheme 10 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr36 : ℕ → ℕ := fun _ => 0

def scheme37 : Scheme 10 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr37 : ℕ → ℕ := fun j => match j with
      | 807 => 4
      | _ => 0

def scheme38 : Scheme 10 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr38 : ℕ → ℕ := fun _ => 0

def scheme39 : Scheme 10 := ⟨[7, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr39 : ℕ → ℕ := fun j => match j with
      | 954 => 8
      | _ => 0

def scheme40 : Scheme 10 := ⟨[4, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr40 : ℕ → ℕ := fun _ => 0

def scheme41 : Scheme 10 := ⟨[5, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr41 : ℕ → ℕ := fun _ => 0

def scheme42 : Scheme 10 := ⟨[2, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr42 : ℕ → ℕ := fun _ => 0

def scheme43 : Scheme 10 := ⟨[3, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr43 : ℕ → ℕ := fun _ => 0

def scheme44 : Scheme 10 := ⟨[7, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr44 : ℕ → ℕ := fun j => match j with
      | 634 => 12
      | _ => 0

def scheme45 : Scheme 10 := ⟨[6, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr45 : ℕ → ℕ := fun _ => 0

def scheme46 : Scheme 10 := ⟨[5, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr46 : ℕ → ℕ := fun _ => 0

def scheme47 : Scheme 10 := ⟨[4, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr47 : ℕ → ℕ := fun _ => 0

def scheme48 : Scheme 10 := ⟨[3, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr48 : ℕ → ℕ := fun j => match j with
      | 249 => 16
      | 807 => 20
      | _ => 0

def scheme49 : Scheme 10 := ⟨[2, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr49 : ℕ → ℕ := fun _ => 0

def scheme50 : Scheme 10 := ⟨[1, 14], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr50 : ℕ → ℕ := fun j => match j with
      | 497 => 24
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0, 11, 6, 12], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0, 1, 11, 12], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0, 12, 2, 13], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0, 12, 11], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [0, 11, 12], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [0, 11, 12], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [0, 11, 12, 14], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0, 12, 14, 11], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [0, 12, 14, 11, 13], addr9⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [0, 12, 7], addr10⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [0, 11, 14, 8], addr11⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [0, 11, 9, 12], addr12⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [0, 11, 14], addr13⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [0, 4, 12, 11], addr14⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [0, 11, 12, 10], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 11, 12, 13, 1, 14], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 11, 15, 12, 13, 16, 17, 18], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 11, 19, 15, 1, 14], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 11, 15, 12, 17, 16, 2], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [0, 11, 15, 12, 20], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [0, 11, 19, 15, 21, 22], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [0, 11, 23, 13, 20, 17, 24, 25], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 12, 15, 11, 16, 24, 17], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 12, 16, 23, 26, 11], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [0, 11, 12, 24, 16, 13], addr25⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [0, 11, 12, 16, 17, 24], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [0, 11, 15, 16, 24, 27], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [0, 11, 15, 12, 24, 17], addr28⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [0, 13, 27, 11, 28, 14], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [0, 11, 17, 27, 13, 16, 19], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [0, 13, 28, 15, 18], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [0, 13, 17, 11, 16, 28, 25], addr32⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [0, 11, 27, 15, 12, 16, 28, 29], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [0, 11, 15, 30, 17, 29], addr34⟩⟩
  | 35 => ⟨10, some ⟨scheme35, [0, 13, 27, 28, 29, 25, 31], addr35⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [0, 27, 30, 32, 16, 29, 17, 21], addr36⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [0, 11, 15, 12, 3, 32, 16, 28, 33], addr37⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [0, 13, 28, 30, 18], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [0, 13, 17, 4, 11, 30], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [0, 11, 16, 28, 34, 13], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [0, 13, 17, 27, 30, 4, 34, 18], addr41⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [0, 28, 1, 30, 16, 35], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [0, 11, 15, 4, 20, 3], addr43⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [0, 15, 11, 27, 14, 29, 28], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [0, 32, 27, 15, 24, 30, 29, 12, 36], addr45⟩⟩
  | 46 => ⟨10, some ⟨scheme46, [0, 13, 27, 16, 29, 31, 1, 28], addr46⟩⟩
  | 47 => ⟨10, some ⟨scheme47, [0, 11, 15, 12, 16, 13, 29, 27], addr47⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [0, 11, 15, 36, 24, 16, 30], addr48⟩⟩
  | 49 => ⟨10, some ⟨scheme49, [0, 11, 1, 28, 13, 37, 38], addr49⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [0, 35, 4, 12, 13, 3, 5], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x33000000470100004602000045040000440800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004310]

end Levine.ChartWalshPrice.SignedPivot5_2120
