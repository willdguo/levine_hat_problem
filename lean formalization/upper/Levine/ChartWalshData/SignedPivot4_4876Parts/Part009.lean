import Levine.ChartWalshData.SignedPivot4_4876Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_4876

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 4876 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_4876


namespace Levine.ChartWalshPrice.SignedPivot4_4876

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
      | 7 => 4
      | 13 => 8
      | _ => 0

def scheme2 : Scheme 4 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => match j with
      | 3 => 12
      | 5 => 4114
      | 6 => 8202
      | 10 => 16
      | _ => 0

def scheme3 : Scheme 4 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun _ => 0

def scheme4 : Scheme 4 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun j => match j with
      | 2 => 20
      | 3 => 8210
      | 5 => 24
      | 6 => 28
      | _ => 0

def scheme5 : Scheme 4 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun j => match j with
      | 4 => 32
      | _ => 0

def scheme6 : Scheme 4 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun j => match j with
      | 5 => 36
      | _ => 0

def scheme7 : Scheme 4 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr7 : ℕ → ℕ := fun _ => 0

def scheme8 : Scheme 4 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => match j with
      | 2 => 40
      | 5 => 4098
      | _ => 0

def scheme9 : Scheme 4 := ⟨[9], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr9 : ℕ → ℕ := fun j => match j with
      | 1 => 44
      | 7 => 48
      | _ => 0

def scheme10 : Scheme 4 := ⟨[10], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr10 : ℕ → ℕ := fun _ => 0

def scheme11 : Scheme 4 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr11 : ℕ → ℕ := fun j => match j with
      | 7 => 8198
      | _ => 0

def scheme12 : Scheme 4 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr12 : ℕ → ℕ := fun j => match j with
      | 3 => 4102
      | 5 => 4106
      | _ => 0

def scheme13 : Scheme 4 := ⟨[13], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr13 : ℕ → ℕ := fun j => match j with
      | 1 => 8194
      | _ => 0

def scheme14 : Scheme 4 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr14 : ℕ → ℕ := fun j => match j with
      | 2 => 52
      | 3 => 4110
      | 6 => 8206
      | _ => 0

def scheme15 : Scheme 4 := ⟨[15], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr15 : ℕ → ℕ := fun j => match j with
      | 1 => 56
      | 7 => 60
      | _ => 0

def scheme16 : Scheme 8 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr16 : ℕ → ℕ := fun j => match j with
      | 225 => 6
      | _ => 0

def scheme17 : Scheme 8 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr17 : ℕ → ℕ := fun _ => 0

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

def scheme25 : Scheme 8 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr25 : ℕ → ℕ := fun _ => 0

def scheme26 : Scheme 8 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr26 : ℕ → ℕ := fun _ => 0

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

def scheme29 : Scheme 8 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr29 : ℕ → ℕ := fun _ => 0

