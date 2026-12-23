import Levine.ChartWalshData.SignedPivot3_729Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_729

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
      | 2 => 88
      | _ => 0

def scheme2 : Scheme 3 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => match j with
      | 4 => 16388
      | _ => 0

def scheme3 : Scheme 3 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => match j with
      | 0 => 24580
      | 4 => 16396
      | _ => 0

def scheme4 : Scheme 3 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun _ => 0

def scheme6 : Scheme 3 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun j => match j with
      | 0 => 24604
      | 4 => 24596
      | _ => 0

def scheme7 : Scheme 3 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr7 : ℕ → ℕ := fun j => match j with
      | 0 => 24588
      | _ => 0

def scheme8 : Scheme 3 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 96
      | _ => 0

def scheme11 : Scheme 3 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr11 : ℕ → ℕ := fun _ => 0

def scheme14 : Scheme 3 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr14 : ℕ → ℕ := fun j => match j with
      | 2 => 104
      | 4 => 16404
      | _ => 0

def scheme16 : Scheme 6 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr16 : ℕ → ℕ := fun _ => 0

def scheme17 : Scheme 6 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr17 : ℕ → ℕ := fun j => match j with
      | 27 => 84
      | _ => 0

def scheme18 : Scheme 6 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr18 : ℕ → ℕ := fun j => match j with
      | 27 => 8196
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
      | 24 => 20
      | _ => 0

