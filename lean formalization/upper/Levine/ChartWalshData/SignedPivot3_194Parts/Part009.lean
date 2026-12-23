import Levine.ChartWalshData.SignedPivot3_194Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_194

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
      | 2 => 80
      | 4 => 88
      | 5 => 96
      | _ => 0

def scheme3 : Scheme 3 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => match j with
      | 0 => 16396
      | _ => 0

def scheme4 : Scheme 3 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun j => match j with
      | 2 => 104
      | 4 => 105
      | _ => 0

def scheme5 : Scheme 3 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun j => match j with
      | 0 => 16388
      | 4 => 112
      | _ => 0

def scheme7 : Scheme 3 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr7 : ℕ → ℕ := fun j => match j with
      | 1 => 120
      | _ => 0

def scheme8 : Scheme 3 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 128
      | 6 => 136
      | _ => 0

def scheme9 : Scheme 3 := ⟨[9], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr9 : ℕ → ℕ := fun j => match j with
      | 0 => 16404
      | 4 => 144
      | _ => 0

def scheme10 : Scheme 3 := ⟨[10], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr10 : ℕ → ℕ := fun j => match j with
      | 2 => 152
      | 3 => 160
      | 4 => 168
      | _ => 0

def scheme11 : Scheme 3 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr11 : ℕ → ℕ := fun j => match j with
      | 1 => 176
      | _ => 0

def scheme16 : Scheme 6 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr16 : ℕ → ℕ := fun j => match j with
      | 9 => 4
      | 27 => 8236
      | 45 => 8237
      | _ => 0

def scheme17 : Scheme 6 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr17 : ℕ → ℕ := fun j => match j with
      | 63 => 8244
      | _ => 0

def scheme19 : Scheme 6 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr19 : ℕ → ℕ := fun j => match j with
      | 3 => 8196
      | 24 => 8252
      | 40 => 8253
      | 45 => 8197
      | _ => 0

