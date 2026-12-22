import Levine.ChartWalshData.SignedPivot4_4697Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_4697

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Fixed

def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩]

theorem verified : symmetries.all (Symmetry.Action.valid 4697) = true :=
  by kernel_check_true

def guard := Symmetry.guard symmetries Representatives.guard

theorem guard_ok : Pivot.Spaces.Safe 4 4697 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

def scheme1 : Scheme 4 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun _ => 0

def scheme2 : Scheme 4 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun _ => 0

def scheme3 : Scheme 4 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun _ => 0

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
def addr8 : ℕ → ℕ := fun _ => 0

def scheme11 : Scheme 4 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr11 : ℕ → ℕ := fun _ => 0

def scheme14 : Scheme 4 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr14 : ℕ → ℕ := fun _ => 0

def scheme16 : Scheme 8 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr16 : ℕ → ℕ := fun _ => 0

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

def scheme36 : Scheme 8 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr36 : ℕ → ℕ := fun _ => 0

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

def scheme50 : Scheme 8 := ⟨[1, 14], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr50 : ℕ → ℕ := fun _ => 0

def frames50 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 6], ![[], [0], [0], [0, 1], [0, 1], [1], [1], [1], [1], [0, 1], [0, 1], [0], [0], [], []], ⟨![0, 13, 0, 15, 14, 10, 0, 2, 0, 7, 11, 5, 9, 8, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 8], ![[], [0, 1], [0, 1], [0], [0], [1], [1], [1], [1], [0], [0], [0, 1], [0, 1], [], []], ⟨![0, 3, 14, 1, 0, 10, 0, 2, 0, 9, 5, 11, 7, 8, 8], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 9], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1], [0], [0], [], []], ⟨![0, 0, 13, 8, 9, 0, 10, 8, 10, 0, 12, 8, 4, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry50 : Sparse.Entry 8 := ⟨scheme50, [2], addr50⟩

theorem ok50 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames50 entry50
      (pool.extend plan 50) guard 50 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved50 : Star.Resolved 4 4697 (pool.extend plan 50) guard 50 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames50 entry50 (pool.extend plan 50) guard 50 ok50

def frames41 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 6], ![[0, 1], [1], [0], [0, 1], [], [0], [1], [0], [1], [0, 1], [], [1], [0], [], [0, 1]], ⟨![15, 2, 0, 15, 1, 5, 0, 13, 0, 7, 4, 10, 9, 8, 7], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 1], ![[0], [1], [0, 1], [0], [], [0, 1], [1], [0, 1], [1], [0], [], [1], [0, 1], [], [0]], ⟨![0, 0, 13, 0, 1, 8, 2, 0, 2, 8, 4, 8, 4, 8, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry41 : Sparse.Entry 8 := ⟨scheme41, [2, 0], addr41⟩

theorem ok41 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames41 entry41
      (pool.extend plan 41) guard 41 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved41 : Star.Resolved 4 4697 (pool.extend plan 41) guard 41 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames41 entry41 (pool.extend plan 41) guard 41 ok41

def frames40 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![5, 6], ![[0, 1], [0], [1], [], [0, 1], [0], [1], [0], [1], [], [0, 1], [0], [1], [], [0, 1]], ⟨![10, 8, 15, 0, 11, 0, 0, 8, 0, 8, 14, 0, 6, 8, 2], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 5], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [1], [0, 1], [], [0], [1], [0, 1], [], [0]], ⟨![0, 8, 5, 0, 1, 0, 10, 8, 10, 8, 4, 0, 12, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry40 : Sparse.Entry 8 := ⟨scheme40, [1, 0, 2], addr40⟩

theorem ok40 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames40 entry40
      (pool.extend plan 40) guard 40 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved40 : Star.Resolved 4 4697 (pool.extend plan 40) guard 40 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames40 entry40 (pool.extend plan 40) guard 40 ok40

def frames39 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 5], ![[1], [0, 1], [0], [0], [0, 1], [1], [], [1], [], [0], [0, 1], [0, 1], [0], [], [1]], ⟨![8, 5, 0, 13, 4, 0, 2, 8, 2, 5, 1, 13, 9, 8, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![12, 14], ![[1], [0, 1], [0], [0], [0, 1], [1], [], [1], [], [0], [0, 1], [0, 1], [0], [], [1]], ⟨![8, 12, 9, 4, 13, 0, 2, 8, 2, 12, 8, 4, 0, 8, 0], ![⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 1], ![[0], [1], [0, 1], [0, 1], [1], [0], [], [0], [], [0, 1], [1], [1], [0, 1], [], [0]], ⟨![0, 0, 13, 0, 1, 8, 2, 0, 2, 8, 4, 8, 4, 8, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 9], ![[0, 1], [0], [1], [1], [0], [0, 1], [], [0, 1], [], [1], [0], [0], [1], [], [0, 1]], ⟨![9, 1, 5, 8, 0, 1, 2, 9, 2, 0, 5, 9, 12, 8, 1], ![⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![5, 10], ![[0], [1], [0, 1], [0, 1], [1], [0], [], [0], [], [0, 1], [1], [1], [0, 1], [], [0]], ⟨![8, 4, 1, 12, 5, 0, 2, 8, 2, 4, 0, 12, 8, 8, 0], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 2], ![[0], [0, 1], [1], [1], [0, 1], [0], [], [0], [], [1], [0, 1], [0, 1], [1], [], [0]], ⟨![0, 13, 0, 13, 12, 8, 2, 0, 2, 5, 9, 5, 9, 8, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry39 : Sparse.Entry 8 := ⟨scheme39, [1], addr39⟩

theorem ok39 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames39 entry39
      (pool.extend plan 39) guard 39 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved39 : Star.Resolved 4 4697 (pool.extend plan 39) guard 39 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames39 entry39 (pool.extend plan 39) guard 39 ok39

def frames38 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 6], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [], [1], [0, 1], [0], [0, 1], [0], [], [1]], ⟨![2, 15, 0, 15, 12, 8, 0, 0, 0, 7, 9, 7, 9, 8, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 8], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [], [1], [0, 1], [0], [0, 1], [0], [], [1]], ⟨![2, 3, 12, 3, 0, 8, 0, 0, 0, 11, 5, 11, 5, 8, 10], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![6, 10], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [], [0]], ⟨![2, 6, 9, 6, 5, 8, 0, 0, 0, 14, 0, 14, 0, 8, 10], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry38 : Sparse.Entry 8 := ⟨scheme38, [1], addr38⟩

