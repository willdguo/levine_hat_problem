import Levine.ChartWalshData.SignedPivot3_519Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot3_519

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 519) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_519


namespace Levine.ChartWalshPrice.SignedPivot3_519

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot3_519


namespace Levine.ChartWalshPrice.SignedPivot3_519

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 3 519 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot3_519


namespace Levine.ChartWalshPrice.SignedPivot3_519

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
      | 4 => 24
      | 5 => 12290
      | _ => 0

def scheme2 : Scheme 3 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun j => match j with
      | 6 => 16394
      | _ => 0

def scheme3 : Scheme 3 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun j => match j with
      | 2 => 20486
      | 4 => 24578
      | _ => 0

def scheme4 : Scheme 3 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun j => match j with
      | 2 => 20490
      | 4 => 28674
      | _ => 0

def scheme5 : Scheme 3 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun _ => 0

def scheme6 : Scheme 3 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun j => match j with
      | 2 => 28
      | 3 => 20494
      | _ => 0

def scheme7 : Scheme 3 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr7 : ℕ → ℕ := fun j => match j with
      | 7 => 12294
      | _ => 0

def scheme8 : Scheme 3 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun j => match j with
      | 7 => 32770
      | _ => 0

def scheme9 : Scheme 3 := ⟨[9], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr9 : ℕ → ℕ := fun j => match j with
      | 3 => 20482
      | _ => 0

def scheme10 : Scheme 3 := ⟨[10], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr10 : ℕ → ℕ := fun j => match j with
      | 1 => 16402
      | _ => 0

def scheme11 : Scheme 3 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr11 : ℕ → ℕ := fun _ => 0

def scheme12 : Scheme 3 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr12 : ℕ → ℕ := fun j => match j with
      | 2 => 36866
      | 3 => 20498
      | _ => 0

def scheme13 : Scheme 3 := ⟨[13], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr13 : ℕ → ℕ := fun j => match j with
      | 6 => 16390
      | _ => 0

def scheme14 : Scheme 3 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr14 : ℕ → ℕ := fun j => match j with
      | 4 => 28678
      | 5 => 32774
      | _ => 0

def scheme15 : Scheme 3 := ⟨[15], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr15 : ℕ → ℕ := fun j => match j with
      | 1 => 16386
      | 6 => 16398
      | _ => 0

def scheme16 : Scheme 6 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr16 : ℕ → ℕ := fun j => match j with
      | 25 => 2
      | 29 => 22
      | 51 => 4098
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
def addr18 : ℕ → ℕ := fun j => match j with
      | 35 => 142
      | _ => 0

def scheme19 : Scheme 6 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr19 : ℕ → ℕ := fun _ => 0

