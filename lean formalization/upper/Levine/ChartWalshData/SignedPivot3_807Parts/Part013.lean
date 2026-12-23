import Levine.ChartWalshData.SignedPivot3_807Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot3_807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot3_807


namespace Levine.ChartWalshPrice.SignedPivot3_807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 3 807 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot3_807


namespace Levine.ChartWalshPrice.SignedPivot3_807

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
      | 2 => 192
      | _ => 0

def scheme3 : Scheme 3 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => match j with
      | 6 => 24582
      | _ => 0

def scheme5 : Scheme 3 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun j => match j with
      | 2 => 36882
      | 6 => 24594
      | _ => 0

def scheme6 : Scheme 3 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun j => match j with
      | 1 => 36870
      | 2 => 49158
      | 5 => 24630
      | 7 => 61446
      | _ => 0

def scheme8 : Scheme 3 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 36918
      | _ => 0

def scheme9 : Scheme 3 := ⟨[9], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr9 : ℕ → ℕ := fun j => match j with
      | 1 => 36906
      | _ => 0

def scheme11 : Scheme 3 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr11 : ℕ → ℕ := fun j => match j with
      | 1 => 36894
      | 3 => 24618
      | _ => 0

def scheme12 : Scheme 3 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr12 : ℕ → ℕ := fun j => match j with
      | 3 => 24606
      | 4 => 36930
      | _ => 0

def scheme16 : Scheme 6 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr16 : ℕ → ℕ := fun j => match j with
      | 34 => 1
      | _ => 0

def scheme17 : Scheme 6 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr17 : ℕ → ℕ := fun j => match j with
      | 34 => 12
      | _ => 0

def scheme18 : Scheme 6 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr18 : ℕ → ℕ := fun j => match j with
      | 38 => 24
      | 52 => 26
      | _ => 0

def scheme19 : Scheme 6 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr19 : ℕ → ℕ := fun _ => 0

def scheme23 : Scheme 6 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr23 : ℕ → ℕ := fun j => match j with
      | 20 => 36
      | _ => 0

def scheme25 : Scheme 6 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr25 : ℕ → ℕ := fun j => match j with
      | 14 => 78
      | 62 => 79
      | _ => 0

def scheme26 : Scheme 6 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr26 : ℕ → ℕ := fun j => match j with
      | 46 => 174
      | 62 => 6
      | _ => 0

def scheme27 : Scheme 6 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr27 : ℕ → ℕ := fun _ => 0

def scheme29 : Scheme 6 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr29 : ℕ → ℕ := fun j => readGuide #[0x480000301e000000000000003c00000030000000540000304200000000] (j % 8)

def scheme30 : Scheme 6 := ⟨[5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr30 : ℕ → ℕ := fun j => readGuide #[0x12000000000000005a000000000000001e0000304e0000002a0000000000003006] (j % 10)

def scheme31 : Scheme 6 := ⟨[6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr31 : ℕ → ℕ := fun j => readGuide #[0xba000000000000008a000000000000007e00000000000000de0000302a00003036] (j % 10)

def scheme32 : Scheme 6 := ⟨[7, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr32 : ℕ → ℕ := fun j => readGuide #[0x96000000000000305a0000000000000000000000000000006c000000000000000000000060000000000000008400000000000000780000301200000000] (j % 16)

def scheme33 : Scheme 6 := ⟨[5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr33 : ℕ → ℕ := fun j => match j with
      | 34 => 144
      | 46 => 102
      | 62 => 54
      | _ => 0

def scheme36 : Scheme 6 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr36 : ℕ → ℕ := fun _ => 0

def scheme38 : Scheme 6 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr38 : ℕ → ℕ := fun j => readGuide #[0xc8000000c60000000000000000000000000000007200000000000000d20000009c000000000000000000000074000000d400000000] (j % 15)

def scheme48 : Scheme 6 := ⟨[3, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr48 : ℕ → ℕ := fun j => readGuide #[0xa8000000a20000004200000000000000a30000000000000000000000000000004300000000000000b4] (j % 11)

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨3, some ⟨scheme1, [7, 8, 2, 9, 10], addr1⟩⟩
  | 3 => ⟨3, some ⟨scheme3, [2, 11, 12], addr3⟩⟩
  | 5 => ⟨3, some ⟨scheme5, [0, 7, 12], addr5⟩⟩
  | 6 => ⟨3, some ⟨scheme6, [8, 2], addr6⟩⟩
  | 8 => ⟨3, some ⟨scheme8, [13, 2, 7, 10, 14], addr8⟩⟩
  | 9 => ⟨3, some ⟨scheme9, [3, 7, 12], addr9⟩⟩
  | 11 => ⟨3, some ⟨scheme11, [11, 2, 8, 15], addr11⟩⟩
  | 12 => ⟨3, some ⟨scheme12, [7, 2, 11, 16], addr12⟩⟩
  | 16 => ⟨6, some ⟨scheme16, [0, 7, 8, 9, 10, 11], addr16⟩⟩
  | 17 => ⟨6, some ⟨scheme17, [0, 7, 12, 13, 9, 14, 15], addr17⟩⟩
  | 18 => ⟨6, some ⟨scheme18, [0, 7, 12, 8, 16, 17, 1], addr18⟩⟩
  | 19 => ⟨6, some ⟨scheme19, [0, 11, 12, 13, 2, 15], addr19⟩⟩
  | 23 => ⟨6, some ⟨scheme23, [0, 7, 9, 3, 18, 19, 16, 20, 21, 22], addr23⟩⟩
  | 25 => ⟨6, some ⟨scheme25, [0, 7, 9, 17, 8], addr25⟩⟩
  | 26 => ⟨6, some ⟨scheme26, [0, 7, 23, 24, 2, 13, 25, 26], addr26⟩⟩
  | 27 => ⟨6, some ⟨scheme27, [0, 17, 8, 3, 20, 27, 11, 28], addr27⟩⟩
  | 29 => ⟨6, some ⟨scheme29, [0, 7, 9, 24, 29, 30, 20, 16, 17, 31], addr29⟩⟩
  | 30 => ⟨6, some ⟨scheme30, [0, 11, 3, 17, 7], addr30⟩⟩
  | 31 => ⟨6, some ⟨scheme31, [0, 18, 11, 4, 1, 31], addr31⟩⟩
  | 32 => ⟨6, some ⟨scheme32, [1, 20, 24, 32, 16, 15, 0, 11, 9, 33, 34], addr32⟩⟩
  | 33 => ⟨6, some ⟨scheme33, [0, 19, 23, 35, 36, 11, 24, 30], addr33⟩⟩
  | 36 => ⟨6, some ⟨scheme36, [0, 18, 32, 27, 11, 24, 5, 1, 20], addr36⟩⟩
  | 38 => ⟨6, some ⟨scheme38, [0, 18, 24, 37, 1, 6, 38, 39, 40], addr38⟩⟩
  | 48 => ⟨6, some ⟨scheme48, [2, 37, 7, 13, 0, 25, 41], addr48⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1200700000045010000440200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004304]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 3 :=
  ⟨[1, 3, 0, 1, 0, 3, 1], [(1, 0), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot3_807


namespace Levine.ChartWalshPrice.SignedPivot3_807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 807 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_807