theorem ok38 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames38 entry38
      (pool.extend plan 38) guard 38 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved38 : Star.Resolved 4 4697 (pool.extend plan 38) guard 38 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames38 entry38 (pool.extend plan 38) guard 38 ok38

def frames36 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 8], ![[0], [1], [0, 1], [1], [0, 1], [], [0], [0, 1], [1], [0], [], [0], [], [0, 1], [1]], ⟨![0, 2, 15, 2, 3, 8, 2, 2, 0, 8, 4, 8, 4, 10, 10], ![⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry36 : Sparse.Entry 8 := ⟨scheme36, [0], addr36⟩

theorem ok36 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames36 entry36
      (pool.extend plan 36) guard 36 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved36 : Star.Resolved 4 4697 (pool.extend plan 36) guard 36 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames36 entry36 (pool.extend plan 36) guard 36 ok36

def frames28 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 3], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [0], [0], [], [], [0, 1], [0, 1], [1], [1]], ⟨![0, 13, 0, 0, 1, 5, 15, 13, 15, 8, 4, 5, 9, 8, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry28 : Sparse.Entry 8 := ⟨scheme28, [0], addr28⟩

theorem ok28 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames28 entry28
      (pool.extend plan 28) guard 28 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved28 : Star.Resolved 4 4697 (pool.extend plan 28) guard 28 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames28 entry28 (pool.extend plan 28) guard 28 ok28

def frames27 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 6], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [0], [], [0], [], [1], [0, 1], [1], [0, 1]], ⟨![0, 0, 13, 2, 3, 10, 0, 0, 2, 8, 4, 10, 6, 10, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry27 : Sparse.Entry 8 := ⟨scheme27, [0], addr27⟩

theorem ok27 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames27 entry27
      (pool.extend plan 27) guard 27 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved27 : Star.Resolved 4 4697 (pool.extend plan 27) guard 27 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames27 entry27 (pool.extend plan 27) guard 27 ok27

def frames26 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 6], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [], [0], [0], [], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 13, 2, 3, 10, 0, 0, 2, 8, 4, 10, 6, 10, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry26 : Sparse.Entry 8 := ⟨scheme26, [0], addr26⟩

