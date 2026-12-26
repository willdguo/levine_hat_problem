import Levine.ChartWalshData.SignedPivot5_2897Batched.Batch007

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2897) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2897

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_2897

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 2897 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_2897

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme1 : Scheme 5 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun j => readGuide #[0x4c00000003000008011000001900000801000000000000001710000000000000170000000000000000000000000000000000000000000008051000100300000805000000150000004a100000000000004a000000000000002110000048000000210000000000000000000000010000004c100010050] (j % 30)

def scheme2 : Scheme 5 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => readGuide #[0x180100000000000000000000004e200008030000000000000000000010072000000000001007000000000000000000000050000000000000100920000050200010090000004e0000002320000000000000230000001b0000001b2] (j % 23)

def scheme3 : Scheme 5 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => readGuide #[0x730000056000000256000000000000007600000000000180500000005300000000000000000000054000000056000000000000000000000254000001d00000007400000000000002500000000000000070000000000000807000000054000005200000000000000000000000500000025300000580] (j % 30)

def scheme6 : Scheme 5 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun j => readGuide #[0x5a00000000000000000000100d100008094000100d0000000000000000000008090000005c100008092000005c000000090000002710000809700000270000000000000000000010010] (j % 22)

def scheme8 : Scheme 5 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => readGuide #[0x5e100000294000005e0000000000000000000000290000101110000029200010110000100b00000060100000297000006000000000000000000000000b0] (j % 22)

def scheme11 : Scheme 5 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr11 : ℕ → ℕ := fun j => readGuide #[0xf3000000000000011600000680000000f60000000000000660000000d3000000000000000000000130000000d600000000000000000000011400000640000000f4000006200000011000000000000000f00000000000000000000000d4000180300000000000000000000000d000000113000001f0] (j % 30)

def scheme14 : Scheme 5 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr14 : ℕ → ℕ := fun j => readGuide #[0x200100000000000000000000006a1000002b4000006a00000000000000000000002b0000100f1000002b2000100f000000000000006c1000002b7000006c0000000000000000000000000] (j % 22)

def scheme16 : Scheme 10 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr16 : ℕ → ℕ := fun j => match j with
      | 262 => 32
      | 614 => 64
      | 630 => 96
      | 921 => 128
      | _ => 0

def scheme18 : Scheme 10 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr18 : ℕ → ℕ := fun j => readGuide #[0xc0000000c1000000000000000000000000000000a3000000a0000000a2] (j % 11)

def scheme19 : Scheme 10 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr19 : ℕ → ℕ := fun j => match j with
      | 238 => 224
      | _ => 0

def scheme22 : Scheme 10 := ⟨[1, 6], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr22 : ℕ → ℕ := fun j => readGuide #[0x16100000100000000000000014100000000000001400000000000000101000000000000000000000000000001030000000000000000000000000000012100000000000001200000000000000102000001630000000000000000000000000000000000000000000000000000000000000162000001600000000000000000000000000000000000000000] (j % 35)

def scheme23 : Scheme 10 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr23 : ℕ → ℕ := fun j => readGuide #[0x1810000000000000180000001c000000000000001e0000001e4000000000000000000000000000001c5000000000000000000000000000001a100000000000001a0000001c100000000000001e1000001c400000000000001e5000000000000000000000000] (j % 26)

def scheme24 : Scheme 10 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr24 : ℕ → ℕ := fun j => match j with
      | 499 => 512
      | 504 => 516
      | 1000 => 544
      | 1011 => 548
      | _ => 0

def scheme26 : Scheme 10 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr26 : ℕ → ℕ := fun j => match j with
      | 494 => 576
      | 1022 => 608
      | _ => 0

def scheme27 : Scheme 10 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr27 : ℕ → ℕ := fun j => readGuide #[0x2a000000000000000000000000000000000000003000000000000000280000002c000000320000000000000000000000000000000000000034000000000000002e0] (j % 19)

def scheme36 : Scheme 10 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr36 : ℕ → ℕ := fun j => match j with
      | 63 => 864
      | 745 => 896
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
def addr39 : ℕ → ℕ := fun j => readGuide #[0x3a100000000000003a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e00000000000000000000003e700000000000003c7000003a6000003c600000000000003c00000000000000000000003e10000000000000000000003e6000003a70000000000000000000003c100000000] (j % 37)

def scheme40 : Scheme 10 := ⟨[4, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr40 : ℕ → ℕ := fun j => readGuide #[0x4200000000000000000000004460000042200000400000000000000000000000440000000000000000000000402000000000000000000000000000000000000000000000000000000000000042600000442] (j % 24)

def scheme41 : Scheme 10 := ⟨[5, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr41 : ℕ → ℕ := fun j => match j with
      | 62 => 1120
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0, 5], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0], addr3⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [0], addr6⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0], addr8⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [0, 1], addr11⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [0, 3], addr14⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15], addr16⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 7, 15, 13, 9, 6], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 7, 6, 16, 9, 17], addr19⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [0, 6, 18, 7], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 18, 7], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 7, 6, 13, 12, 19], addr24⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [0, 7, 6, 16, 9, 14, 20], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [0, 6, 7, 9, 15, 1, 21, 22], addr27⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [0, 7, 6, 9, 1, 16, 23, 2], addr36⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [0, 7, 18, 16, 14, 3], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [0, 7, 9, 18], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [0, 6, 3, 9, 7, 24, 12, 25], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [0, 6, 9, 16, 7, 25, 4], addr41⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x28011000000470100004602000045040000440800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004310]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1], [(5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_2897

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 2897 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2897

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 3, 0, 1, 0, 3, 0], [(8, 7), (8, 4), (8, 0), (6, 7), (6, 4), (6, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_2897
