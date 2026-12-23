import Levine.ChartWalshData.SignedPivot3_888Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot3_888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot3_888


namespace Levine.ChartWalshPrice.SignedPivot3_888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 3 888 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot3_888


namespace Levine.ChartWalshPrice.SignedPivot3_888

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
      | 2 => 528
      | _ => 0

def scheme2 : Scheme 3 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun _ => 0

def scheme3 : Scheme 3 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => match j with
      | 0 => 49160
      | 2 => 544
      | _ => 0

def scheme4 : Scheme 3 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun j => match j with
      | 2 => 560
      | _ => 0

def scheme6 : Scheme 3 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun j => match j with
      | 2 => 65544
      | _ => 0

def scheme8 : Scheme 3 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 81928
      | _ => 0

def scheme10 : Scheme 3 := ⟨[10], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr10 : ℕ → ℕ := fun _ => 0

def scheme12 : Scheme 3 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr12 : ℕ → ℕ := fun j => match j with
      | 2 => 576
      | _ => 0

def scheme14 : Scheme 3 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr14 : ℕ → ℕ := fun j => match j with
      | 2 => 592
      | _ => 0

def scheme16 : Scheme 6 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr16 : ℕ → ℕ := fun j => readGuide #[0x98000000200000003800000010000000000000000800000000000000400000000000000030] (j % 10)

def scheme17 : Scheme 6 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr17 : ℕ → ℕ := fun j => readGuide #[0xa80000006000000000000000500000000000000080000000700000000000000000000000180000000000000000] (j % 12)

def scheme18 : Scheme 6 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr18 : ℕ → ℕ := fun j => match j with
      | 11 => 72
      | 25 => 73
      | 38 => 74
      | 52 => 75
      | _ => 0

def scheme19 : Scheme 6 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr19 : ℕ → ℕ := fun j => match j with
      | 23 => 144
      | 40 => 145
      | _ => 0

def scheme22 : Scheme 6 := ⟨[1, 6], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr22 : ℕ → ℕ := fun j => match j with
      | 17 => 88
      | 19 => 89
      | 20 => 160
      | 22 => 161
      | _ => 0

def scheme23 : Scheme 6 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr23 : ℕ → ℕ := fun j => readGuide #[0xd0000000b0000000b3000000000000000000000000000000c3000000c0000000000000400800000000000000e0] (j % 15)

def scheme24 : Scheme 6 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr24 : ℕ → ℕ := fun j => match j with
      | 17 => 16408
      | 19 => 16409
      | 20 => 16410
      | 22 => 16411
      | _ => 0

def scheme25 : Scheme 6 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr25 : ℕ → ℕ := fun j => match j with
      | 24 => 104
      | 26 => 240
      | 48 => 120
      | _ => 0

def scheme26 : Scheme 6 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr26 : ℕ → ℕ := fun j => match j with
      | 40 => 32776
      | 42 => 256
      | 45 => 259
      | 47 => 32779
      | _ => 0

def scheme29 : Scheme 6 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr29 : ℕ → ℕ := fun j => match j with
      | 23 => 272
      | 34 => 288
      | 52 => 304
      | _ => 0

