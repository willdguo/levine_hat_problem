import Levine.ChartWalshData.SignedPivot5_2636Batched.Batch006

namespace Levine.ChartWalshPrice.SignedPivot5_2636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 2636 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_2636

namespace Levine.ChartWalshPrice.SignedPivot5_2636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme1 : Scheme 5 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun j => readGuide #[0x425000001f100000424000001f000000000000000b00000000000000090000001f700000000000001f600000420000000b40000009400000000] (j % 15)

def scheme2 : Scheme 5 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => readGuide #[0x100340000000000000000000004400001005100008014000100500000000000010030000000000000048000008010000004600000000000010057000000000001005600000000] (j % 18)

def scheme3 : Scheme 5 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => readGuide #[0x4c0000000f1000004a4000000f000000210000000d00000050000000000000000f7000004a1000000f6000004a0000000d400000000000004e0] (j % 15)

def scheme4 : Scheme 5 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun j => readGuide #[0x580000000000000000000000000000002d000000000000002b600000116000000000000000000000560000005400000000000000000000002b00000011000000000000000000000000000000000000002300000052000000236000005260001007000000000] (j % 26)

def scheme5 : Scheme 5 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun j => readGuide #[0x2700000000000000256000001560000000000000000000005c0000005a00000000000000000000002500000015000000136000006000000013000000000000005e00000000000000170000000000000000000000000] (j % 22)

def scheme12 : Scheme 5 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr12 : ℕ → ℕ := fun j => readGuide #[0x29100000000000002900000064000010090000000000000062000000293000000000000029200000000000000000000000000000000] (j % 15)

def scheme13 : Scheme 5 := ⟨[13], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr13 : ℕ → ℕ := fun j => readGuide #[0x1b0000006c000000000000006a0000100130000000000010012000000000000000000000000000000000000068000010011000000000001001000000000000100b000000000000001900000000000000660000006e000000662000000000000066300000000] (j % 26)

def scheme16 : Scheme 10 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr16 : ℕ → ℕ := fun j => readGuide #[0x11000000000000001000000000000000000000002000000017000000000000001600000000000000040000000000000000000000000000001500000013000000140000001200000000000000000000002400000000] (j % 23)

def scheme17 : Scheme 10 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr17 : ℕ → ℕ := fun j => readGuide #[0x600000004000000000000000a000000080000000c0000000000000000000000000] (j % 9)

def scheme18 : Scheme 10 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr18 : ℕ → ℕ := fun j => readGuide #[0xe00000000000000000000000e4000001000000014000000000000000e60000000000000000000000e2000001200000000000000160] (j % 17)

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
def addr21 : ℕ → ℕ := fun j => readGuide #[0x1a000000000000001860000000000000000000001820000000000000184000000000000018000000000] (j % 11)

def scheme29 : Scheme 10 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr29 : ℕ → ℕ := fun j => readGuide #[0x1e00000020000000000000000000000000000000000000001c00000000000000000000001e1000000000000000000000000000000000000022000000000] (j % 16)

def scheme30 : Scheme 10 := ⟨[5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr30 : ℕ → ℕ := fun j => match j with
      | 238 => 576
      | 455 => 577
      | 469 => 608
      | 655 => 640
      | _ => 0

def scheme33 : Scheme 10 := ⟨[5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr33 : ℕ → ℕ := fun j => readGuide #[0x3400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003200000000000000000000002c0000000000000030000000000000000000000036000000380000002a0000002e000000000] (j % 25)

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
def addr42 : ℕ → ℕ := fun j => readGuide #[0x320000003000000034000000360000000000000000000000350000003700000050000003a00000005400000033000000310000000000000000] (j % 15)

def scheme43 : Scheme 10 := ⟨[3, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr43 : ℕ → ℕ := fun j => match j with
      | 463 => 960
      | _ => 0

def scheme49 : Scheme 10 := ⟨[2, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr49 : ℕ → ℕ := fun j => readGuide #[0x1d300000000000001d200000000000004000000000000000070000001d4000001d1000001d5000001d000000074000000000000000000000000000001d600000000000001d7000000000000000000000000000003e00000000000000000000000000000000000000000000003e4] (j % 31)

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0, 1, 6], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0, 6, 2], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0, 6, 3], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0, 7], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [0, 6], addr5⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [0, 6, 4], addr12⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [0, 6], addr13⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 6, 1, 7], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 8, 9, 10, 1, 11, 12, 13, 14, 15, 16, 17, 18], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 7, 19, 15, 20, 21, 22, 23, 24, 11, 8, 2, 25, 16, 10, 26, 17, 6, 18], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 8, 10, 15, 27, 11, 7, 3, 28, 16, 29, 17, 12, 26, 30, 31, 32, 33], addr19⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [0, 7, 15, 21, 19, 34, 35, 12, 2, 10, 11, 36, 37, 38, 8, 39, 40, 41, 42], addr21⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [0, 12, 7, 14, 4, 17, 23, 43, 13, 44, 45, 25, 46, 47, 8, 42, 48], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [0, 15, 45, 7, 4, 10, 16, 49, 19, 1, 8, 17, 20, 27, 46, 47, 50], addr30⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [0, 11, 8, 15, 7, 27, 13, 12, 19, 45, 17, 41, 43, 51, 52], addr33⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [0, 8, 15, 12, 25, 28, 6, 10, 13], addr37⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [0, 14, 11, 15, 45, 5, 4, 36], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [0, 8, 53, 49, 12, 3, 6, 5, 11], addr43⟩⟩
  | 49 => ⟨10, some ⟨scheme49, [0, 12, 53, 7, 6, 2, 54, 11], addr49⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x18011000000470100004602000045040000440800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004310]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[2], [(6, 5), (5, 6), (6, 5), (3, 2), (2, 3), (3, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot5_2636

namespace Levine.ChartWalshPrice.SignedPivot5_2636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 2636 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2636

namespace Levine.ChartWalshPrice.SignedPivot5_2636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 3, 1, 0, 2], [(8, 7), (7, 8), (7, 5), (8, 7), (6, 5), (5, 6), (6, 5), (3, 2), (2, 3), (3, 2), (1, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_2636

namespace Levine.ChartWalshPrice.SignedPivot5_2636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 2636 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2636

namespace Levine.ChartWalshPrice.SignedPivot5_2636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(8, 6), (8, 5), (7, 6), (7, 5), (1, 3), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot5_2636
