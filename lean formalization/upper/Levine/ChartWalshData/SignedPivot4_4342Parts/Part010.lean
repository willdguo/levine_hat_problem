import Levine.ChartWalshData.SignedPivot4_4342Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_4342

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 4342 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_4342


namespace Levine.ChartWalshPrice.SignedPivot4_4342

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
      | 13 => 8210
      | _ => 0

def scheme2 : Scheme 4 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => match j with
      | 1 => 8194
      | _ => 0

def scheme3 : Scheme 4 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun _ => 0

def scheme4 : Scheme 4 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun j => match j with
      | 12 => 8214
      | 13 => 8218
      | _ => 0

def scheme5 : Scheme 4 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun _ => 0

def scheme6 : Scheme 4 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun _ => 0

def scheme7 : Scheme 4 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr7 : ℕ → ℕ := fun _ => 0

def scheme8 : Scheme 4 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => match j with
      | 9 => 4
      | _ => 0

def scheme9 : Scheme 4 := ⟨[9], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr9 : ℕ → ℕ := fun j => match j with
      | 5 => 8202
      | _ => 0

def scheme10 : Scheme 4 := ⟨[10], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr10 : ℕ → ℕ := fun j => match j with
      | 5 => 8198
      | 9 => 8234
      | _ => 0

def scheme11 : Scheme 4 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr11 : ℕ → ℕ := fun j => match j with
      | 5 => 8230
      | _ => 0

def scheme12 : Scheme 4 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr12 : ℕ → ℕ := fun j => match j with
      | 5 => 8226
      | 9 => 8206
      | _ => 0

def scheme13 : Scheme 4 := ⟨[13], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr13 : ℕ → ℕ := fun j => match j with
      | 9 => 8238
      | _ => 0

def scheme14 : Scheme 4 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr14 : ℕ → ℕ := fun _ => 0

def scheme15 : Scheme 4 := ⟨[15], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr15 : ℕ → ℕ := fun j => match j with
      | 4 => 12290
      | 9 => 8222
      | _ => 0

def scheme16 : Scheme 8 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr16 : ℕ → ℕ := fun _ => 0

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
def addr29 : ℕ → ℕ := fun j => match j with
      | 39 => 10
      | 235 => 4106
      | _ => 0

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
def addr31 : ℕ → ℕ := fun j => match j with
      | 99 => 6
      | _ => 0

def scheme32 : Scheme 8 := ⟨[7, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr32 : ℕ → ℕ := fun j => match j with
      | 250 => 4098
      | _ => 0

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
def addr47 : ℕ → ℕ := fun _ => 0

def scheme48 : Scheme 8 := ⟨[3, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr48 : ℕ → ℕ := fun j => match j with
      | 43 => 14
      | 44 => 2
      | 251 => 4102
      | _ => 0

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
  | 1 => ⟨4, some ⟨scheme1, [9, 10, 2, 7, 11], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [9, 0, 12, 1, 13, 14], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [9, 4, 10, 15], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [9, 12, 1, 13], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [9, 3, 13, 10, 16], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [9, 2, 13, 10, 17, 18], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [9, 3, 13, 7, 10], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [9, 0, 10, 17, 18], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [1, 9, 18], addr9⟩⟩
  | 10 => ⟨4, some ⟨scheme10, [9, 0, 10], addr10⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [9, 3, 10], addr11⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [9, 7, 13, 19], addr12⟩⟩
  | 13 => ⟨4, some ⟨scheme13, [9, 0, 13, 20, 3], addr13⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [9, 2, 10, 7, 19], addr14⟩⟩
  | 15 => ⟨4, some ⟨scheme15, [9, 0, 13, 19, 21], addr15⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 9, 1, 10, 2], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0, 11, 3, 12], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [1, 9, 0, 11], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0, 11, 12, 9, 3], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0, 11, 12, 1, 13], addr20⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0, 9, 12, 11, 14, 15], addr21⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [1, 11, 12, 9, 0], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0, 11, 2, 9, 16], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [1, 11], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0, 11, 1, 17, 13], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0, 17, 11, 1], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0, 11, 1, 12, 10], addr27⟩⟩
  | 28 => ⟨8, some ⟨scheme28, [1, 9], addr28⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [1, 3, 9, 18, 15, 4, 19], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [1, 19, 4, 11, 18, 14, 12], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [1, 4, 9, 2, 18, 20, 3], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [1, 19, 4, 20, 3, 21, 10], addr32⟩⟩
  | 33 => ⟨8, some ⟨scheme33, [0, 19, 11, 17], addr33⟩⟩
  | 34 => ⟨8, some ⟨scheme34, [0, 11, 12, 1, 22], addr34⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [1, 9, 0, 23, 11], addr35⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [1, 9, 0, 12], addr36⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [1, 4, 0, 9, 24, 5, 25, 6], addr37⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [1, 9, 16], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [1, 11, 0, 7, 26], addr39⟩⟩
  | 40 => ⟨8, some ⟨scheme40, [1, 11, 3], addr40⟩⟩
  | 41 => ⟨8, some ⟨scheme41, [0, 11, 17, 1], addr41⟩⟩
  | 42 => ⟨8, some ⟨scheme42, [1, 4, 9, 11], addr42⟩⟩
  | 43 => ⟨8, some ⟨scheme43, [0, 11, 17, 3, 19], addr43⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [1, 11, 0, 17, 4], addr44⟩⟩
  | 45 => ⟨8, some ⟨scheme45, [0, 11, 3, 12, 9], addr45⟩⟩
  | 46 => ⟨8, some ⟨scheme46, [0, 11, 12, 3, 18], addr46⟩⟩
  | 47 => ⟨8, some ⟨scheme47, [1, 0, 11, 12], addr47⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [9, 0, 4, 13, 5, 26, 21, 11, 8, 27], addr48⟩⟩
  | 49 => ⟨8, some ⟨scheme49, [1, 0, 17], addr49⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [1, 11, 0], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x9]

end Levine.ChartWalshPrice.SignedPivot4_4342


namespace Levine.ChartWalshPrice.SignedPivot4_4342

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

end Levine.ChartWalshPrice.SignedPivot4_4342


namespace Levine.ChartWalshPrice.SignedPivot4_4342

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

end Levine.ChartWalshPrice.SignedPivot4_4342
