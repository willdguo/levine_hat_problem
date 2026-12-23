import Levine.ChartWalshData.SignedPivot3_507Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_507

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
      | 1 => 16408
      | 5 => 16409
      | _ => 0

def scheme2 : Scheme 3 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => match j with
      | 4 => 32792
      | _ => 0

def scheme3 : Scheme 3 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => match j with
      | 4 => 112
      | _ => 0

def scheme6 : Scheme 3 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun j => match j with
      | 4 => 128
      | _ => 0

def scheme7 : Scheme 3 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr7 : ℕ → ℕ := fun j => match j with
      | 0 => 144
      | 1 => 16392
      | 4 => 160
      | 5 => 16393
      | _ => 0

def scheme8 : Scheme 3 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => match j with
      | 4 => 176
      | _ => 0

def scheme11 : Scheme 3 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr11 : ℕ → ℕ := fun j => match j with
      | 1 => 192
      | 5 => 16424
      | _ => 0

def scheme14 : Scheme 3 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr14 : ℕ → ℕ := fun j => match j with
      | 4 => 32776
      | _ => 0

def scheme16 : Scheme 6 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr16 : ℕ → ℕ := fun j => match j with
      | 29 => 72
      | 53 => 232
      | 61 => 88
      | _ => 0

def scheme18 : Scheme 6 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr18 : ℕ → ℕ := fun j => match j with
      | 28 => 104
      | 39 => 105
      | _ => 0

def scheme19 : Scheme 6 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr19 : ℕ → ℕ := fun _ => 0

def scheme20 : Scheme 6 := ⟨[3, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr20 : ℕ → ℕ := fun j => match j with
      | 26 => 120
      | 30 => 16
      | 51 => 8
      | 62 => 136
      | _ => 0

def scheme22 : Scheme 6 := ⟨[1, 6], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr22 : ℕ → ℕ := fun j => match j with
      | 26 => 152
      | 58 => 153
      | _ => 0

def scheme23 : Scheme 6 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr23 : ℕ → ℕ := fun j => match j with
      | 26 => 216
      | 58 => 217
      | _ => 0

def scheme24 : Scheme 6 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr24 : ℕ → ℕ := fun j => match j with
      | 35 => 32
      | 39 => 48
      | 60 => 328
      | 63 => 330
      | _ => 0

def scheme26 : Scheme 6 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr26 : ℕ → ℕ := fun j => match j with
      | 30 => 248
      | 58 => 251
      | _ => 0

def scheme27 : Scheme 6 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr27 : ℕ → ℕ := fun j => readGuide #[0x4000000000000000a80000000000000000000000b8000001180000016800000000] (j % 9)

def scheme28 : Scheme 6 := ⟨[1, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr28 : ℕ → ℕ := fun j => readGuide #[0x600000018800000028000000500000001800000000000000000000000000000158000000000000010800000000000000000000000000000000] (j % 15)

def scheme36 : Scheme 6 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr36 : ℕ → ℕ := fun j => match j with
      | 19 => 56
      | 43 => 58
      | 47 => 57
      | 55 => 59
      | _ => 0

def scheme38 : Scheme 6 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr38 : ℕ → ℕ := fun _ => 0

def scheme39 : Scheme 6 := ⟨[7, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr39 : ℕ → ℕ := fun _ => 0

def scheme40 : Scheme 6 := ⟨[4, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr40 : ℕ → ℕ := fun j => match j with
      | 3 => 296
      | 28 => 299
      | 31 => 376
      | 59 => 379
      | _ => 0

def scheme41 : Scheme 6 := ⟨[5, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr41 : ℕ → ℕ := fun j => match j with
      | 42 => 312
      | 46 => 315
      | _ => 0

def scheme50 : Scheme 6 := ⟨[1, 14], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr50 : ℕ → ℕ := fun j => match j with
      | 25 => 200
      | 26 => 202
      | 58 => 203
      | 61 => 201
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨3, some ⟨scheme1, [2, 1, 3], addr1⟩⟩
  | 2 => ⟨3, some ⟨scheme2, [2, 1, 3, 4], addr2⟩⟩
  | 3 => ⟨3, some ⟨scheme3, [2, 1, 4, 5], addr3⟩⟩
  | 6 => ⟨3, some ⟨scheme6, [2, 1, 4, 6], addr6⟩⟩
  | 7 => ⟨3, some ⟨scheme7, [2], addr7⟩⟩
  | 8 => ⟨3, some ⟨scheme8, [2, 1, 4, 7], addr8⟩⟩
  | 11 => ⟨3, some ⟨scheme11, [2, 1, 8], addr11⟩⟩
  | 14 => ⟨3, some ⟨scheme14, [2, 1, 4, 9], addr14⟩⟩
  | 16 => ⟨6, some ⟨scheme16, [0, 2, 3, 4, 5, 6, 7], addr16⟩⟩
  | 18 => ⟨6, some ⟨scheme18, [0, 3, 8, 1, 9, 10, 11, 12, 13, 14], addr18⟩⟩
  | 19 => ⟨6, some ⟨scheme19, [0, 3, 1, 2, 5, 15, 16, 17], addr19⟩⟩
  | 20 => ⟨6, some ⟨scheme20, [0, 3, 2, 18, 9, 14, 19, 20, 21], addr20⟩⟩
  | 22 => ⟨6, some ⟨scheme22, [0, 22, 1, 3, 9, 7, 17], addr22⟩⟩
  | 23 => ⟨6, some ⟨scheme23, [0, 5, 4, 9, 3, 23, 6, 7, 21], addr23⟩⟩
  | 24 => ⟨6, some ⟨scheme24, [0, 19, 11, 14, 15, 24, 25, 26], addr24⟩⟩
  | 26 => ⟨6, some ⟨scheme26, [0, 3, 5, 25, 27, 2, 21, 28], addr26⟩⟩
  | 27 => ⟨6, some ⟨scheme27, [0, 22, 5, 29, 10, 3, 30, 31], addr27⟩⟩
  | 28 => ⟨6, some ⟨scheme28, [0, 22, 2, 9, 11, 32, 33], addr28⟩⟩
  | 36 => ⟨6, some ⟨scheme36, [0, 22, 1, 3, 12, 32], addr36⟩⟩
  | 38 => ⟨6, some ⟨scheme38, [0, 8, 1, 33, 23, 19, 9], addr38⟩⟩
  | 39 => ⟨6, some ⟨scheme39, [0, 3, 9, 31, 22, 34, 15, 23, 35], addr39⟩⟩
  | 40 => ⟨6, some ⟨scheme40, [0, 8, 11, 24, 33, 26, 36], addr40⟩⟩
  | 41 => ⟨6, some ⟨scheme41, [0, 3, 15, 2, 31, 27, 30, 21], addr41⟩⟩
  | 50 => ⟨6, some ⟨scheme50, [0, 5, 35, 7, 23], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x2]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 3 :=
  ⟨[1], [(6, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot3_507


namespace Levine.ChartWalshPrice.SignedPivot3_507

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 507 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_507


namespace Levine.ChartWalshPrice.SignedPivot3_507

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 3 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(6, 5), (6, 2), (6, 1), (6, 0), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot3_507


namespace Levine.ChartWalshPrice.SignedPivot3_507

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 507 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_507
