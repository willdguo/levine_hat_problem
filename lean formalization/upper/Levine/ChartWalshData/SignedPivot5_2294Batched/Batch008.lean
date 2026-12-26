import Levine.ChartWalshData.SignedPivot5_2294Batched.Batch007

namespace Levine.ChartWalshPrice.SignedPivot5_2294

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2294) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2294

namespace Levine.ChartWalshPrice.SignedPivot5_2294

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_2294

namespace Levine.ChartWalshPrice.SignedPivot5_2294

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 2294 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_2294

namespace Levine.ChartWalshPrice.SignedPivot5_2294

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme1 : Scheme 5 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun j => readGuide #[0x590000000000000000000000000000000000000000000000600000407500000000000000000000000000000000000000580000003d0000000000000000000000500000003c0000000000000048000000000000406c0000000000004074000000680000005100000000] (j % 29)

def scheme2 : Scheme 5 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => match j with
      | 1 => 84
      | 7 => 68
      | 23 => 69
      | _ => 0

def scheme3 : Scheme 5 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => readGuide #[0x5d0000008100000000000000780000005c000000000000008800000000000000710000000000000070000000790000000000000080] (j % 14)

def scheme4 : Scheme 5 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun j => readGuide #[0x400400000000000000a000000090000000a800000000000000640000400c000000000000009800004034] (j % 11)

def scheme5 : Scheme 5 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun j => readGuide #[0x4044000000b8000000b00000403c00004014] (j % 5)

def scheme8 : Scheme 5 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => readGuide #[0xc00000404c000000d00000402c000000d800000000000000c800000000] (j % 9)

def scheme10 : Scheme 5 := ⟨[10], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr10 : ℕ → ℕ := fun j => readGuide #[0x40540000408400006004000000000000600c000000f8000000e8000000000000000000000000000000e000000000000000f000000000] (j % 18)

def scheme12 : Scheme 5 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr12 : ℕ → ℕ := fun j => match j with
      | 9 => 16476
      | 15 => 16412
      | 19 => 256
      | _ => 0

def scheme13 : Scheme 5 := ⟨[13], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr13 : ℕ → ℕ := fun j => readGuide #[0x8004000000000000000000004024000000000000004c0000011000000000000000000000407c000040640000010800000118] (j % 13)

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
def addr19 : ℕ → ℕ := fun j => match j with
      | 758 => 4
      | _ => 0

def scheme21 : Scheme 10 := ⟨[2, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr21 : ℕ → ℕ := fun _ => 0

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
def addr24 : ℕ → ℕ := fun j => readGuide #[0x200c00000000000000000000000800002014000000000000200400000000000000000000201c000000000000003400000000] (j % 15)

def scheme25 : Scheme 10 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr25 : ℕ → ℕ := fun _ => 0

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
def addr30 : ℕ → ℕ := fun j => match j with
      | 238 => 16
      | 567 => 12
      | _ => 0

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
def addr32 : ℕ → ℕ := fun j => match j with
      | 174 => 24
      | 238 => 32
      | 366 => 40
      | _ => 0

def scheme33 : Scheme 10 := ⟨[5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr33 : ℕ → ℕ := fun j => match j with
      | 571 => 48
      | _ => 0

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
def addr35 : ℕ → ℕ := fun j => match j with
      | 881 => 28
      | _ => 0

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
def addr37 : ℕ → ℕ := fun _ => 0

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
def addr43 : ℕ → ℕ := fun j => match j with
      | 291 => 56
      | 310 => 20
      | _ => 0

def scheme48 : Scheme 10 := ⟨[3, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr48 : ℕ → ℕ := fun j => match j with
      | 291 => 64
      | 870 => 36
      | 893 => 44
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [9, 14, 15, 16], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [11, 1, 15, 14, 17], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0, 14, 15, 9, 18, 19, 20], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [9, 15, 5, 18, 20, 21], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [9, 15, 4, 1, 18, 21, 20], addr5⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [9, 14, 0, 15, 22], addr8⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [9, 14, 8, 0, 15], addr10⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [9, 10, 14, 0, 1, 15, 23], addr12⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [9, 14, 0, 22, 15], addr13⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 1, 14, 15, 16, 2, 3, 17, 4, 18], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [1, 16, 15, 0, 14, 19, 20, 21, 22, 5, 23], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 19, 1, 17, 14, 21, 22, 5, 24, 15], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [1, 17, 20, 19, 0, 23, 14, 5, 22, 21, 6, 25], addr19⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [1, 14, 0, 20, 26, 17, 16, 23, 22, 15, 21], addr21⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 21, 1, 14, 6, 3, 27], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 1, 16, 20, 14, 17, 28, 29, 7, 4, 15, 30], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [0, 17, 1, 20, 4, 19, 16, 28, 14, 3], addr25⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [0, 21, 20, 5, 22, 4, 28, 3, 14, 19], addr28⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [0, 17, 3, 16, 6, 15, 8, 27, 22, 31], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [1, 14, 9, 17, 5, 22, 27, 10, 32, 15, 23], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [9, 14, 33, 7, 17, 1, 28, 15, 5, 19, 22, 11, 34], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [9, 14, 1, 20, 4, 32, 10, 8, 15, 35], addr32⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [9, 14, 17, 0, 1, 22, 7, 35, 36, 5, 31, 16, 23, 37, 38], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [9, 14, 1, 5, 21, 0, 19, 37, 29], addr34⟩⟩
  | 35 => ⟨10, some ⟨scheme35, [9, 14, 1, 20, 16, 32, 22, 4, 8, 34, 39, 11, 17, 12], addr35⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [9, 14, 33, 0, 17, 19, 22, 1, 20], addr36⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [0, 21, 10, 14, 1, 5, 9, 7], addr37⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [0, 14, 1, 11, 26, 10, 22, 40], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [0, 17, 8, 14, 4, 22, 11, 13, 39], addr43⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [0, 17, 10, 14, 9, 15, 39, 21, 8, 29], addr48⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xa005000000470100004602000045040000440800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004310]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 3, 1, 0, 2, 1, 3, 1, 2], [(8, 5), (8, 2), (6, 7), (6, 3), (6, 2), (1, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_2294

namespace Levine.ChartWalshPrice.SignedPivot5_2294

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 2294 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2294