def scheme21 : Scheme 6 := ⟨[2, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr21 : ℕ → ℕ := fun j => match j with
      | 1 => 100
      | _ => 0

def scheme22 : Scheme 6 := ⟨[1, 6], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr22 : ℕ → ℕ := fun j => match j with
      | 3 => 108
      | 4 => 8212
      | 27 => 116
      | _ => 0

def scheme23 : Scheme 6 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr23 : ℕ → ℕ := fun j => match j with
      | 27 => 44
      | 36 => 8204
      | _ => 0

def scheme24 : Scheme 6 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr24 : ℕ → ℕ := fun j => readGuide #[0x1c00000000000000240000000000000000000000250000003500000034000000000000001d] (j % 10)

def scheme26 : Scheme 6 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr26 : ℕ → ℕ := fun j => match j with
      | 12 => 4
      | 44 => 8
      | _ => 0

def scheme27 : Scheme 6 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr27 : ℕ → ℕ := fun j => match j with
      | 1 => 16
      | 36 => 8236
      | 44 => 24
      | _ => 0

def scheme28 : Scheme 6 := ⟨[1, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr28 : ℕ → ℕ := fun j => match j with
      | 20 => 32
      | _ => 0

def scheme29 : Scheme 6 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr29 : ℕ → ℕ := fun _ => 0

def scheme32 : Scheme 6 := ⟨[7, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr32 : ℕ → ℕ := fun j => match j with
      | 8 => 40
      | _ => 0

def scheme36 : Scheme 6 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr36 : ℕ → ℕ := fun j => match j with
      | 4 => 48
      | 8 => 56
      | 24 => 57
      | _ => 0

def scheme37 : Scheme 6 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr37 : ℕ → ℕ := fun j => match j with
      | 20 => 64
      | _ => 0

def scheme38 : Scheme 6 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr38 : ℕ → ℕ := fun j => readGuide #[0x4d0000003d000000000000201c0000004c0000003c] (j % 6)

def scheme39 : Scheme 6 := ⟨[7, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr39 : ℕ → ℕ := fun j => match j with
      | 3 => 92
      | 40 => 93
      | _ => 0

def scheme40 : Scheme 6 := ⟨[4, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr40 : ℕ → ℕ := fun j => match j with
      | 3 => 12
      | 5 => 132
      | 13 => 124
      | _ => 0

def scheme41 : Scheme 6 := ⟨[5, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr41 : ℕ → ℕ := fun j => match j with
      | 4 => 8228
      | 24 => 72
      | 40 => 68
      | 50 => 80
      | _ => 0

def scheme50 : Scheme 6 := ⟨[1, 14], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr50 : ℕ → ℕ := fun _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨3, some ⟨scheme1, [13, 3, 14], addr1⟩⟩
  | 2 => ⟨3, some ⟨scheme2, [14, 15, 3, 16], addr2⟩⟩
  | 3 => ⟨3, some ⟨scheme3, [15, 17], addr3⟩⟩
  | 4 => ⟨3, some ⟨scheme4, [15, 3, 17, 18], addr4⟩⟩
  | 6 => ⟨3, some ⟨scheme6, [13, 3], addr6⟩⟩
  | 7 => ⟨3, some ⟨scheme7, [13, 3, 19], addr7⟩⟩
  | 8 => ⟨3, some ⟨scheme8, [13, 3, 19], addr8⟩⟩
  | 11 => ⟨3, some ⟨scheme11, [15, 3, 17, 20, 21], addr11⟩⟩
  | 14 => ⟨3, some ⟨scheme14, [13, 3], addr14⟩⟩
  | 16 => ⟨6, some ⟨scheme16, [0, 13, 1, 14, 15, 16, 2, 17], addr16⟩⟩
  | 17 => ⟨6, some ⟨scheme17, [0, 13, 18, 1, 3, 14], addr17⟩⟩
  | 18 => ⟨6, some ⟨scheme18, [0, 13, 19, 20, 3, 16, 4, 5], addr18⟩⟩
  | 19 => ⟨6, some ⟨scheme19, [0, 20, 14, 13, 21, 19, 22, 23, 24], addr19⟩⟩
  | 20 => ⟨6, some ⟨scheme20, [0, 13, 25, 3, 21, 16], addr20⟩⟩
  | 21 => ⟨6, some ⟨scheme21, [5, 13, 19, 16, 20, 21, 1, 6, 7, 26, 27], addr21⟩⟩
  | 22 => ⟨6, some ⟨scheme22, [1, 16, 3, 21, 28, 19, 29], addr22⟩⟩
  | 23 => ⟨6, some ⟨scheme23, [5, 16, 30, 1, 31, 19, 32, 33, 34], addr23⟩⟩
  | 24 => ⟨6, some ⟨scheme24, [0, 13, 16, 20, 33, 8, 35], addr24⟩⟩
  | 26 => ⟨6, some ⟨scheme26, [0, 20, 36, 28, 30, 9, 25], addr26⟩⟩
  | 27 => ⟨6, some ⟨scheme27, [5, 20, 32, 13, 16, 37, 15, 33, 38, 39], addr27⟩⟩
  | 28 => ⟨6, some ⟨scheme28, [0, 16, 32, 37, 25, 1, 19], addr28⟩⟩
  | 29 => ⟨6, some ⟨scheme29, [0, 36, 20, 25, 19, 10], addr29⟩⟩
  | 32 => ⟨6, some ⟨scheme32, [0, 16, 37, 19, 40, 10, 32, 21], addr32⟩⟩
  | 36 => ⟨6, some ⟨scheme36, [0, 20, 41, 37, 42, 4, 31, 11, 43, 44], addr36⟩⟩
  | 37 => ⟨6, some ⟨scheme37, [10, 16, 40, 0, 31, 15], addr37⟩⟩
  | 38 => ⟨6, some ⟨scheme38, [1, 16, 30, 12, 4, 44], addr38⟩⟩
  | 39 => ⟨6, some ⟨scheme39, [1, 16, 12, 28, 5, 35, 15, 14, 31, 45], addr39⟩⟩
  | 40 => ⟨6, some ⟨scheme40, [0, 16, 46, 1, 47, 3, 5], addr40⟩⟩
  | 41 => ⟨6, some ⟨scheme41, [1, 36, 30, 12, 47, 16, 9, 22, 44, 48], addr41⟩⟩
  | 50 => ⟨6, some ⟨scheme50, [16, 3, 30, 31, 49, 1, 15, 44], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x7100000045010000440200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004304]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 3 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0, 1], [(6, 4), (6, 2), (6, 1), (5, 4), (3, 2), (3, 1), (3, 0), (2, 0), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot3_729


namespace Levine.ChartWalshPrice.SignedPivot3_729

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 729 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_729


namespace Levine.ChartWalshPrice.SignedPivot3_729

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage0 : Star.test rotation3 plan pool guard hints bank ⟨0, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage1 : Star.test rotation3 plan pool guard hints bank ⟨1, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage2 : Star.test rotation3 plan pool guard hints bank ⟨2, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage3 : Star.test rotation3 plan pool guard hints bank ⟨3, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage4 : Star.test rotation3 plan pool guard hints bank ⟨4, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage6 : Star.test rotation3 plan pool guard hints bank ⟨6, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage7 : Star.test rotation3 plan pool guard hints bank ⟨7, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage8 : Star.test rotation3 plan pool guard hints bank ⟨8, by decide⟩ = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_729


namespace Levine.ChartWalshPrice.SignedPivot3_729

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage11 : Star.test rotation3 plan pool guard hints bank ⟨11, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage14 : Star.test rotation3 plan pool guard hints bank ⟨14, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage16 : Star.test rotation3 plan pool guard hints bank ⟨16, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage17 : Star.test rotation3 plan pool guard hints bank ⟨17, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage18 : Star.test rotation3 plan pool guard hints bank ⟨18, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage19 : Star.test rotation3 plan pool guard hints bank ⟨19, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage20 : Star.test rotation3 plan pool guard hints bank ⟨20, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage21 : Star.test rotation3 plan pool guard hints bank ⟨21, by decide⟩ = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_729
