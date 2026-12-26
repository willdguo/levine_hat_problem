import Levine.ChartWalshData.SignedPivot5_2241Batched.Batch006

namespace Levine.ChartWalshPrice.SignedPivot5_2241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 2241 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns5 tickets)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2241

namespace Levine.ChartWalshPrice.SignedPivot5_2241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(8, 3), (8, 2), (7, 6), (7, 3), (7, 2), (6, 8), (6, 7), (6, 5), (6, 2), (7, 6), (1, 3), (1, 2)]⟩,
  ⟨[3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(8, 7), (8, 6), (8, 5), (8, 3), (8, 2), (7, 8), (7, 6), (7, 5), (7, 2), (8, 7), (6, 8), (6, 7), (6, 5), (6, 2), (7, 6), (5, 8), (5, 7), (5, 6), (5, 2), (6, 5), (3, 2), (2, 3), (3, 2), (1, 3), (1, 2), (0, 3), (0, 2)]⟩,
  ⟨[1, 2, 3, 1, 2, 3, 1], [(8, 7), (7, 8), (7, 6), (7, 5), (7, 3), (8, 7), (6, 5), (6, 3), (6, 2), (5, 8), (5, 7), (5, 6), (5, 2), (6, 5), (3, 2), (2, 3), (3, 2), (0, 3), (0, 2)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_2241

namespace Levine.ChartWalshPrice.SignedPivot5_2241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2241) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2241

namespace Levine.ChartWalshPrice.SignedPivot5_2241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_2241

namespace Levine.ChartWalshPrice.SignedPivot5_2241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 2241 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_2241

namespace Levine.ChartWalshPrice.SignedPivot5_2241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme1 : Scheme 5 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun j => readGuide #[0xb000000000000001b0000009000000000000000190000001a00000080000000000000001800000000000000080000000a000000a000000009] (j % 15)

def scheme2 : Scheme 5 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => readGuide #[0xe0000000000000002a00000000000000290000000000000000000000d0000000c0000000000000002b0000000000000000000000b000004008000000000000002800000000000000f000000000] (j % 20)

def scheme3 : Scheme 5 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => readGuide #[0xcb000001000000003b0000000000000048000000390000003a00000000000000000000003800000110000000c8000000ca00000120000000c9] (j % 15)

def scheme4 : Scheme 5 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun j => readGuide #[0x800800000000000001a00000019000000000000000000000018000000000000000000000000000000000000001700000401800000000000001600000015000000000000000000000014000000130000001c000000000000001b0000000000000c02800000000] (j % 26)

def scheme5 : Scheme 5 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun j => readGuide #[0xc0080000000000000260000000000000000000000000000002500000024000000058000000000000023000000220000000d80000000000000210000002000000000000000000000001f0000001e0000001d0000002a000000290000002800000027000000068] (j % 27)

def scheme12 : Scheme 5 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr12 : ℕ → ℕ := fun j => readGuide #[0x8b00000089000002c0000000000000008a000000880000007a0000007b0000000000000000000002b00000007800000079] (j % 13)

def scheme13 : Scheme 5 := ⟨[13], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr13 : ℕ → ℕ := fun j => readGuide #[0xc03b000002d00000c039000000000000c03a000000000000c03800000000] (j % 8)

def scheme14 : Scheme 5 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr14 : ℕ → ℕ := fun j => readGuide #[0xaa000000000000009a000000000000000000000000000002e0000000000000009900000000000000a900000000000000b80000009b000000a800000300000002f00000000000000000000000ab0000009800000000] (j % 23)

def scheme15 : Scheme 5 := ⟨[15], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr15 : ℕ → ℕ := fun j => readGuide #[0xc01b0000c01900000000000080180000c01a0000c01800000000000000000000000000000000000000000000031000000000] (j % 13)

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
def addr18 : ℕ → ℕ := fun j => match j with
      | 459 => 16
      | _ => 0

def scheme19 : Scheme 10 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr19 : ℕ → ℕ := fun _ => 0

def scheme21 : Scheme 10 := ⟨[2, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr21 : ℕ → ℕ := fun j => match j with
      | 747 => 32
      | _ => 0

def scheme29 : Scheme 10 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr29 : ℕ → ℕ := fun _ => 0

def scheme33 : Scheme 10 := ⟨[5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr33 : ℕ → ℕ := fun j => match j with
      | 669 => 48
      | _ => 0

def scheme34 : Scheme 10 := ⟨[4, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr34 : ℕ → ℕ := fun j => match j with
      | 814 => 64
      | 983 => 80
      | _ => 0

def scheme37 : Scheme 10 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr37 : ℕ → ℕ := fun _ => 0

def scheme38 : Scheme 10 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr38 : ℕ → ℕ := fun _ => 0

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
      | 636 => 96
      | _ => 0

def scheme45 : Scheme 10 := ⟨[6, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr45 : ℕ → ℕ := fun j => match j with
      | 822 => 112
      | _ => 0

def scheme48 : Scheme 10 := ⟨[3, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr48 : ℕ → ℕ := fun _ => 0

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
def addr50 : ℕ → ℕ := fun _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [1, 3, 9, 10], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [1, 11, 5, 12], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [1, 2, 9, 10], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [1, 9, 13], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [1], addr5⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [1, 6, 9, 7], addr12⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [1, 4, 11, 0], addr13⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [1, 0, 9, 10], addr14⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [1, 8, 11], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 9, 1, 10, 2, 11, 12], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [1, 10, 9, 0, 3, 13, 14, 15, 16, 17], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [1, 13, 10, 18, 14, 15, 19, 20, 21, 12], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [1, 13, 15, 22, 14, 0, 2], addr19⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [1, 15, 18, 22, 23, 24, 13, 12, 25, 26, 27], addr21⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [1, 13, 15, 0, 28, 20, 10, 29, 30, 31], addr29⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [1, 13, 9, 0, 22, 21, 29, 30, 12, 26, 24, 27, 32, 33], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [1, 13, 0, 15, 30, 10, 14, 16, 34, 18, 35], addr34⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [0, 13, 1, 10, 4], addr37⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [1, 13, 15, 0, 14, 10, 19, 11], addr38⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [1, 11, 10, 0, 13], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [1, 11, 10, 4, 24, 13], addr43⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [1, 13, 9, 36, 18, 30, 29, 37, 38, 39, 33], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [1, 13, 15, 18, 11, 9, 10, 30, 0, 23, 33, 40], addr45⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [1, 10, 11, 24, 13], addr48⟩⟩
  | 49 => ⟨10, some ⟨scheme49, [1, 36, 11, 13, 0, 21], addr49⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [1, 10, 11, 24, 13], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x10009000000470100004602000045040000440800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004310]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1, 2, 3, 1, 2, 3, 1], [(8, 7), (7, 8), (7, 6), (7, 5), (7, 3), (8, 7), (6, 5), (6, 3), (6, 2), (5, 8), (5, 7), (5, 6), (5, 2), (6, 5), (3, 2), (2, 3), (3, 2), (0, 3), (0, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot5_2241