def scheme20 : Scheme 6 := ⟨[3, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr20 : ℕ → ℕ := fun j => match j with
      | 56 => 8260
      | _ => 0

def scheme21 : Scheme 6 := ⟨[2, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr21 : ℕ → ℕ := fun j => match j with
      | 3 => 8204
      | 12 => 8
      | _ => 0

def scheme23 : Scheme 6 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr23 : ℕ → ℕ := fun j => match j with
      | 9 => 76
      | 45 => 8284
      | _ => 0

def scheme24 : Scheme 6 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr24 : ℕ → ℕ := fun j => match j with
      | 60 => 16
      | _ => 0

def scheme25 : Scheme 6 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr25 : ℕ → ℕ := fun j => match j with
      | 3 => 8308
      | 8 => 12
      | 24 => 8212
      | 40 => 24
      | _ => 0

def scheme26 : Scheme 6 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr26 : ℕ → ℕ := fun j => match j with
      | 8 => 20
      | 24 => 8292
      | _ => 0

def scheme27 : Scheme 6 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr27 : ℕ → ℕ := fun j => match j with
      | 1 => 52
      | 3 => 8316
      | 44 => 32
      | _ => 0

def scheme28 : Scheme 6 := ⟨[1, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr28 : ℕ → ℕ := fun j => match j with
      | 37 => 40
      | _ => 0

def scheme29 : Scheme 6 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr29 : ℕ → ℕ := fun j => match j with
      | 50 => 48
      | 52 => 56
      | _ => 0

def scheme30 : Scheme 6 := ⟨[5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr30 : ℕ → ℕ := fun j => match j with
      | 1 => 60
      | 8 => 28
      | _ => 0

def scheme31 : Scheme 6 := ⟨[6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr31 : ℕ → ℕ := fun j => match j with
      | 8 => 36
      | 35 => 64
      | _ => 0

def scheme32 : Scheme 6 := ⟨[7, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr32 : ℕ → ℕ := fun _ => 0

def scheme34 : Scheme 6 := ⟨[4, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr34 : ℕ → ℕ := fun j => match j with
      | 1 => 72
      | 7 => 8300
      | _ => 0

def scheme35 : Scheme 6 := ⟨[7, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr35 : ℕ → ℕ := fun _ => 0

def scheme36 : Scheme 6 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr36 : ℕ → ℕ := fun j => match j with
      | 8 => 44
      | 24 => 8220
      | 40 => 8228
      | _ => 0

def scheme39 : Scheme 6 := ⟨[7, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr39 : ℕ → ℕ := fun j => match j with
      | 5 => 8268
      | 27 => 8269
      | _ => 0

def scheme41 : Scheme 6 := ⟨[5, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr41 : ℕ → ℕ := fun j => match j with
      | 9 => 68
      | 45 => 8276
      | _ => 0

def scheme47 : Scheme 6 := ⟨[4, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr47 : ℕ → ℕ := fun _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨3, some ⟨scheme1, [3, 2, 4, 5], addr1⟩⟩
  | 3 => ⟨3, some ⟨scheme3, [3, 2, 4, 6, 7], addr3⟩⟩
  | 4 => ⟨3, some ⟨scheme4, [8, 2, 9, 10], addr4⟩⟩
  | 5 => ⟨3, some ⟨scheme5, [8, 2, 4, 11], addr5⟩⟩
  | 7 => ⟨3, some ⟨scheme7, [12, 2, 4, 13], addr7⟩⟩
  | 8 => ⟨3, some ⟨scheme8, [14, 2, 15, 16], addr8⟩⟩
  | 9 => ⟨3, some ⟨scheme9, [14, 2, 4, 17], addr9⟩⟩
  | 10 => ⟨3, some ⟨scheme10, [8, 2], addr10⟩⟩
  | 11 => ⟨3, some ⟨scheme11, [8, 2, 4, 7, 13], addr11⟩⟩
  | 16 => ⟨6, some ⟨scheme16, [0, 3, 4, 5, 6, 7], addr16⟩⟩
  | 17 => ⟨6, some ⟨scheme17, [0, 3, 8, 9, 1], addr17⟩⟩
  | 19 => ⟨6, some ⟨scheme19, [0, 3, 10, 6, 11, 9], addr19⟩⟩
  | 20 => ⟨6, some ⟨scheme20, [0, 3, 1, 12, 2, 6], addr20⟩⟩
  | 21 => ⟨6, some ⟨scheme21, [2, 3, 12, 0, 13, 14, 15, 16], addr21⟩⟩
  | 23 => ⟨6, some ⟨scheme23, [0, 3, 12, 17, 18, 7], addr23⟩⟩
  | 24 => ⟨6, some ⟨scheme24, [0, 3, 19, 20, 21, 22, 23, 24], addr24⟩⟩
  | 25 => ⟨6, some ⟨scheme25, [0, 3, 24, 20, 6, 25, 26], addr25⟩⟩
  | 26 => ⟨6, some ⟨scheme26, [0, 3, 6, 20, 19, 27], addr26⟩⟩
  | 27 => ⟨6, some ⟨scheme27, [0, 3, 24, 13, 8, 26, 4], addr27⟩⟩
  | 28 => ⟨6, some ⟨scheme28, [0, 3, 8, 22, 7], addr28⟩⟩
  | 29 => ⟨6, some ⟨scheme29, [3, 2, 12, 0, 1], addr29⟩⟩
  | 30 => ⟨6, some ⟨scheme30, [1, 3, 12, 0, 28, 19, 24], addr30⟩⟩
  | 31 => ⟨6, some ⟨scheme31, [1, 3, 8, 0, 20, 26, 29], addr31⟩⟩
  | 32 => ⟨6, some ⟨scheme32, [2, 3, 12, 1, 30], addr32⟩⟩
  | 34 => ⟨6, some ⟨scheme34, [0, 3, 24, 1, 8, 19], addr34⟩⟩
  | 35 => ⟨6, some ⟨scheme35, [2, 3, 30, 0, 22], addr35⟩⟩
  | 36 => ⟨6, some ⟨scheme36, [0, 3, 30, 18], addr36⟩⟩
  | 39 => ⟨6, some ⟨scheme39, [2, 3, 12, 0, 31, 28, 4], addr39⟩⟩
  | 41 => ⟨6, some ⟨scheme41, [0, 3, 12, 13, 20, 28, 8, 9, 32], addr41⟩⟩
  | 47 => ⟨6, some ⟨scheme47, [0, 3, 8, 33, 34], addr47⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xb900000045010000440200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004304]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 3 :=
  ⟨[0, 1, 0, 2, 1, 3, 1, 0, 2, 1], [(6, 5), (5, 6), (6, 5), (2, 3), (1, 0), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot3_194


namespace Levine.ChartWalshPrice.SignedPivot3_194

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 194 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_194


namespace Levine.ChartWalshPrice.SignedPivot3_194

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

theorem paidImage3 : Star.test rotation3 plan pool guard hints bank ⟨3, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage4 : Star.test rotation3 plan pool guard hints bank ⟨4, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage5 : Star.test rotation3 plan pool guard hints bank ⟨5, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage7 : Star.test rotation3 plan pool guard hints bank ⟨7, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage8 : Star.test rotation3 plan pool guard hints bank ⟨8, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage9 : Star.test rotation3 plan pool guard hints bank ⟨9, by decide⟩ = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_194


namespace Levine.ChartWalshPrice.SignedPivot3_194

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage10 : Star.test rotation3 plan pool guard hints bank ⟨10, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage11 : Star.test rotation3 plan pool guard hints bank ⟨11, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage16 : Star.test rotation3 plan pool guard hints bank ⟨16, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage17 : Star.test rotation3 plan pool guard hints bank ⟨17, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage19 : Star.test rotation3 plan pool guard hints bank ⟨19, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage20 : Star.test rotation3 plan pool guard hints bank ⟨20, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage21 : Star.test rotation3 plan pool guard hints bank ⟨21, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage23 : Star.test rotation3 plan pool guard hints bank ⟨23, by decide⟩ = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_194
