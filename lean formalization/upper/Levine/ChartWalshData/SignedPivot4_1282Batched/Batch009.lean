import Levine.ChartWalshData.SignedPivot4_1282Batched.Batch008

namespace Levine.ChartWalshPrice.SignedPivot4_1282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 4 1282 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns4 tickets)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1282

namespace Levine.ChartWalshPrice.SignedPivot4_1282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(6, 5), (6, 3), (6, 2), (1, 3), (1, 2)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_1282

namespace Levine.ChartWalshPrice.SignedPivot4_1282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 1282) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1282

namespace Levine.ChartWalshPrice.SignedPivot4_1282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_1282

namespace Levine.ChartWalshPrice.SignedPivot4_1282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 1282 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_1282

namespace Levine.ChartWalshPrice.SignedPivot4_1282

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme1 : Scheme 4 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun j => readGuide #[0x80340000000000000061000060040000006800000070000000600000401400000000] (j % 11)

def scheme2 : Scheme 4 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => readGuide #[0x8800000000000000800000600c000080140000000000000079000000000000802400000000000000780000400400000081] (j % 14)

def scheme3 : Scheme 4 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => readGuide #[0x91000000a00000000000000098000000900000800400000000] (j % 7)

def scheme4 : Scheme 4 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun j => match j with
      | 8 => 168
      | 10 => 176
      | 12 => 184
      | 13 => 40964
      | _ => 0

def scheme5 : Scheme 4 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun j => readGuide #[0x401c00000000000000d00000601c000000c80000c004000000d8000000c000000000] (j % 10)

def scheme8 : Scheme 4 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => readGuide #[0xa00c000000f000000000000000e800000000000000e00000a02c00000000000000000000a0140000a024000000f8] (j % 12)

def scheme9 : Scheme 4 := ⟨[9], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr9 : ℕ → ℕ := fun j => readGuide #[0x802c000000000000010800000000000000000000a01c000000000000602c000001000000011800000110] (j % 11)

def scheme12 : Scheme 4 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr12 : ℕ → ℕ := fun j => readGuide #[0x12800000000000000000000012000000000000000000000800d0000000000000000000000000000800c0000603c000000ac] (j % 13)

def scheme13 : Scheme 4 := ⟨[13], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr13 : ℕ → ℕ := fun j => readGuide #[0x400c00000000000060150000013900000000000000b400006014000001380000013000000140] (j % 12)

def scheme14 : Scheme 4 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr14 : ℕ → ℕ := fun j => readGuide #[0x14800000000000000000000402400000000000000000000801d0000000000000000000000000000801c0000604400000044] (j % 13)

def scheme15 : Scheme 4 := ⟨[15], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr15 : ℕ → ℕ := fun j => readGuide #[0x151000001600000015800006024000001500000603400006025] (j % 7)

def scheme16 : Scheme 8 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr16 : ℕ → ℕ := fun j => match j with
      | 56 => 4
      | 59 => 12
      | 120 => 5
      | 127 => 13
      | _ => 0

def scheme17 : Scheme 8 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr17 : ℕ → ℕ := fun j => match j with
      | 88 => 8
      | 184 => 20
      | 216 => 8196
      | 232 => 16
      | _ => 0

def scheme18 : Scheme 8 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr18 : ℕ → ℕ := fun j => match j with
      | 20 => 28
      | _ => 0

def scheme19 : Scheme 8 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr19 : ℕ → ℕ := fun _ => 0