def scheme20 : Scheme 6 := ⟨[3, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr20 : ℕ → ℕ := fun j => match j with
      | 14 => 146
      | _ => 0

def scheme21 : Scheme 6 := ⟨[2, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr21 : ℕ → ℕ := fun _ => 0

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
def addr24 : ℕ → ℕ := fun j => match j with
      | 14 => 26
      | 59 => 166
      | _ => 0

def scheme25 : Scheme 6 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr25 : ℕ → ℕ := fun j => match j with
      | 62 => 30
      | _ => 0

def scheme26 : Scheme 6 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr26 : ℕ → ℕ := fun j => match j with
      | 62 => 34
      | _ => 0

def scheme27 : Scheme 6 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr27 : ℕ → ℕ := fun j => match j with
      | 62 => 70
      | _ => 0

def scheme28 : Scheme 6 := ⟨[1, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr28 : ℕ → ℕ := fun j => match j with
      | 35 => 4
      | _ => 0

def scheme29 : Scheme 6 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr29 : ℕ → ℕ := fun j => match j with
      | 10 => 74
      | 12 => 102
      | 58 => 4102
      | 60 => 8202
      | _ => 0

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
      | 39 => 150
      | 51 => 82
      | 53 => 154
      | 61 => 158
      | _ => 0

def scheme32 : Scheme 6 := ⟨[7, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr32 : ℕ → ℕ := fun j => match j with
      | 47 => 6
      | _ => 0

def scheme33 : Scheme 6 := ⟨[5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr33 : ℕ → ℕ := fun j => match j with
      | 15 => 106
      | _ => 0

def scheme34 : Scheme 6 := ⟨[4, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr34 : ℕ → ℕ := fun j => match j with
      | 57 => 162
      | _ => 0

def scheme35 : Scheme 6 := ⟨[7, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr35 : ℕ → ℕ := fun j => match j with
      | 15 => 174
      | 39 => 130
      | _ => 0

def scheme36 : Scheme 6 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr36 : ℕ → ℕ := fun j => match j with
      | 43 => 110
      | _ => 0

def scheme37 : Scheme 6 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr37 : ℕ → ℕ := fun j => readGuide #[0x26000000080000000000000000000000000000000a000000760000007200000000] (j % 9)

def scheme38 : Scheme 6 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr38 : ℕ → ℕ := fun j => match j with
      | 13 => 170
      | 59 => 178
      | _ => 0

def scheme39 : Scheme 6 := ⟨[7, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr39 : ℕ → ℕ := fun _ => 0

def scheme40 : Scheme 6 := ⟨[4, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr40 : ℕ → ℕ := fun j => match j with
      | 13 => 182
      | 59 => 12
      | 60 => 86
      | _ => 0

def scheme41 : Scheme 6 := ⟨[5, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr41 : ℕ → ℕ := fun j => match j with
      | 13 => 8194
      | _ => 0

def scheme42 : Scheme 6 := ⟨[2, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr42 : ℕ → ℕ := fun j => match j with
      | 30 => 42
      | 46 => 46
      | _ => 0

def scheme43 : Scheme 6 := ⟨[3, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr43 : ℕ → ℕ := fun j => readGuide #[0xe0000000000000000000000000000005a0000200e0000003200000000000000000000003600000000] (j % 13)

def scheme44 : Scheme 6 := ⟨[7, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr44 : ℕ → ℕ := fun j => match j with
      | 15 => 186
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
      | 37 => 134
      | 39 => 16
      | 55 => 122
      | _ => 0

def scheme47 : Scheme 6 := ⟨[4, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr47 : ℕ → ℕ := fun j => match j with
      | 44 => 138
      | _ => 0

def scheme48 : Scheme 6 := ⟨[3, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr48 : ℕ → ℕ := fun j => match j with
      | 26 => 18
      | 29 => 58
      | 30 => 94
      | 31 => 20
      | _ => 0

def scheme49 : Scheme 6 := ⟨[2, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr49 : ℕ → ℕ := fun j => match j with
      | 29 => 4106
      | 30 => 4110
      | 51 => 62
      | 62 => 78
      | _ => 0

def scheme50 : Scheme 6 := ⟨[1, 14], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 3), (1, 4), (2, 5), (3, 0), (4, 1), (5, 2)]⟩,
  ⟨[0, 1], [(3, 0), (4, 1), (5, 2)]⟩]⟩
def addr50 : ℕ → ℕ := fun j => match j with
      | 26 => 66
      | 29 => 98
      | 37 => 8198
      | 43 => 126
      | _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨3, some ⟨scheme1, [21, 4, 22, 23], addr1⟩⟩
  | 2 => ⟨3, some ⟨scheme2, [24, 4, 25, 26, 27], addr2⟩⟩
  | 3 => ⟨3, some ⟨scheme3, [21, 4, 27], addr3⟩⟩
  | 4 => ⟨3, some ⟨scheme4, [28, 4, 29, 30], addr4⟩⟩
  | 5 => ⟨3, some ⟨scheme5, [24, 0, 22, 31, 32], addr5⟩⟩
  | 6 => ⟨3, some ⟨scheme6, [28, 33, 4], addr6⟩⟩
  | 7 => ⟨3, some ⟨scheme7, [2, 24, 22], addr7⟩⟩
  | 8 => ⟨3, some ⟨scheme8, [33, 4, 29, 28, 34], addr8⟩⟩
  | 9 => ⟨3, some ⟨scheme9, [24, 20, 29, 35], addr9⟩⟩
  | 10 => ⟨3, some ⟨scheme10, [33, 4, 28, 36], addr10⟩⟩
  | 11 => ⟨3, some ⟨scheme11, [28, 37, 4, 25, 33], addr11⟩⟩
  | 12 => ⟨3, some ⟨scheme12, [21, 33, 4], addr12⟩⟩
  | 13 => ⟨3, some ⟨scheme13, [37, 4, 21, 22, 28], addr13⟩⟩
  | 14 => ⟨3, some ⟨scheme14, [21, 4, 24, 22], addr14⟩⟩
  | 15 => ⟨3, some ⟨scheme15, [30, 38, 4], addr15⟩⟩
  | 16 => ⟨6, some ⟨scheme16, [0, 21, 22, 23, 24, 25, 26, 27], addr16⟩⟩
  | 17 => ⟨6, some ⟨scheme17, [0, 28, 29, 30, 21, 27, 1, 2], addr17⟩⟩
  | 18 => ⟨6, some ⟨scheme18, [2, 21, 22, 31, 0, 26, 27, 3, 32], addr18⟩⟩
  | 19 => ⟨6, some ⟨scheme19, [2, 33, 34, 35, 36, 29, 37], addr19⟩⟩
  | 20 => ⟨6, some ⟨scheme20, [2, 27, 28, 4, 30], addr20⟩⟩
  | 21 => ⟨6, some ⟨scheme21, [2, 25, 38, 5, 37], addr21⟩⟩
  | 22 => ⟨6, some ⟨scheme22, [2, 23, 26, 39, 3, 40, 41], addr22⟩⟩
  | 23 => ⟨6, some ⟨scheme23, [0, 38, 2, 27, 26, 42, 23, 21], addr23⟩⟩
  | 24 => ⟨6, some ⟨scheme24, [2, 31, 38, 43, 21, 36, 6, 7, 8], addr24⟩⟩
  | 25 => ⟨6, some ⟨scheme25, [0, 33, 2, 34, 44, 40, 9], addr25⟩⟩
  | 26 => ⟨6, some ⟨scheme26, [2, 33, 38, 8, 32, 28, 45], addr26⟩⟩
  | 27 => ⟨6, some ⟨scheme27, [2, 22, 36, 10, 25, 38], addr27⟩⟩
  | 28 => ⟨6, some ⟨scheme28, [2, 28, 7, 39, 11, 43, 21, 25, 46], addr28⟩⟩
  | 29 => ⟨6, some ⟨scheme29, [2, 38, 21, 47, 27, 31], addr29⟩⟩
  | 30 => ⟨6, some ⟨scheme30, [0, 38, 2, 45, 37, 9, 42, 25, 48], addr30⟩⟩
  | 31 => ⟨6, some ⟨scheme31, [2, 31, 8, 42, 47, 5, 40, 12, 13], addr31⟩⟩
  | 32 => ⟨6, some ⟨scheme32, [2, 25, 47, 7, 23, 40], addr32⟩⟩
  | 33 => ⟨6, some ⟨scheme33, [2, 38, 33, 35, 37], addr33⟩⟩
  | 34 => ⟨6, some ⟨scheme34, [0, 38, 27, 5, 1, 40, 49], addr34⟩⟩
  | 35 => ⟨6, some ⟨scheme35, [2, 38, 8, 42, 47, 39, 50], addr35⟩⟩
  | 36 => ⟨6, some ⟨scheme36, [7, 33, 5, 39, 28, 51], addr36⟩⟩
  | 37 => ⟨6, some ⟨scheme37, [0, 47, 39, 2, 26, 46, 14], addr37⟩⟩
  | 38 => ⟨6, some ⟨scheme38, [2, 37, 38, 8, 52, 53, 15], addr38⟩⟩
  | 39 => ⟨6, some ⟨scheme39, [2, 33, 0, 42, 7, 35, 22], addr39⟩⟩
  | 40 => ⟨6, some ⟨scheme40, [2, 33, 13, 9, 35, 7, 21, 43, 27], addr40⟩⟩
  | 41 => ⟨6, some ⟨scheme41, [2, 25, 37, 45, 36, 7], addr41⟩⟩
  | 42 => ⟨6, some ⟨scheme42, [2, 31, 36, 16, 37, 54, 47, 55], addr42⟩⟩
  | 43 => ⟨6, some ⟨scheme43, [7, 33, 35, 36, 27, 38], addr43⟩⟩
  | 44 => ⟨6, some ⟨scheme44, [2, 38, 45, 56, 7, 32, 37], addr44⟩⟩
  | 45 => ⟨6, some ⟨scheme45, [0, 22, 5, 33, 45, 41, 27, 17], addr45⟩⟩
  | 46 => ⟨6, some ⟨scheme46, [2, 33, 41, 12, 44, 5, 8, 11, 57], addr46⟩⟩
  | 47 => ⟨6, some ⟨scheme47, [7, 28, 22, 0, 11, 57, 40, 21, 58], addr47⟩⟩
  | 48 => ⟨6, some ⟨scheme48, [6, 33, 2, 44, 21, 56, 23, 47], addr48⟩⟩
  | 49 => ⟨6, some ⟨scheme49, [2, 33, 14, 46, 31, 18, 59, 19], addr49⟩⟩
  | 50 => ⟨6, some ⟨scheme50, [13, 33, 0, 25, 60, 5, 11, 45], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x15]

end Levine.ChartWalshPrice.SignedPivot3_519
