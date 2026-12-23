import Levine.ChartWalshData.SignedPivot3_493Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot3_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme1 : Scheme 3 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun j => match j with
      | 1 => 32776
      | _ => 0

def scheme2 : Scheme 3 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => match j with
      | 1 => 49208
      | 4 => 32824
      | 6 => 49211
      | _ => 0

def scheme3 : Scheme 3 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => match j with
      | 0 => 448
      | 4 => 32808
      | 6 => 32792
      | _ => 0

def scheme4 : Scheme 3 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun j => match j with
      | 1 => 49176
      | 2 => 49178
      | _ => 0

def scheme6 : Scheme 3 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun j => match j with
      | 4 => 464
      | 7 => 49192
      | _ => 0

def scheme8 : Scheme 3 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => match j with
      | 3 => 49160
      | _ => 0

def scheme16 : Scheme 6 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr16 : ℕ → ℕ := fun j => readGuide #[0x403800000000000000a80000000800000000000000000000000000000000000040a800000000000000b8] (j % 13)

def scheme17 : Scheme 6 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr17 : ℕ → ℕ := fun j => readGuide #[0x40080000000000004078000000000000002000000010000000000000000000000030000000000000000000000000000000000000000000000028000000000000000000000018] (j % 18)

def scheme18 : Scheme 6 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr18 : ℕ → ℕ := fun j => readGuide #[0x40b80000000000000060000040c80000005000000040000000480000401800000000] (j % 9)

def scheme19 : Scheme 6 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr19 : ℕ → ℕ := fun j => match j with
      | 2 => 88
      | 7 => 16600
      | 22 => 112
      | 28 => 16601
      | _ => 0

def scheme20 : Scheme 6 := ⟨[3, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr20 : ℕ → ℕ := fun j => readGuide #[0x408a0000000000000090000000800000000000004088000000a2000000c800000000000000a0] (j % 10)

def scheme21 : Scheme 6 := ⟨[2, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr21 : ℕ → ℕ := fun j => readGuide #[0xc00000402b000000b300000038000000000000000000000000000000000000000000000000000000000000003b00000000000000b00000402800000000] (j % 16)

def scheme22 : Scheme 6 := ⟨[1, 6], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr22 : ℕ → ℕ := fun j => readGuide #[0x40480000000000000100000000000000000000000000000000000000000000000000000000f0000000e0000001100000000000000000000000d000000000] (j % 16)

def scheme23 : Scheme 6 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr23 : ℕ → ℕ := fun j => match j with
      | 44 => 288
      | 45 => 104
      | _ => 0

def scheme24 : Scheme 6 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr24 : ℕ → ℕ := fun j => readGuide #[0xdb000000000000000000000000000000000000000000000000000000d80000000000000000000000d900004099000000000000000000000000000000da00004098] (j % 19)

def scheme28 : Scheme 6 := ⟨[1, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr28 : ℕ → ℕ := fun j => readGuide #[0x1400000000000000000000040580000008800000000000000000000000000000133000001300000405b000000000000007b0000007800000000] (j % 15)

def scheme29 : Scheme 6 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr29 : ℕ → ℕ := fun j => match j with
      | 18 => 336
      | _ => 0

def scheme36 : Scheme 6 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr36 : ℕ → ℕ := fun j => match j with
      | 13 => 352
      | 44 => 368
      | 52 => 384
      | _ => 0

def scheme37 : Scheme 6 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr37 : ℕ → ℕ := fun j => readGuide #[0x9800004068000000000000000000000000000001a200000000000000000000406a000000000000019200000190000001a0] (j % 13)

def scheme38 : Scheme 6 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr38 : ℕ → ℕ := fun j => match j with
      | 20 => 432
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨3, some ⟨scheme1, [10, 8, 11, 12], addr1⟩⟩
  | 2 => ⟨3, some ⟨scheme2, [11, 8, 13], addr2⟩⟩
  | 3 => ⟨3, some ⟨scheme3, [10, 8], addr3⟩⟩
  | 4 => ⟨3, some ⟨scheme4, [11, 8, 13, 12], addr4⟩⟩
  | 6 => ⟨3, some ⟨scheme6, [14, 15, 8], addr6⟩⟩
  | 8 => ⟨3, some ⟨scheme8, [16, 8, 12, 17], addr8⟩⟩
  | 16 => ⟨6, some ⟨scheme16, [0, 10, 11, 12, 1, 2, 13, 14, 15, 16, 17, 18], addr16⟩⟩
  | 17 => ⟨6, some ⟨scheme17, [0, 10, 19, 3, 20, 11, 16, 21, 22], addr17⟩⟩
  | 18 => ⟨6, some ⟨scheme18, [3, 10, 0, 23, 11, 17], addr18⟩⟩
  | 19 => ⟨6, some ⟨scheme19, [0, 23, 13, 24, 25, 26, 1, 27], addr19⟩⟩
  | 20 => ⟨6, some ⟨scheme20, [0, 10, 3, 13, 11, 20, 15, 4, 5, 28], addr20⟩⟩
  | 21 => ⟨6, some ⟨scheme21, [0, 10, 13, 14, 11, 17, 2, 5, 6, 29, 30, 31], addr21⟩⟩
  | 22 => ⟨6, some ⟨scheme22, [0, 23, 10, 32, 13, 31, 11, 7, 33, 34], addr22⟩⟩
  | 23 => ⟨6, some ⟨scheme23, [0, 10, 8, 11, 35, 36, 34, 9], addr23⟩⟩
  | 24 => ⟨6, some ⟨scheme24, [8, 10, 23, 37, 35, 36], addr24⟩⟩
  | 28 => ⟨6, some ⟨scheme28, [0, 10, 12, 35, 24, 19, 34], addr28⟩⟩
  | 29 => ⟨6, some ⟨scheme29, [8, 10, 23, 20, 36, 38, 39, 40], addr29⟩⟩
  | 36 => ⟨6, some ⟨scheme36, [0, 24, 10, 35, 27, 41, 42, 43, 44, 45], addr36⟩⟩
  | 37 => ⟨6, some ⟨scheme37, [3, 10, 46, 0, 42, 13, 32, 47], addr37⟩⟩
  | 38 => ⟨6, some ⟨scheme38, [8, 10, 23, 11, 45], addr38⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1000900000045010000440200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004304]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 3 :=
  ⟨[0, 3, 0, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1], [(6, 5), (6, 4), (6, 2), (6, 0), (5, 4), (4, 5), (5, 4), (3, 2), (3, 0), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot3_493


namespace Levine.ChartWalshPrice.SignedPivot3_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 493 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_493


namespace Levine.ChartWalshPrice.SignedPivot3_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 3 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0, 1], [(6, 5), (6, 4), (6, 2), (6, 1), (3, 2), (3, 1), (3, 0), (2, 0), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot3_493


namespace Levine.ChartWalshPrice.SignedPivot3_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 493 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_493