def scheme30 : Scheme 8 := ⟨[5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr30 : ℕ → ℕ := fun _ => 0

def scheme31 : Scheme 8 := ⟨[6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr31 : ℕ → ℕ := fun _ => 0

def scheme32 : Scheme 8 := ⟨[7, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr32 : ℕ → ℕ := fun _ => 0

def scheme33 : Scheme 8 := ⟨[5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr33 : ℕ → ℕ := fun _ => 0

def scheme34 : Scheme 8 := ⟨[4, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr34 : ℕ → ℕ := fun _ => 0

def scheme35 : Scheme 8 := ⟨[7, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr35 : ℕ → ℕ := fun _ => 0

def scheme36 : Scheme 8 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr36 : ℕ → ℕ := fun _ => 0

def scheme37 : Scheme 8 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr37 : ℕ → ℕ := fun _ => 0

def scheme38 : Scheme 8 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr38 : ℕ → ℕ := fun _ => 0

def scheme39 : Scheme 8 := ⟨[7, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr39 : ℕ → ℕ := fun _ => 0

def scheme40 : Scheme 8 := ⟨[4, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr40 : ℕ → ℕ := fun _ => 0

def scheme41 : Scheme 8 := ⟨[5, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr41 : ℕ → ℕ := fun _ => 0

def scheme42 : Scheme 8 := ⟨[2, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr42 : ℕ → ℕ := fun _ => 0

def scheme43 : Scheme 8 := ⟨[3, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr43 : ℕ → ℕ := fun _ => 0

def scheme44 : Scheme 8 := ⟨[7, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr44 : ℕ → ℕ := fun _ => 0

def scheme45 : Scheme 8 := ⟨[6, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr45 : ℕ → ℕ := fun _ => 0

def scheme46 : Scheme 8 := ⟨[5, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr46 : ℕ → ℕ := fun _ => 0

def scheme47 : Scheme 8 := ⟨[4, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr47 : ℕ → ℕ := fun j => match j with
      | 195 => 2
      | _ => 0

def scheme48 : Scheme 8 := ⟨[3, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr48 : ℕ → ℕ := fun _ => 0

def scheme49 : Scheme 8 := ⟨[2, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr49 : ℕ → ℕ := fun _ => 0

def scheme50 : Scheme 8 := ⟨[1, 14], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr50 : ℕ → ℕ := fun _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [10, 2, 11, 0, 12], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [10, 2, 0, 11, 13], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [4, 10, 14, 15], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [10, 2, 11, 16], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [0, 10, 14, 17], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [10, 14, 4, 18, 19, 20], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [10, 9, 21, 0], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [2, 14, 22], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [10, 2, 11, 16, 23], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [4, 22, 14, 21, 24], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [10, 2, 11, 14, 18, 25], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [10, 2, 14, 26], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [10, 14, 0, 20, 18], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [10, 2, 14], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [10, 0, 11, 4, 15], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 10, 1, 11, 12, 2], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [2, 11, 10, 13], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 10, 2, 14, 15], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [2, 10, 11, 16, 0], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [2, 10, 17, 18, 3], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [10, 4, 17, 5, 19], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [2, 17, 18, 4], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [2, 17, 0], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0, 17, 10, 4, 20], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [2, 17, 0, 21, 22], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [2, 17, 0, 4, 10], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 11, 2, 23, 1, 6, 24], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [2, 17, 25, 0], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [2, 17, 0, 10], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [2, 17, 10, 26], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [2, 17, 0, 26], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [2, 17, 0, 10], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [2, 17, 16, 27, 28], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [2, 17, 0], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [2, 17, 25, 4, 18], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [2, 17, 0, 7], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [2, 17, 0, 25], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [2, 17, 0, 4], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [2, 17, 0, 18], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [2, 17, 10, 0], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [2, 10, 13, 26, 27], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [4, 2, 10, 0, 14, 6], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [2, 17, 27, 0, 14], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [2, 17, 27, 21], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [2, 17, 27, 0], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [2, 17, 21, 26, 20], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [2, 17, 0], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [2, 17, 8, 27], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [0, 11, 2, 12, 1], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [2, 17, 20, 0, 7], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x410000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

end Levine.ChartWalshPrice.SignedPivot4_4876


namespace Levine.ChartWalshPrice.SignedPivot4_4876

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage0 : Star.test grid4.rotate plan pool guard hints bank ⟨0, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage1 : Star.test grid4.rotate plan pool guard hints bank ⟨1, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage2 : Star.test grid4.rotate plan pool guard hints bank ⟨2, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage3 : Star.test grid4.rotate plan pool guard hints bank ⟨3, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage4 : Star.test grid4.rotate plan pool guard hints bank ⟨4, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage5 : Star.test grid4.rotate plan pool guard hints bank ⟨5, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage6 : Star.test grid4.rotate plan pool guard hints bank ⟨6, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage7 : Star.test grid4.rotate plan pool guard hints bank ⟨7, by decide⟩ = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4876


namespace Levine.ChartWalshPrice.SignedPivot4_4876

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage8 : Star.test grid4.rotate plan pool guard hints bank ⟨8, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage9 : Star.test grid4.rotate plan pool guard hints bank ⟨9, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage10 : Star.test grid4.rotate plan pool guard hints bank ⟨10, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage11 : Star.test grid4.rotate plan pool guard hints bank ⟨11, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage12 : Star.test grid4.rotate plan pool guard hints bank ⟨12, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage13 : Star.test grid4.rotate plan pool guard hints bank ⟨13, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage14 : Star.test grid4.rotate plan pool guard hints bank ⟨14, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage15 : Star.test grid4.rotate plan pool guard hints bank ⟨15, by decide⟩ = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4876