def scheme21 : Scheme 8 := ⟨[2, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr21 : ℕ → ℕ := fun j => readGuide #[0x204d000020440000200d000020450000000000000000000000000000200c000000000000204c] (j % 11)

def scheme23 : Scheme 8 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr23 : ℕ → ℕ := fun j => readGuide #[0x205c0000201400000000000000000000000000002064000020540000201c000000000000002c0000000000000024] (j % 14)

def scheme24 : Scheme 8 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr24 : ℕ → ℕ := fun j => readGuide #[0x2025000020240000206c000000180000206d00000000000020740000000000000000] (j % 9)

def scheme25 : Scheme 8 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr25 : ℕ → ℕ := fun j => match j with
      | 87 => 76
      | 89 => 32
      | 118 => 40
      | _ => 0

def scheme27 : Scheme 8 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr27 : ℕ → ℕ := fun j => readGuide #[0xdd000000000000203400002035000000000000000000000000000000000000202c000000000000202d00000000000000dc] (j % 13)

def scheme29 : Scheme 8 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr29 : ℕ → ℕ := fun j => match j with
      | 23 => 188
      | 87 => 196
      | 253 => 84
      | _ => 0

def scheme30 : Scheme 8 := ⟨[5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr30 : ℕ → ℕ := fun j => match j with
      | 87 => 204
      | 117 => 92
      | _ => 0

def scheme33 : Scheme 8 := ⟨[5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr33 : ℕ → ℕ := fun j => match j with
      | 248 => 100
      | _ => 0

def scheme34 : Scheme 8 := ⟨[4, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr34 : ℕ → ℕ := fun _ => 0

def scheme37 : Scheme 8 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr37 : ℕ → ℕ := fun j => readGuide #[0x38000000000000203c00000000000000000000000000000000000000000000006c0000006d00000030] (j % 13)

def scheme38 : Scheme 8 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr38 : ℕ → ℕ := fun j => readGuide #[0x207c000000d400000000000000000000007c000000740000000000000040000000000000000000000000000000000000000000000000] (j % 15)

def scheme39 : Scheme 8 := ⟨[7, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr39 : ℕ → ℕ := fun j => match j with
      | 87 => 52
      | 113 => 132
      | _ => 0

def scheme42 : Scheme 8 := ⟨[2, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr42 : ℕ → ℕ := fun j => readGuide #[0x49000000500000003c000000000000004800000000000000000000000000002085000000000000003d0000000000002084000000000000000000000000] (j % 19)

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
      | 252 => 140
      | _ => 0

def scheme45 : Scheme 8 := ⟨[6, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr45 : ℕ → ℕ := fun j => match j with
      | 171 => 148
      | _ => 0

def scheme48 : Scheme 8 := ⟨[3, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr48 : ℕ → ℕ := fun j => match j with
      | 35 => 156
      | 103 => 157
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
      | 184 => 164
      | 194 => 88
      | 248 => 165
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [19, 1, 0, 20, 21], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [19, 1, 20], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [20, 2, 19, 21, 22], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [19, 3, 0, 20, 23, 24, 25], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [20, 4, 19, 21], addr5⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [20, 9], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [20, 7, 6, 19, 25], addr9⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [20, 0, 19, 26], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [20, 0, 19, 27], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [19, 20, 0], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [19, 18, 27, 20], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 19, 1, 20, 21, 2, 22, 23, 24, 25, 26, 27, 28, 29], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 19, 1, 21, 23, 3, 30, 31, 32, 33, 34, 26, 4, 35, 36], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 19, 31, 3, 29, 37, 38, 5, 39, 28, 32], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 19, 35, 2, 33, 40, 41, 4, 42, 43, 31, 44], addr19⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 19, 21, 35, 37, 45, 22, 34, 33, 46, 47, 30, 48], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 19, 1, 20, 32, 25, 23, 43, 6, 24, 37, 21, 36, 7, 8, 49, 50], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 19, 32, 24, 23, 51, 52, 53, 5, 33, 35, 9, 10, 54, 55], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 19, 32, 24, 53, 55, 2, 5, 11], addr25⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 19, 22, 33, 32, 56, 57, 7, 24, 50, 12, 58, 59, 60], addr27⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0, 19, 22, 38, 56, 33, 23, 3, 61, 9, 31, 37, 62, 63, 64], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0, 22, 19, 34, 45, 41, 23, 32, 4, 56, 31, 63, 65], addr30⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 19, 22, 66, 21, 13, 67, 61, 68, 4, 33, 32, 51, 69], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 19, 58, 23, 22, 3, 44, 7, 69, 20, 66], addr34⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 19, 1, 20, 14, 43, 34, 13, 25, 23, 40, 15, 70, 71], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0, 19, 22, 58, 30, 15, 72, 62, 9, 40], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [0, 19, 22, 56, 45, 67, 58, 16, 73], addr39⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [0, 19, 14, 67, 35, 51, 4, 37, 58, 74, 75, 16, 56, 61, 76, 77], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 19, 58, 53, 32, 73, 41, 64, 13, 55, 22, 61, 40], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [0, 19, 33, 32, 40, 8, 55, 4, 46, 36, 58, 56, 21, 29, 23, 78, 79], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 19, 22, 35, 29, 36, 17, 23, 18, 7, 55, 40], addr45⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [0, 19, 40, 23, 18, 33, 66, 22, 31, 21, 58, 37, 80], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 19, 67, 81, 18, 73, 82, 53, 37, 83, 14, 4, 23], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0, 19, 1, 20, 25, 40, 35, 32, 30, 84, 16, 58, 22, 29, 23, 67], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xe0050000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(6, 5), (6, 3), (6, 2), (1, 3), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_1282
