import Levine.ChartWalshData.SignedPivot3_732Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot3_732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 3 732 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot3_732


namespace Levine.ChartWalshPrice.SignedPivot3_732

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
      | 4 => 98320
      | _ => 0

def scheme2 : Scheme 3 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => match j with
      | 1 => 160
      | 2 => 192
      | 3 => 224
      | 6 => 256
      | _ => 0

def scheme3 : Scheme 3 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => match j with
      | 0 => 288
      | 2 => 289
      | 4 => 98352
      | _ => 0

def scheme6 : Scheme 3 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun j => match j with
      | 0 => 131088
      | _ => 0

def scheme8 : Scheme 3 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 320
      | _ => 0

def scheme11 : Scheme 3 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr11 : ℕ → ℕ := fun j => match j with
      | 1 => 352
      | 2 => 384
      | _ => 0

def scheme14 : Scheme 3 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr14 : ℕ → ℕ := fun _ => 0

def scheme16 : Scheme 6 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr16 : ℕ → ℕ := fun j => match j with
      | 28 => 208
      | 31 => 16
      | _ => 0

def scheme18 : Scheme 6 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr18 : ℕ → ℕ := fun _ => 0

def scheme19 : Scheme 6 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr19 : ℕ → ℕ := fun j => readGuide #[0x31000000000000003000000000000080100000003200008013000000000000000000000033] (j % 10)

def scheme22 : Scheme 6 := ⟨[1, 6], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr22 : ℕ → ℕ := fun j => readGuide #[0x530001001300000000000100100000000000000052000000500000005400000000] (j % 10)

def scheme23 : Scheme 6 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr23 : ℕ → ℕ := fun j => match j with
      | 12 => 112
      | 13 => 117
      | 28 => 115
      | 31 => 113
      | _ => 0

def scheme24 : Scheme 6 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr24 : ℕ → ℕ := fun _ => 0

def scheme26 : Scheme 6 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr26 : ℕ → ℕ := fun j => match j with
      | 12 => 144
      | 28 => 145
      | 44 => 32
      | _ => 0

def scheme27 : Scheme 6 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr27 : ℕ → ℕ := fun j => match j with
      | 35 => 304
      | 37 => 64
      | _ => 0

def scheme36 : Scheme 6 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr36 : ℕ → ℕ := fun j => match j with
      | 40 => 32816
      | 56 => 32819
      | _ => 0

def scheme38 : Scheme 6 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr38 : ℕ → ℕ := fun j => match j with
      | 40 => 240
      | 56 => 243
      | _ => 0

def scheme39 : Scheme 6 := ⟨[7, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr39 : ℕ → ℕ := fun j => readGuide #[0x113000000000000011000000000000000000000011600000000000000600000000000000117] (j % 10)

def scheme40 : Scheme 6 := ⟨[4, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr40 : ℕ → ℕ := fun _ => 0

def scheme41 : Scheme 6 := ⟨[5, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr41 : ℕ → ℕ := fun j => match j with
      | 28 => 128
      | 44 => 176
      | 60 => 177
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨3, some ⟨scheme1, [3, 1, 4, 5, 6], addr1⟩⟩
  | 2 => ⟨3, some ⟨scheme2, [7, 1, 8], addr2⟩⟩
  | 3 => ⟨3, some ⟨scheme3, [3, 1, 9], addr3⟩⟩
  | 6 => ⟨3, some ⟨scheme6, [9, 1, 8, 10, 11, 12], addr6⟩⟩
  | 8 => ⟨3, some ⟨scheme8, [9, 13, 1, 4, 12], addr8⟩⟩
  | 11 => ⟨3, some ⟨scheme11, [3, 1, 14, 15], addr11⟩⟩
  | 14 => ⟨3, some ⟨scheme14, [9, 1, 8, 12, 16, 17, 18], addr14⟩⟩
  | 16 => ⟨6, some ⟨scheme16, [0, 3, 4, 5, 6, 7, 8], addr16⟩⟩
  | 18 => ⟨6, some ⟨scheme18, [0, 3, 9, 10, 11], addr18⟩⟩
  | 19 => ⟨6, some ⟨scheme19, [0, 10, 12, 6, 7, 8], addr19⟩⟩
  | 22 => ⟨6, some ⟨scheme22, [0, 3, 13, 14, 15, 16], addr22⟩⟩
  | 23 => ⟨6, some ⟨scheme23, [0, 3, 17, 18, 15, 19, 20, 21, 22], addr23⟩⟩
  | 24 => ⟨6, some ⟨scheme24, [0, 3, 23, 24], addr24⟩⟩
  | 26 => ⟨6, some ⟨scheme26, [0, 3, 4, 20, 15, 22, 25], addr26⟩⟩
  | 27 => ⟨6, some ⟨scheme27, [0, 3, 10, 15, 7, 26], addr27⟩⟩
  | 36 => ⟨6, some ⟨scheme36, [0, 3, 10, 27, 9], addr36⟩⟩
  | 38 => ⟨6, some ⟨scheme38, [0, 3, 1, 28, 29, 30], addr38⟩⟩
  | 39 => ⟨6, some ⟨scheme39, [0, 3, 1, 31, 22, 20, 21, 16, 32], addr39⟩⟩
  | 40 => ⟨6, some ⟨scheme40, [0, 3, 1, 15, 6], addr40⟩⟩
  | 41 => ⟨6, some ⟨scheme41, [0, 3, 1, 4, 25, 26, 2], addr41⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1a100000045010000440200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004304]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 3 :=
  ⟨[1], [(5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot3_732


namespace Levine.ChartWalshPrice.SignedPivot3_732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 732 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_732


namespace Levine.ChartWalshPrice.SignedPivot3_732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 3 :=
  ⟨[0, 3, 0, 1, 0, 3, 0], [(5, 6), (5, 4), (5, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot3_732
