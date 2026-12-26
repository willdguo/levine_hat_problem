import Levine.ChartWalshData.SignedPivot5_2381Batched.Batch000

namespace Levine.ChartWalshPrice.SignedPivot5_2381

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 2381 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2381

namespace Levine.ChartWalshPrice.SignedPivot5_2381

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩]

end Levine.ChartWalshPrice.SignedPivot5_2381

namespace Levine.ChartWalshPrice.SignedPivot5_2381

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2381) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2381

namespace Levine.ChartWalshPrice.SignedPivot5_2381

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_2381

namespace Levine.ChartWalshPrice.SignedPivot5_2381

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 2381 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_2381

namespace Levine.ChartWalshPrice.SignedPivot5_2381

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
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

def scheme6 : Scheme 5 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun _ => 0

def scheme7 : Scheme 5 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr7 : ℕ → ℕ := fun _ => 0

def scheme8 : Scheme 5 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun _ => 0

def scheme9 : Scheme 5 := ⟨[9], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr9 : ℕ → ℕ := fun _ => 0

def scheme10 : Scheme 5 := ⟨[10], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr10 : ℕ → ℕ := fun _ => 0

def scheme11 : Scheme 5 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr11 : ℕ → ℕ := fun _ => 0

def scheme12 : Scheme 5 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr12 : ℕ → ℕ := fun _ => 0

def scheme13 : Scheme 5 := ⟨[13], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr13 : ℕ → ℕ := fun _ => 0

def scheme14 : Scheme 5 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr14 : ℕ → ℕ := fun _ => 0

def scheme15 : Scheme 5 := ⟨[15], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr15 : ℕ → ℕ := fun _ => 0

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
def addr19 : ℕ → ℕ := fun _ => 0

def scheme20 : Scheme 10 := ⟨[3, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr20 : ℕ → ℕ := fun _ => 0

def scheme21 : Scheme 10 := ⟨[2, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr21 : ℕ → ℕ := fun _ => 0

def scheme22 : Scheme 10 := ⟨[1, 6], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr22 : ℕ → ℕ := fun _ => 0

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

def scheme26 : Scheme 10 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr26 : ℕ → ℕ := fun _ => 0

def scheme27 : Scheme 10 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr27 : ℕ → ℕ := fun _ => 0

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

def scheme31 : Scheme 10 := ⟨[6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr31 : ℕ → ℕ := fun _ => 0

def scheme32 : Scheme 10 := ⟨[7, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr32 : ℕ → ℕ := fun _ => 0

def scheme33 : Scheme 10 := ⟨[5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr33 : ℕ → ℕ := fun _ => 0

def scheme34 : Scheme 10 := ⟨[4, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr34 : ℕ → ℕ := fun _ => 0

def scheme35 : Scheme 10 := ⟨[7, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr35 : ℕ → ℕ := fun _ => 0

def scheme36 : Scheme 10 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr36 : ℕ → ℕ := fun _ => 0

def scheme37 : Scheme 10 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr37 : ℕ → ℕ := fun _ => 0

def scheme38 : Scheme 10 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr38 : ℕ → ℕ := fun _ => 0

def scheme39 : Scheme 10 := ⟨[7, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr39 : ℕ → ℕ := fun _ => 0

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

def scheme42 : Scheme 10 := ⟨[2, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr42 : ℕ → ℕ := fun _ => 0

def scheme43 : Scheme 10 := ⟨[3, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr43 : ℕ → ℕ := fun _ => 0

def scheme44 : Scheme 10 := ⟨[7, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr44 : ℕ → ℕ := fun _ => 0

def scheme45 : Scheme 10 := ⟨[6, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr45 : ℕ → ℕ := fun _ => 0

def scheme46 : Scheme 10 := ⟨[5, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr46 : ℕ → ℕ := fun _ => 0

def scheme47 : Scheme 10 := ⟨[4, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr47 : ℕ → ℕ := fun _ => 0

def scheme48 : Scheme 10 := ⟨[3, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr48 : ℕ → ℕ := fun _ => 0

def scheme49 : Scheme 10 := ⟨[2, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr49 : ℕ → ℕ := fun _ => 0

def scheme50 : Scheme 10 := ⟨[1, 14], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
def addr50 : ℕ → ℕ := fun _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0, 4], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0, 5], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [0, 7], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [0, 7], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [0, 6], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0, 7], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [0, 7], addr9⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [0, 7], addr10⟩⟩
  | 11 => ⟨5, some ⟨scheme11, [0], addr11⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [0, 6], addr12⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [0], addr13⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [4, 0, 3], addr14⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [0], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 7], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 7, 1], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 7, 8, 2], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 7], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [0, 7], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [0, 7], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [0, 7], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0, 7], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0, 7], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [0, 7], addr25⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [0, 7, 9, 2], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [0, 7, 9, 2], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [0, 7, 9], addr28⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [0, 7, 10], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [0, 7], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [0, 7], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [0, 7, 8, 10], addr32⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [0, 7], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [0, 7, 10, 9], addr34⟩⟩
  | 35 => ⟨10, some ⟨scheme35, [0, 7], addr35⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [0, 7, 8, 10], addr36⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [0, 7], addr37⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [2, 0, 7, 1, 3], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [3, 7, 2, 0, 11], addr39⟩⟩
  | 40 => ⟨10, some ⟨scheme40, [3, 7, 0, 10, 2, 4], addr40⟩⟩
  | 41 => ⟨10, some ⟨scheme41, [3, 0, 11, 12, 10, 1], addr41⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [3, 0, 13, 7, 12, 14], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [3, 7, 1, 11, 0], addr43⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [0, 7, 10], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [0, 7, 14, 10], addr45⟩⟩
  | 46 => ⟨10, some ⟨scheme46, [0, 7, 1], addr46⟩⟩
  | 47 => ⟨10, some ⟨scheme47, [0, 13, 4], addr47⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [0, 7, 2], addr48⟩⟩
  | 49 => ⟨10, some ⟨scheme49, [0, 7], addr49⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [3, 0, 7, 4], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

end Levine.ChartWalshPrice.SignedPivot5_2381
