import Levine.ChartWalshData.SignedPivot5_2677Batched.Batch005

namespace Levine.ChartWalshPrice.SignedPivot5_2677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 2677 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_2677

namespace Levine.ChartWalshPrice.SignedPivot5_2677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme1 : Scheme 5 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun j => match j with
      | 7 => 256
      | 27 => 261
      | 28 => 288
      | 29 => 32784
      | _ => 0

def scheme2 : Scheme 5 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => match j with
      | 5 => 112
      | 6 => 320
      | 26 => 325
      | _ => 0

def scheme3 : Scheme 5 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => match j with
      | 7 => 352
      | 27 => 357
      | _ => 0

def scheme4 : Scheme 5 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun j => match j with
      | 11 => 65584
      | 15 => 65586
      | 19 => 65588
      | 23 => 65590
      | _ => 0

def scheme5 : Scheme 5 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun j => readGuide #[0x1001400000000000001a000000180000100120000000000010016000000000001001000000000] (j % 10)

def scheme8 : Scheme 5 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => match j with
      | 3 => 65616
      | 25 => 65648
      | 29 => 448
      | 31 => 65617
      | _ => 0

def scheme12 : Scheme 5 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr12 : ℕ → ℕ := fun j => match j with
      | 25 => 32816
      | _ => 0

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
def addr18 : ℕ → ℕ := fun j => readGuide #[0x1700000016000000000000004000000015000000140000000500000000000000130000001200000000000000000000001100000010000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000] (j % 31)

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
def addr21 : ℕ → ℕ := fun j => readGuide #[0x600000003500000031000000340000003000000080000000000000000000000037000000330000003600000032000000000000000000000000] (j % 15)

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
def addr24 : ℕ → ℕ := fun j => readGuide #[0xc0000000c500000000000000a00000005100000000000000c40000005000000054000000a1000000c100000000000000a5000000a400000000000000550000000000000000000000000000000000000000] (j % 21)

def scheme25 : Scheme 10 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr25 : ℕ → ℕ := fun _ => 0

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
def addr42 : ℕ → ℕ := fun j => match j with
      | 613 => 224
      | _ => 0

def scheme43 : Scheme 10 := ⟨[3, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr43 : ℕ → ℕ := fun _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [2, 5, 6, 7], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [2, 0, 5, 8], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [2, 5, 9], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [2, 4, 5, 10], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [2, 9, 11], addr5⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [2, 9, 12, 5, 13, 14], addr8⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [2, 9, 15, 12, 11], addr12⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 5, 1, 6, 7, 8, 9, 10, 11], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 5, 2], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 5, 2, 9, 11, 12, 6, 3, 13, 14], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [2, 5], addr19⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [0, 2, 5, 6, 9, 15, 11, 12, 13, 14, 16, 17], addr21⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [2, 5], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 2, 9, 18, 19, 16, 6, 20, 21], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [2, 5], addr25⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [2, 5], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [2, 5], addr30⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [2, 5], addr37⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [0, 2, 22, 20, 23, 24, 5, 7], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [2, 5], addr43⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x2]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(8, 5), (7, 5), (6, 5), (1, 3), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot5_2677

namespace Levine.ChartWalshPrice.SignedPivot5_2677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 2677 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2677

namespace Levine.ChartWalshPrice.SignedPivot5_2677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 3, 1, 0, 2, 1, 3, 1, 2], [(8, 7), (7, 8), (7, 5), (8, 7), (6, 8), (6, 7), (6, 5), (6, 3), (1, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_2677

namespace Levine.ChartWalshPrice.SignedPivot5_2677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 2677 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2677

namespace Levine.ChartWalshPrice.SignedPivot5_2677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 3, 1, 2, 3, 0, 1, 0, 3, 1, 2], [(8, 5), (7, 5), (6, 8), (6, 7), (6, 5), (6, 3), (1, 3), (1, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_2677
