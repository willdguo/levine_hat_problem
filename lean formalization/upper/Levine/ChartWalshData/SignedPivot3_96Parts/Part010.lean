import Levine.ChartWalshData.SignedPivot3_96Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_96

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
      | 4 => 176
      | _ => 0

def scheme2 : Scheme 3 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => match j with
      | 4 => 32776
      | _ => 0

def scheme3 : Scheme 3 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun _ => 0

def scheme4 : Scheme 3 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun j => match j with
      | 4 => 192
      | 6 => 49160
      | _ => 0

def scheme5 : Scheme 3 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun _ => 0

def scheme8 : Scheme 3 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 49176
      | 4 => 208
      | _ => 0

def scheme12 : Scheme 3 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr12 : ℕ → ℕ := fun _ => 0

def scheme13 : Scheme 3 := ⟨[13], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr13 : ℕ → ℕ := fun j => match j with
      | 0 => 224
      | _ => 0

def scheme16 : Scheme 6 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr16 : ℕ → ℕ := fun j => match j with
      | 33 => 8
      | _ => 0

def scheme17 : Scheme 6 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr17 : ℕ → ℕ := fun j => match j with
      | 49 => 16456
      | 55 => 16392
      | _ => 0

def scheme18 : Scheme 6 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr18 : ℕ → ℕ := fun j => readGuide #[0x100000000000000000000000000000405900000000000040180000414800000000000000010000405800004068000000200000000000000000000000000000401900000000] (j % 18)

def scheme19 : Scheme 6 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr19 : ℕ → ℕ := fun j => match j with
      | 11 => 16504
      | 13 => 48
      | _ => 0

def scheme21 : Scheme 6 := ⟨[2, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr21 : ℕ → ℕ := fun j => match j with
      | 28 => 16728
      | _ => 0

def scheme23 : Scheme 6 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr23 : ℕ → ℕ := fun j => readGuide #[0x4000000000000000000000402a000000000000005200000000000000000000408a0000000000000000000000000000000000000050000040280000000000004088] (j % 17)

def scheme24 : Scheme 6 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr24 : ℕ → ℕ := fun j => readGuide #[0x4168000000000000006000000000000000000000001800000000000000000000000000000019000041a900004178000041a80000000000004169000000000000000000000000] (j % 18)

def scheme25 : Scheme 6 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr25 : ℕ → ℕ := fun j => match j with
      | 5 => 112
      | 15 => 16664
      | 23 => 16667
      | _ => 0

def scheme29 : Scheme 6 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr29 : ℕ → ℕ := fun j => readGuide #[0x40b8000040a80000403800004098000000800000000000000000] (j % 7)

def scheme30 : Scheme 6 := ⟨[5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr30 : ℕ → ℕ := fun j => match j with
      | 17 => 16680
      | 19 => 16584
      | _ => 0

def scheme33 : Scheme 6 := ⟨[5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr33 : ℕ → ℕ := fun j => match j with
      | 17 => 16696
      | 19 => 16600
      | 37 => 144
      | _ => 0

def scheme34 : Scheme 6 := ⟨[4, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr34 : ℕ → ℕ := fun j => readGuide #[0x40f800000000000041080000000000000000000040e8000000a0000041880000000000000000] (j % 10)

def scheme37 : Scheme 6 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr37 : ℕ → ℕ := fun _ => 0

def scheme42 : Scheme 6 := ⟨[2, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr42 : ℕ → ℕ := fun j => match j with
      | 12 => 40
      | 28 => 16792
      | 60 => 16793
      | _ => 0

def scheme43 : Scheme 6 := ⟨[3, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr43 : ℕ → ℕ := fun _ => 0

def scheme48 : Scheme 6 := ⟨[3, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr48 : ℕ → ℕ := fun _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨3, some ⟨scheme1, [4, 1, 5], addr1⟩⟩
  | 2 => ⟨3, some ⟨scheme2, [4, 1, 5], addr2⟩⟩
  | 3 => ⟨3, some ⟨scheme3, [4, 3, 5], addr3⟩⟩
  | 4 => ⟨3, some ⟨scheme4, [4, 3], addr4⟩⟩
  | 5 => ⟨3, some ⟨scheme5, [4, 1], addr5⟩⟩
  | 8 => ⟨3, some ⟨scheme8, [4, 3], addr8⟩⟩
  | 12 => ⟨3, some ⟨scheme12, [4, 3, 5, 6], addr12⟩⟩
  | 13 => ⟨3, some ⟨scheme13, [4, 3, 5], addr13⟩⟩
  | 16 => ⟨6, some ⟨scheme16, [4, 0, 5], addr16⟩⟩
  | 17 => ⟨6, some ⟨scheme17, [0, 4, 6, 7, 1], addr17⟩⟩
  | 18 => ⟨6, some ⟨scheme18, [0, 4, 8, 9, 10, 11], addr18⟩⟩
  | 19 => ⟨6, some ⟨scheme19, [0, 4, 1, 10, 9], addr19⟩⟩
  | 21 => ⟨6, some ⟨scheme21, [0, 4, 6, 2, 10], addr21⟩⟩
  | 23 => ⟨6, some ⟨scheme23, [0, 4, 7, 6, 12], addr23⟩⟩
  | 24 => ⟨6, some ⟨scheme24, [0, 4, 5, 11, 8, 6, 13, 14], addr24⟩⟩
  | 25 => ⟨6, some ⟨scheme25, [0, 4, 5, 6, 15], addr25⟩⟩
  | 29 => ⟨6, some ⟨scheme29, [0, 4, 6, 16, 14, 17, 18], addr29⟩⟩
  | 30 => ⟨6, some ⟨scheme30, [0, 4, 6, 1, 18], addr30⟩⟩
  | 33 => ⟨6, some ⟨scheme33, [0, 4, 1, 16, 14], addr33⟩⟩
  | 34 => ⟨6, some ⟨scheme34, [0, 4, 6, 5, 9, 19], addr34⟩⟩
  | 37 => ⟨6, some ⟨scheme37, [4, 0], addr37⟩⟩
  | 42 => ⟨6, some ⟨scheme42, [4, 0], addr42⟩⟩
  | 43 => ⟨6, some ⟨scheme43, [4, 0], addr43⟩⟩
  | 48 => ⟨6, some ⟨scheme48, [4, 0], addr48⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0xf100000045010000440200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004304]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 3 :=
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(6, 5), (1, 3), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot3_96


namespace Levine.ChartWalshPrice.SignedPivot3_96

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 96 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_96


namespace Levine.ChartWalshPrice.SignedPivot3_96

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 3 :=
  ⟨[0, 1, 3, 1, 0, 2, 1, 3, 1, 2], [(6, 5), (6, 3), (1, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot3_96


namespace Levine.ChartWalshPrice.SignedPivot3_96

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 96 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_96
