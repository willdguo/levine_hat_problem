import Levine.ChartWalshData.SignedPivot5_264Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_264

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Fixed

def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[1, 0, 2, 1, 3, 1, 0, 2, 1], [(7, 8), (2, 3)]⟩]

theorem verified : symmetries.all (Symmetry.Action.valid 264) = true :=
  by kernel_check_true

def guard := Symmetry.guard symmetries Representatives.guard

theorem guard_ok : Pivot.Spaces.Safe 5 264 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

def scheme1 : Scheme 5 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun _ => 0

def scheme2 : Scheme 5 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun _ => 0

def scheme3 : Scheme 5 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun _ => 0

def scheme4 : Scheme 5 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun _ => 0

def scheme5 : Scheme 5 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun _ => 0

def scheme8 : Scheme 5 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun _ => 0

def scheme10 : Scheme 5 := ⟨[10], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr10 : ℕ → ℕ := fun _ => 0

def scheme16 : Scheme 10 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr16 : ℕ → ℕ := fun _ => 0

def scheme17 : Scheme 10 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr17 : ℕ → ℕ := fun _ => 0

def scheme18 : Scheme 10 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr18 : ℕ → ℕ := fun _ => 0

def scheme19 : Scheme 10 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr19 : ℕ → ℕ := fun j => match j with
      | 182 => 2
      | 187 => 1
      | 190 => 3
      | _ => 0

def scheme20 : Scheme 10 := ⟨[3, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr20 : ℕ → ℕ := fun _ => 0

def scheme23 : Scheme 10 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr23 : ℕ → ℕ := fun _ => 0

def scheme24 : Scheme 10 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr24 : ℕ → ℕ := fun _ => 0

def scheme25 : Scheme 10 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr25 : ℕ → ℕ := fun _ => 0

def scheme28 : Scheme 10 := ⟨[1, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr28 : ℕ → ℕ := fun _ => 0

def scheme29 : Scheme 10 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr29 : ℕ → ℕ := fun _ => 0

def scheme30 : Scheme 10 := ⟨[5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr30 : ℕ → ℕ := fun _ => 0

def scheme40 : Scheme 10 := ⟨[4, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr40 : ℕ → ℕ := fun _ => 0

def scheme41 : Scheme 10 := ⟨[5, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr41 : ℕ → ℕ := fun _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [0, 1], addr5⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0], addr8⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [0], addr10⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 1, 2, 3, 4], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 1], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [0], addr20⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [0], addr25⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [0], addr28⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [0], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [1, 0, 3, 4], addr30⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [0], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [1, 0, 3, 4], addr41⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[2, 1, 3, 1, 2], [(7, 8), (7, 3), (0, 3)]⟩
theorem descent0_ok : descent0.valid 264 = true := by kernel_check_true

def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 0, 3, 0, 1, 0, 2, 1, 3, 1, 2], [(7, 3), (6, 4), (4, 6), (6, 4), (2, 1), (0, 3)]⟩
theorem descent1_ok : descent1.valid 264 = true := by kernel_check_true

def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 0, 2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2], [(7, 8), (7, 3), (6, 4), (4, 6), (6, 4), (2, 3), (2, 1), (0, 3)]⟩
theorem descent2_ok : descent2.valid 264 = true := by kernel_check_true

theorem paidImage0 : Star.test grid5.rotate plan pool guard hints bank ⟨0, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage1 : Star.test grid5.rotate plan pool guard hints bank ⟨1, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage2 : Star.test grid5.rotate plan pool guard hints bank ⟨2, by decide⟩ = true :=
  by kernel_check_true


end Levine.ChartWalshPrice.SignedPivot5_264
