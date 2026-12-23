import Levine.ChartWalshData.SignedPivot5_4311Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot5_4311

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme1 : Scheme 5 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun j => readGuide #[0xc200000000000000e2000000c000000100000000e000000000] (j % 9)

def scheme2 : Scheme 5 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun _ => 0

def scheme3 : Scheme 5 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => match j with
      | 3 => 288
      | 15 => 295
      | _ => 0

def scheme6 : Scheme 5 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun j => match j with
      | 2 => 320
      | 14 => 325
      | 28 => 352
      | _ => 0

def scheme7 : Scheme 5 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr7 : ℕ → ℕ := fun j => readGuide #[0x1a2000001e00000000000000000000000000000000000000000000000000000000000000000000001c000000180000001a0000001c200000182] (j % 15)

def scheme8 : Scheme 5 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 512
      | 14 => 517
      | _ => 0

def scheme14 : Scheme 5 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr14 : ℕ → ℕ := fun _ => 0

def scheme16 : Scheme 10 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr16 : ℕ → ℕ := fun j => match j with
      | 106 => 16
      | 835 => 176
      | 847 => 208
      | _ => 0

def scheme18 : Scheme 10 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr18 : ℕ → ℕ := fun j => readGuide #[0xf1000000f0000000f2000000000000003200000030] (j % 6)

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
def addr20 : ℕ → ℕ := fun j => readGuide #[0x7000000000000001100000000000000050000000000000000000000000000000000000015000000000000000000000013000000000] (j % 14)

def scheme22 : Scheme 10 := ⟨[1, 6], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr22 : ℕ → ℕ := fun j => match j with
      | 554 => 368
      | 655 => 371
      | 771 => 372
      | 934 => 370
      | _ => 0

def scheme23 : Scheme 10 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr23 : ℕ → ℕ := fun j => readGuide #[0x19400000000000000000000000000000193000000000000000000000190000000000000000000000000000000000000000000000000000000000000000000000000000001b200000000000002930000000000000000000001b4000000000000000000000000000001b30000000000000292000001b000000000000002940000000000000192000000000000002000000290] (j % 38)

def scheme24 : Scheme 10 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr24 : ℕ → ℕ := fun j => readGuide #[0x1f6000001f5000001d50000000000000000000001f400000000000001d6000001d00000000000000000000001f000000000] (j % 13)

def scheme26 : Scheme 10 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr26 : ℕ → ℕ := fun j => match j with
      | 698 => 64
      | _ => 0

def scheme38 : Scheme 10 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr38 : ℕ → ℕ := fun j => match j with
      | 695 => 96
      | 699 => 101
      | _ => 0

def scheme39 : Scheme 10 := ⟨[7, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr39 : ℕ → ℕ := fun j => readGuide #[0x2140000023000000210000000000000023200000000000000000000021700000000000002120000000000000000000000000000000000000237000000000000000000000000000000000000023500000216000000000000021500000231000000000000000000000236000000000000000000000211000002130000000000000000000000000000023300000234000000000000000000000000] (j % 43)

def scheme40 : Scheme 10 := ⟨[4, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr40 : ℕ → ℕ := fun j => match j with
      | 246 => 144
      | 327 => 592
      | 331 => 151
      | 374 => 599
      | _ => 0

def scheme41 : Scheme 10 := ⟨[5, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr41 : ℕ → ℕ := fun j => match j with
      | 783 => 128
      | 787 => 160
      | _ => 0

def scheme50 : Scheme 10 := ⟨[1, 14], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr50 : ℕ → ℕ := fun j => readGuide #[0x271000000000000027000000272000000000000027600000000000000000000027400000277000000000000000000000273] (j % 13)

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [1, 9, 6, 3], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [1, 9], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [1, 9], addr3⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [1, 9], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [9, 0, 1], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [1, 9, 0], addr8⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [1, 9, 2], addr14⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 9, 1, 2, 10, 3, 11, 12, 13, 4, 5, 14], addr16⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 1, 9, 11, 10, 2, 6], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [1, 9, 0, 11, 2, 14], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [0, 9, 2, 10, 4, 14, 15, 5, 16, 11, 1, 17, 18], addr20⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [0, 9, 1, 5, 19, 3, 14, 11, 10], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 9, 1, 17, 11, 10, 14, 7], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [1, 0, 9, 20, 10, 11, 6], addr24⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [1, 0, 9, 2, 21, 5, 15, 22, 23, 24, 25, 26], addr26⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [0, 9, 14, 2, 22, 16, 1], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [0, 14, 1, 19, 27], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [0, 11, 1, 14, 10, 7, 18, 28, 29, 8, 2, 3, 30, 17], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [2, 9, 1, 6, 19, 14, 11, 23], addr41⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [0, 14, 1, 3, 10, 11, 2], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x221000000470100004602000045040000440800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004310]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1], [(7, 6), (6, 7), (6, 4), (7, 6), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_4311


namespace Levine.ChartWalshPrice.SignedPivot5_4311

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 4311 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_4311


namespace Levine.ChartWalshPrice.SignedPivot5_4311

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 1, 0, 3, 1, 2, 3, 0, 1, 0, 2], [(6, 4), (4, 7), (4, 6), (6, 4), (3, 2), (3, 1), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_4311


namespace Levine.ChartWalshPrice.SignedPivot5_4311

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 4311 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_4311