def scheme30 : Scheme 6 := ⟨[5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr30 : ℕ → ℕ := fun j => match j with
      | 12 => 320
      | 24 => 336
      | 26 => 40
      | 50 => 136
      | _ => 0

def scheme31 : Scheme 6 := ⟨[6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr31 : ℕ → ℕ := fun _ => 0

def scheme38 : Scheme 6 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr38 : ℕ → ℕ := fun j => readGuide #[0x8028000080180000803800000160000001700000000000000000] (j % 9)

def scheme39 : Scheme 6 := ⟨[7, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr39 : ℕ → ℕ := fun j => readGuide #[0x1c0000000000000000000000190000001800000018200000000000001b2000001b0000001a0] (j % 12)

def scheme40 : Scheme 6 := ⟨[4, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr40 : ℕ → ℕ := fun j => match j with
      | 50 => 464
      | _ => 0

def scheme41 : Scheme 6 := ⟨[5, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr41 : ℕ → ℕ := fun j => readGuide #[0x804a00000000000001f2000001e00000000000008048000001f000000000000001e2] (j % 10)

def scheme42 : Scheme 6 := ⟨[2, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr42 : ℕ → ℕ := fun j => match j with
      | 11 => 512
      | 25 => 513
      | 38 => 514
      | 52 => 515
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨3, some ⟨scheme1, [4, 1, 5, 6], addr1⟩⟩
  | 2 => ⟨3, some ⟨scheme2, [4, 1, 5, 7, 8], addr2⟩⟩
  | 3 => ⟨3, some ⟨scheme3, [4, 1, 5], addr3⟩⟩
  | 4 => ⟨3, some ⟨scheme4, [4, 1, 5, 9], addr4⟩⟩
  | 6 => ⟨3, some ⟨scheme6, [4, 1, 5, 10], addr6⟩⟩
  | 8 => ⟨3, some ⟨scheme8, [4, 1, 5, 11], addr8⟩⟩
  | 10 => ⟨3, some ⟨scheme10, [4, 3, 5, 12], addr10⟩⟩
  | 12 => ⟨3, some ⟨scheme12, [4, 1, 5, 13], addr12⟩⟩
  | 14 => ⟨3, some ⟨scheme14, [4, 1, 5, 11], addr14⟩⟩
  | 16 => ⟨6, some ⟨scheme16, [0, 4, 1, 5, 6, 7, 8, 9, 10, 11], addr16⟩⟩
  | 17 => ⟨6, some ⟨scheme17, [0, 4, 6, 12, 9, 11, 13, 7, 14, 15], addr17⟩⟩
  | 18 => ⟨6, some ⟨scheme18, [0, 16, 1, 11, 12, 17], addr18⟩⟩
  | 19 => ⟨6, some ⟨scheme19, [0, 7, 18, 19, 20, 11, 21], addr19⟩⟩
  | 22 => ⟨6, some ⟨scheme22, [0, 12, 17, 4, 18, 22, 7, 11, 23], addr22⟩⟩
  | 23 => ⟨6, some ⟨scheme23, [0, 19, 11, 24, 12, 15, 8, 2, 25], addr23⟩⟩
  | 24 => ⟨6, some ⟨scheme24, [0, 4, 3, 24, 16, 14], addr24⟩⟩
  | 25 => ⟨6, some ⟨scheme25, [3, 7, 0, 16, 26, 21, 6], addr25⟩⟩
  | 26 => ⟨6, some ⟨scheme26, [0, 19, 27, 20, 18, 12, 28], addr26⟩⟩
  | 29 => ⟨6, some ⟨scheme29, [0, 19, 12, 16, 29, 14, 24, 18], addr29⟩⟩
  | 30 => ⟨6, some ⟨scheme30, [0, 19, 7, 21, 12, 9, 11, 24, 30], addr30⟩⟩
  | 31 => ⟨6, some ⟨scheme31, [3, 4, 24, 0, 12, 9, 28, 31], addr31⟩⟩
  | 38 => ⟨6, some ⟨scheme38, [12, 1, 18, 20, 27, 32, 33], addr38⟩⟩
  | 39 => ⟨6, some ⟨scheme39, [0, 19, 18, 8, 34, 14, 15, 30], addr39⟩⟩
  | 40 => ⟨6, some ⟨scheme40, [3, 19, 0, 12, 29, 14, 28, 35, 36], addr40⟩⟩
  | 41 => ⟨6, some ⟨scheme41, [0, 18, 19, 20, 11, 12], addr41⟩⟩
  | 42 => ⟨6, some ⟨scheme42, [0, 4, 12, 1, 37, 16, 33], addr42⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x26100000045010000440200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004304]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 3 :=
  ⟨[2, 1, 0, 3, 0, 1, 2], [(6, 4), (5, 6), (5, 0), (4, 6), (6, 4), (3, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot3_888


namespace Levine.ChartWalshPrice.SignedPivot3_888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 888 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_888
