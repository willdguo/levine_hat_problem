import Levine.ChartWalshData.SignedPivot4_164Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_164

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme1 : Scheme 4 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun j => match j with
      | 4 => 4098
      | 8 => 16
      | _ => 0

def scheme2 : Scheme 4 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => match j with
      | 4 => 20
      | _ => 0

def scheme3 : Scheme 4 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun _ => 0

def scheme4 : Scheme 4 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun j => match j with
      | 12 => 24
      | _ => 0

def scheme5 : Scheme 4 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun j => match j with
      | 12 => 28
      | _ => 0

def scheme6 : Scheme 4 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun _ => 0

def scheme7 : Scheme 4 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr7 : ℕ → ℕ := fun j => match j with
      | 0 => 32
      | 12 => 36
      | _ => 0

def scheme16 : Scheme 8 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr16 : ℕ → ℕ := fun j => match j with
      | 244 => 2
      | _ => 0

def scheme17 : Scheme 8 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr17 : ℕ → ℕ := fun j => match j with
      | 244 => 6
      | _ => 0

def scheme18 : Scheme 8 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr18 : ℕ → ℕ := fun _ => 0

def scheme19 : Scheme 8 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr19 : ℕ → ℕ := fun _ => 0

def scheme20 : Scheme 8 := ⟨[3, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr20 : ℕ → ℕ := fun _ => 0

def scheme21 : Scheme 8 := ⟨[2, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr21 : ℕ → ℕ := fun _ => 0

def scheme22 : Scheme 8 := ⟨[1, 6], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr22 : ℕ → ℕ := fun _ => 0

def scheme23 : Scheme 8 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr23 : ℕ → ℕ := fun _ => 0

def scheme24 : Scheme 8 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr24 : ℕ → ℕ := fun _ => 0

def scheme27 : Scheme 8 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr27 : ℕ → ℕ := fun _ => 0

def scheme28 : Scheme 8 := ⟨[1, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr28 : ℕ → ℕ := fun _ => 0

def scheme37 : Scheme 8 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr37 : ℕ → ℕ := fun j => readGuide #[0xa000000120000000000000008000000040000000e] (j % 6)

def scheme49 : Scheme 8 := ⟨[2, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr49 : ℕ → ℕ := fun j => match j with
      | 191 => 12
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [7, 5], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [7, 0, 2], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [7, 3, 5], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [7, 0, 2], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [7, 3], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [7, 4, 0], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [7, 1], addr7⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 7, 1, 2, 3, 8, 9, 10, 4, 11], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 8, 7, 2, 12, 13, 9, 14], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [2, 7, 0, 13, 12, 4, 8], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [3, 7, 1, 10, 15, 0, 2], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [3, 7, 0, 15, 13, 16, 12], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 7, 15, 1, 16, 2, 5, 17], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0, 7, 2, 8, 4, 16, 9, 17, 6], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [2, 7, 8, 12, 18, 19, 9, 13, 20, 21], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [2, 7, 1, 15, 22, 23, 0, 4, 24], addr24⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 7, 15, 1, 25, 5, 8, 12, 18], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [0, 7, 1, 2, 25, 12, 9, 8, 26], addr28⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 7, 8, 2, 1, 13, 27], addr37⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [1, 7, 3, 16, 15, 0, 13, 2, 24, 28, 29], addr49⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x290000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 1, 0, 3, 1, 0, 3], [(7, 5), (7, 3), (7, 2), (6, 7), (7, 6), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 0), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_164


namespace Levine.ChartWalshPrice.SignedPivot4_164

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 164 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_164


namespace Levine.ChartWalshPrice.SignedPivot4_164

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 3, 1, 0, 2, 3, 1, 0, 2, 3, 1, 0, 3, 1, 0, 2, 3], [(7, 6), (7, 5), (7, 3), (7, 2), (6, 7), (6, 5), (6, 3), (6, 2), (3, 2), (3, 1), (3, 0), (2, 3), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 3), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_164


namespace Levine.ChartWalshPrice.SignedPivot4_164

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 164 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_164
