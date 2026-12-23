import Levine.ChartWalshData.SignedPivot3_655Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 3 655 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme1 : Scheme 3 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun _ => 0

def scheme2 : Scheme 3 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => match j with
      | 4 => 16394
      | 6 => 16398
      | _ => 0

def scheme3 : Scheme 3 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => match j with
      | 6 => 16386
      | _ => 0

def scheme4 : Scheme 3 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun _ => 0

def scheme5 : Scheme 3 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun j => match j with
      | 0 => 16390
      | _ => 0

def scheme6 : Scheme 3 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun j => match j with
      | 4 => 20486
      | _ => 0

def scheme7 : Scheme 3 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr7 : ℕ → ℕ := fun j => match j with
      | 4 => 20482
      | _ => 0

def scheme8 : Scheme 3 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun _ => 0

def scheme9 : Scheme 3 := ⟨[9], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr9 : ℕ → ℕ := fun _ => 0

def scheme10 : Scheme 3 := ⟨[10], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr10 : ℕ → ℕ := fun _ => 0

def scheme11 : Scheme 3 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr11 : ℕ → ℕ := fun j => match j with
      | 6 => 16402
      | _ => 0

def scheme12 : Scheme 3 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr12 : ℕ → ℕ := fun j => match j with
      | 2 => 24578
      | _ => 0

def scheme13 : Scheme 3 := ⟨[13], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr13 : ℕ → ℕ := fun j => match j with
      | 2 => 28674
      | _ => 0

def scheme14 : Scheme 3 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr14 : ℕ → ℕ := fun j => match j with
      | 4 => 16410
      | _ => 0

def scheme15 : Scheme 3 := ⟨[15], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr15 : ℕ → ℕ := fun j => match j with
      | 6 => 16406
      | _ => 0

def scheme16 : Scheme 6 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr16 : ℕ → ℕ := fun j => match j with
      | 37 => 14
      | 53 => 6
      | _ => 0

def scheme17 : Scheme 6 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr17 : ℕ → ℕ := fun _ => 0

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
def addr19 : ℕ → ℕ := fun j => match j with
      | 41 => 4102
      | _ => 0