theorem ok26 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames26 entry26
      (pool.extend plan 26) guard 26 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved26 : Star.Resolved 4 4697 (pool.extend plan 26) guard 26 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames26 entry26 (pool.extend plan 26) guard 26 ok26

def frames24 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 3], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [], [0], [], [0], [1], [0, 1], [1], [0, 1]], ⟨![0, 0, 13, 0, 1, 8, 2, 0, 2, 8, 4, 8, 4, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry24 : Sparse.Entry 8 := ⟨scheme24, [0], addr24⟩

theorem ok24 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames24 entry24
      (pool.extend plan 24) guard 24 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved24 : Star.Resolved 4 4697 (pool.extend plan 24) guard 24 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames24 entry24 (pool.extend plan 24) guard 24 ok24

def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 4], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 13, 1, 0, 9, 3, 0, 2, 8, 4, 9, 5, 9, 9], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry23 : Sparse.Entry 8 := ⟨scheme23, [0], addr23⟩

theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved23 : Star.Resolved 4 4697 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

def frames22 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 7], ![[], [0], [0], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1]], ⟨![0, 0, 13, 0, 1, 8, 2, 0, 2, 8, 4, 8, 4, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry22 : Sparse.Entry 8 := ⟨scheme22, [0], addr22⟩

theorem ok22 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames22 entry22
      (pool.extend plan 22) guard 22 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved22 : Star.Resolved 4 4697 (pool.extend plan 22) guard 22 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames22 entry22 (pool.extend plan 22) guard 22 ok22

def frames20 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 7], ![[0], [0], [], [], [0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 13, 0, 1, 8, 2, 0, 2, 8, 4, 8, 4, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry20 : Sparse.Entry 8 := ⟨scheme20, [0], addr20⟩

theorem ok20 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames20 entry20
      (pool.extend plan 20) guard 20 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved20 : Star.Resolved 4 4697 (pool.extend plan 20) guard 20 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames20 entry20 (pool.extend plan 20) guard 20 ok20

def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 13, 0, 1, 8, 2, 0, 2, 8, 4, 8, 4, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry19 : Sparse.Entry 8 := ⟨scheme19, [0], addr19⟩

theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved19 : Star.Resolved 4 4697 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

def frames18 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![0, 0, 13, 0, 1, 8, 2, 0, 2, 8, 4, 8, 4, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry18 : Sparse.Entry 8 := ⟨scheme18, [0], addr18⟩

theorem ok18 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames18 entry18
      (pool.extend plan 18) guard 18 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved18 : Star.Resolved 4 4697 (pool.extend plan 18) guard 18 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames18 entry18 (pool.extend plan 18) guard 18 ok18

def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 12], ![[], [], [], [0], [0], [0], [0], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1], [1], [1]], ⟨![0, 0, 13, 0, 1, 8, 2, 4, 6, 12, 0, 12, 0, 12, 12], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry16 : Sparse.Entry 8 := ⟨scheme16, [0], addr16⟩

theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 4697 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true


end Levine.ChartWalshPrice.SignedPivot4_4697