def scheme20 : Scheme 6 := ⟨[3, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr20 : ℕ → ℕ := fun _ => 0

def scheme21 : Scheme 6 := ⟨[2, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr21 : ℕ → ℕ := fun j => match j with
      | 44 => 2
      | 62 => 26
      | _ => 0

def scheme22 : Scheme 6 := ⟨[1, 6], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr22 : ℕ → ℕ := fun _ => 0

def scheme23 : Scheme 6 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr23 : ℕ → ℕ := fun _ => 0

def scheme24 : Scheme 6 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr24 : ℕ → ℕ := fun _ => 0

def scheme25 : Scheme 6 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr25 : ℕ → ℕ := fun _ => 0

def scheme26 : Scheme 6 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr26 : ℕ → ℕ := fun _ => 0

def scheme27 : Scheme 6 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr27 : ℕ → ℕ := fun j => match j with
      | 30 => 10
      | _ => 0

def scheme28 : Scheme 6 := ⟨[1, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr28 : ℕ → ℕ := fun j => match j with
      | 29 => 18
      | _ => 0

def scheme29 : Scheme 6 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr29 : ℕ → ℕ := fun _ => 0

def scheme30 : Scheme 6 := ⟨[5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr30 : ℕ → ℕ := fun _ => 0

def scheme31 : Scheme 6 := ⟨[6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr31 : ℕ → ℕ := fun j => match j with
      | 12 => 8202
      | _ => 0

def scheme32 : Scheme 6 := ⟨[7, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr32 : ℕ → ℕ := fun j => match j with
      | 12 => 8194
      | 25 => 4106
      | _ => 0

def scheme33 : Scheme 6 := ⟨[5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr33 : ℕ → ℕ := fun _ => 0

def scheme34 : Scheme 6 := ⟨[4, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr34 : ℕ → ℕ := fun _ => 0

def scheme35 : Scheme 6 := ⟨[7, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr35 : ℕ → ℕ := fun j => match j with
      | 12 => 8198
      | _ => 0

def scheme36 : Scheme 6 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr36 : ℕ → ℕ := fun j => match j with
      | 11 => 4
      | 47 => 4098
      | _ => 0

def scheme37 : Scheme 6 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr37 : ℕ → ℕ := fun _ => 0

def scheme38 : Scheme 6 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr38 : ℕ → ℕ := fun _ => 0

def scheme39 : Scheme 6 := ⟨[7, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr39 : ℕ → ℕ := fun j => match j with
      | 31 => 4110
      | _ => 0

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
def addr41 : ℕ → ℕ := fun _ => 0

def scheme42 : Scheme 6 := ⟨[2, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr42 : ℕ → ℕ := fun j => match j with
      | 41 => 8
      | _ => 0

def scheme43 : Scheme 6 := ⟨[3, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr43 : ℕ → ℕ := fun j => match j with
      | 23 => 12290
      | 41 => 12
      | _ => 0

def scheme44 : Scheme 6 := ⟨[7, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr44 : ℕ → ℕ := fun j => match j with
      | 57 => 30
      | _ => 0

def scheme45 : Scheme 6 := ⟨[6, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr45 : ℕ → ℕ := fun _ => 0

def scheme46 : Scheme 6 := ⟨[5, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr46 : ℕ → ℕ := fun j => match j with
      | 5 => 16
      | _ => 0

def scheme47 : Scheme 6 := ⟨[4, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr47 : ℕ → ℕ := fun j => match j with
      | 13 => 20
      | 58 => 24
      | _ => 0

def scheme48 : Scheme 6 := ⟨[3, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr48 : ℕ → ℕ := fun _ => 0

def scheme49 : Scheme 6 := ⟨[2, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr49 : ℕ → ℕ := fun j => match j with
      | 41 => 28
      | 44 => 32
      | _ => 0

def scheme50 : Scheme 6 := ⟨[1, 14], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr50 : ℕ → ℕ := fun j => match j with
      | 29 => 22
      | 37 => 34
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨3, some ⟨scheme1, [16, 1, 17, 18], addr1⟩⟩
  | 2 => ⟨3, some ⟨scheme2, [16, 19, 1], addr2⟩⟩
  | 3 => ⟨3, some ⟨scheme3, [19, 1, 16, 20], addr3⟩⟩
  | 4 => ⟨3, some ⟨scheme4, [19, 21, 1, 16], addr4⟩⟩
  | 5 => ⟨3, some ⟨scheme5, [21, 1, 16, 22], addr5⟩⟩
  | 6 => ⟨3, some ⟨scheme6, [19, 23, 1], addr6⟩⟩
  | 7 => ⟨3, some ⟨scheme7, [19, 23, 1], addr7⟩⟩
  | 8 => ⟨3, some ⟨scheme8, [19, 1, 22, 16, 24], addr8⟩⟩
  | 9 => ⟨3, some ⟨scheme9, [19, 8, 16, 25], addr9⟩⟩
  | 10 => ⟨3, some ⟨scheme10, [21, 19, 1, 23], addr10⟩⟩
  | 11 => ⟨3, some ⟨scheme11, [19, 23, 1], addr11⟩⟩
  | 12 => ⟨3, some ⟨scheme12, [16, 1, 21], addr12⟩⟩
  | 13 => ⟨3, some ⟨scheme13, [16, 1, 19], addr13⟩⟩
  | 14 => ⟨3, some ⟨scheme14, [21, 19, 1], addr14⟩⟩
  | 15 => ⟨3, some ⟨scheme15, [21, 1, 19, 26], addr15⟩⟩
  | 16 => ⟨6, some ⟨scheme16, [0, 16, 1, 17, 2, 18], addr16⟩⟩
  | 17 => ⟨6, some ⟨scheme17, [0, 18, 19, 3, 4, 5, 20, 21], addr17⟩⟩
  | 18 => ⟨6, some ⟨scheme18, [3, 19, 18, 6, 22, 23, 24], addr18⟩⟩
  | 19 => ⟨6, some ⟨scheme19, [0, 18, 19, 1, 22], addr19⟩⟩
  | 20 => ⟨6, some ⟨scheme20, [0, 18, 19, 1, 17], addr20⟩⟩
  | 21 => ⟨6, some ⟨scheme21, [0, 19, 18, 3, 7, 25, 26], addr21⟩⟩
  | 22 => ⟨6, some ⟨scheme22, [3, 27, 0, 18, 8, 20], addr22⟩⟩
  | 23 => ⟨6, some ⟨scheme23, [8, 19, 18, 2, 28], addr23⟩⟩
  | 24 => ⟨6, some ⟨scheme24, [0, 19, 22, 9, 10, 18, 29], addr24⟩⟩
  | 25 => ⟨6, some ⟨scheme25, [8, 19, 24, 1, 18], addr25⟩⟩
  | 26 => ⟨6, some ⟨scheme26, [0, 19, 18, 22, 27], addr26⟩⟩
  | 27 => ⟨6, some ⟨scheme27, [8, 19, 28, 2, 21, 30, 31], addr27⟩⟩
  | 28 => ⟨6, some ⟨scheme28, [9, 27, 0, 10, 30, 18, 24, 32], addr28⟩⟩
  | 29 => ⟨6, some ⟨scheme29, [0, 18, 19, 10, 8, 17, 33, 34], addr29⟩⟩
  | 30 => ⟨6, some ⟨scheme30, [8, 18, 30, 11, 35], addr30⟩⟩
  | 31 => ⟨6, some ⟨scheme31, [0, 27, 8, 22, 10, 30], addr31⟩⟩
  | 32 => ⟨6, some ⟨scheme32, [6, 27, 8, 10, 36, 34, 37], addr32⟩⟩
  | 33 => ⟨6, some ⟨scheme33, [9, 18, 19, 3, 27, 11, 7, 32], addr33⟩⟩
  | 34 => ⟨6, some ⟨scheme34, [8, 19, 18, 2, 27, 38], addr34⟩⟩
  | 35 => ⟨6, some ⟨scheme35, [9, 27, 3, 6, 0, 30, 24], addr35⟩⟩
  | 36 => ⟨6, some ⟨scheme36, [9, 27, 3, 12, 8, 39], addr36⟩⟩
  | 37 => ⟨6, some ⟨scheme37, [8, 27, 12, 11, 13], addr37⟩⟩
  | 38 => ⟨6, some ⟨scheme38, [9, 18, 19, 40, 2, 14, 15, 41], addr38⟩⟩
  | 39 => ⟨6, some ⟨scheme39, [8, 40, 18, 9, 30], addr39⟩⟩
  | 40 => ⟨6, some ⟨scheme40, [9, 18, 30, 24, 0, 40, 42, 43], addr40⟩⟩
  | 41 => ⟨6, some ⟨scheme41, [9, 18, 30, 15, 19, 44, 42, 45], addr41⟩⟩
  | 42 => ⟨6, some ⟨scheme42, [9, 17, 22, 11, 15, 0, 30, 42], addr42⟩⟩
  | 43 => ⟨6, some ⟨scheme43, [0, 17, 15, 42, 1, 8, 30], addr43⟩⟩
  | 44 => ⟨6, some ⟨scheme44, [9, 18, 19, 0, 46, 3, 26], addr44⟩⟩
  | 45 => ⟨6, some ⟨scheme45, [8, 18, 46, 0, 24, 40], addr45⟩⟩
  | 46 => ⟨6, some ⟨scheme46, [9, 19, 18, 0, 24, 40, 20], addr46⟩⟩
  | 47 => ⟨6, some ⟨scheme47, [9, 19, 18, 0, 40, 45, 44, 47], addr47⟩⟩
  | 48 => ⟨6, some ⟨scheme48, [0, 19, 22, 1, 17, 2, 40, 48, 49], addr48⟩⟩
  | 49 => ⟨6, some ⟨scheme49, [9, 19, 2, 42, 8, 26, 36], addr49⟩⟩
  | 50 => ⟨6, some ⟨scheme50, [15, 18, 12, 9, 19, 30], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x10]

end Levine.ChartWalshPrice.SignedPivot3_655


namespace Levine.ChartWalshPrice.SignedPivot3_655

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

theorem paidImage5 : Star.test rotation3 plan pool guard hints bank ⟨5, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage6 : Star.test rotation3 plan pool guard hints bank ⟨6, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage7 : Star.test rotation3 plan pool guard hints bank ⟨7, by decide⟩ = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_655
