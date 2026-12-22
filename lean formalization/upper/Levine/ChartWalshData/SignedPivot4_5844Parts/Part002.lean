import Levine.ChartWalshData.SignedPivot4_5844Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_5844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Fixed

def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩]

theorem verified : symmetries.all (Symmetry.Action.valid 5844) = true :=
  by kernel_check_true

def guard := Symmetry.guard symmetries Representatives.guard

theorem guard_ok : Pivot.Spaces.Safe 4 5844 guard :=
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

def scheme5 : Scheme 4 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr5 : ℕ → ℕ := fun _ => 0

def scheme6 : Scheme 4 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun _ => 0

def scheme8 : Scheme 4 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun _ => 0

def scheme11 : Scheme 4 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr11 : ℕ → ℕ := fun _ => 0

def scheme13 : Scheme 4 := ⟨[13], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr13 : ℕ → ℕ := fun _ => 0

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

def scheme43 : Scheme 8 := ⟨[3, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr43 : ℕ → ℕ := fun _ => 0

def frames43 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![8, 10], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [1], [0], [0], [1], [0, 1], [], [], [0, 1]], ⟨![14, 14, 7, 2, 1, 13, 8, 12, 0, 2, 0, 14, 4, 0, 6], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 5], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1], [0], [], [], [0]], ⟨![0, 0, 7, 1, 12, 0, 11, 1, 3, 1, 13, 0, 4, 0, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 5], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1], [0], [], [], [0]], ⟨![0, 0, 7, 1, 12, 0, 11, 1, 3, 1, 13, 0, 4, 0, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 3], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1], [0], [], [], [0]], ⟨![0, 0, 7, 0, 13, 1, 10, 0, 2, 0, 12, 0, 4, 0, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry43 : Sparse.Entry 8 := ⟨scheme43, [1, 2, 4, 5], addr43⟩

theorem ok43 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames43 entry43
      (pool.extend plan 43) guard 43 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved43 : Star.Resolved 4 5844 (pool.extend plan 43) guard 43 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames43 entry43 (pool.extend plan 43) guard 43 ok43

def frames41 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 7], ![[0, 1], [0], [1], [0, 1], [], [1], [0], [1], [0], [0, 1], [], [0], [1], [], [0, 1]], ⟨![0, 0, 7, 0, 13, 1, 10, 0, 2, 0, 12, 0, 4, 0, 8], ![⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![3, 12], ![[0], [0, 1], [1], [0], [], [1], [0, 1], [1], [0, 1], [0], [], [0, 1], [1], [], [0]], ⟨![0, 4, 3, 0, 13, 5, 14, 4, 6, 0, 12, 4, 0, 0, 8], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 1], ![[0], [1], [0, 1], [0], [], [0, 1], [1], [0, 1], [1], [0], [], [1], [0, 1], [], [0]], ⟨![0, 0, 7, 0, 13, 1, 10, 0, 2, 0, 12, 0, 4, 0, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 5], ![[0], [0, 1], [1], [0], [], [1], [0, 1], [1], [0, 1], [0], [], [0, 1], [1], [], [0]], ⟨![0, 1, 6, 0, 13, 0, 11, 1, 3, 0, 12, 1, 5, 0, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry41 : Sparse.Entry 8 := ⟨scheme41, [0, 3], addr41⟩

theorem ok41 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames41 entry41
      (pool.extend plan 41) guard 41 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved41 : Star.Resolved 4 5844 (pool.extend plan 41) guard 41 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames41 entry41 (pool.extend plan 41) guard 41 ok41

def frames40 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![10, 12], ![[0], [0, 1], [1], [], [0], [0, 1], [1], [0, 1], [1], [], [0], [0, 1], [1], [], [0]], ⟨![12, 8, 3, 0, 1, 9, 14, 8, 6, 0, 0, 8, 0, 0, 4], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 1], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [1], [0, 1], [], [0], [1], [0, 1], [], [0]], ⟨![0, 0, 7, 0, 13, 1, 10, 0, 2, 0, 12, 0, 4, 0, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry40 : Sparse.Entry 8 := ⟨scheme40, [1, 2, 3], addr40⟩

theorem ok40 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames40 entry40
      (pool.extend plan 40) guard 40 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved40 : Star.Resolved 4 5844 (pool.extend plan 40) guard 40 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames40 entry40 (pool.extend plan 40) guard 40 ok40

def frames39 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![10, 12], ![[0, 1], [0], [1], [1], [0], [0, 1], [], [0, 1], [], [1], [0], [0], [1], [], [0, 1]], ⟨![8, 12, 3, 4, 1, 9, 10, 8, 2, 4, 0, 12, 0, 0, 0], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 10], ![[0], [1], [0, 1], [0, 1], [1], [0], [], [0], [], [0, 1], [1], [1], [0, 1], [], [0]], ⟨![0, 12, 11, 12, 1, 1, 10, 0, 2, 12, 0, 12, 8, 0, 8], ![⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 3], ![[0, 1], [0], [1], [1], [0], [0, 1], [], [0, 1], [], [1], [0], [0], [1], [], [0, 1]], ⟨![0, 0, 7, 0, 13, 1, 10, 0, 2, 0, 12, 0, 4, 0, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![3, 7], ![[1], [0, 1], [0], [0], [0, 1], [1], [], [1], [], [0], [0, 1], [0, 1], [0], [], [1]], ⟨![0, 0, 7, 0, 13, 1, 10, 0, 2, 0, 12, 0, 4, 0, 8], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩]

def entry39 : Sparse.Entry 8 := ⟨scheme39, [1, 2], addr39⟩

theorem ok39 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames39 entry39
      (pool.extend plan 39) guard 39 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved39 : Star.Resolved 4 5844 (pool.extend plan 39) guard 39 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames39 entry39 (pool.extend plan 39) guard 39 ok39

def frames38 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 12], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [], [0, 1], [0], [1], [0], [1], [], [0, 1]], ⟨![4, 0, 3, 0, 9, 1, 14, 0, 6, 0, 8, 0, 0, 0, 12], ![⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 10], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [], [0], [0, 1], [1], [0, 1], [1], [], [0]], ⟨![0, 12, 11, 12, 1, 1, 10, 0, 2, 12, 0, 12, 8, 0, 8], ![⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 3], ![[0, 1], [1], [0], [1], [0], [], [0, 1], [], [0, 1], [1], [0], [1], [0], [], [0, 1]], ⟨![7, 0, 0, 0, 10, 1, 13, 0, 5, 0, 11, 0, 3, 0, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry38 : Sparse.Entry 8 := ⟨scheme38, [1, 0], addr38⟩

theorem ok38 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames38 entry38
      (pool.extend plan 38) guard 38 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved38 : Star.Resolved 4 5844 (pool.extend plan 38) guard 38 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames38 entry38 (pool.extend plan 38) guard 38 ok38

def frames36 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 8], ![[0], [1], [0, 1], [1], [0, 1], [], [0], [0, 1], [1], [0], [], [0], [], [0, 1], [1]], ⟨![0, 2, 5, 2, 15, 1, 10, 2, 0, 0, 12, 0, 4, 2, 10], ![⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 7], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [1], [0, 1], [0], [], [0], [], [1], [0, 1]], ⟨![0, 0, 7, 0, 13, 1, 10, 0, 2, 0, 12, 0, 4, 0, 8], ![⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry36 : Sparse.Entry 8 := ⟨scheme36, [0], addr36⟩

theorem ok36 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames36 entry36
      (pool.extend plan 36) guard 36 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved36 : Star.Resolved 4 5844 (pool.extend plan 36) guard 36 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames36 entry36 (pool.extend plan 36) guard 36 ok36

def frames34 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 10], ![[0, 1], [1], [0], [], [0, 1], [1], [0], [0, 1], [], [0], [1], [0, 1], [], [0], [1]], ⟨![11, 12, 0, 0, 6, 13, 13, 11, 2, 7, 0, 11, 4, 7, 4], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩]

def entry34 : Sparse.Entry 8 := ⟨scheme34, [0], addr34⟩

theorem ok34 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames34 entry34
      (pool.extend plan 34) guard 34 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved34 : Star.Resolved 4 5844 (pool.extend plan 34) guard 34 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames34 entry34 (pool.extend plan 34) guard 34 ok34

def frames33 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 6], ![[0], [1], [0, 1], [0], [], [0, 1], [1], [], [0], [1], [0, 1], [0], [], [0, 1], [1]], ⟨![0, 10, 13, 0, 13, 11, 0, 0, 2, 10, 6, 0, 4, 10, 2], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![1, 3], ![[1], [0], [0, 1], [1], [], [0, 1], [0], [], [1], [0], [0, 1], [1], [], [0, 1], [0]], ⟨![0, 0, 7, 0, 13, 1, 10, 0, 2, 0, 12, 0, 4, 0, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry33 : Sparse.Entry 8 := ⟨scheme33, [0], addr33⟩

theorem ok33 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames33 entry33
      (pool.extend plan 33) guard 33 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved33 : Star.Resolved 4 5844 (pool.extend plan 33) guard 33 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames33 entry33 (pool.extend plan 33) guard 33 ok33

def frames27 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 12], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [0], [], [0], [], [0, 1], [1], [0, 1], [1]], ⟨![7, 0, 0, 4, 14, 5, 9, 7, 2, 7, 12, 3, 0, 3, 12], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry27 : Sparse.Entry 8 := ⟨scheme27, [0], addr27⟩

theorem ok27 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames27 entry27
      (pool.extend plan 27) guard 27 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved27 : Star.Resolved 4 5844 (pool.extend plan 27) guard 27 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames27 entry27 (pool.extend plan 27) guard 27 ok27

def frames26 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 12], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [], [0], [0], [], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 7, 4, 9, 5, 14, 0, 2, 0, 12, 4, 0, 4, 12], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry26 : Sparse.Entry 8 := ⟨scheme26, [0], addr26⟩

theorem ok26 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames26 entry26
      (pool.extend plan 26) guard 26 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved26 : Star.Resolved 4 5844 (pool.extend plan 26) guard 26 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames26 entry26 (pool.extend plan 26) guard 26 ok26

def frames24 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 10], ![[1], [], [1], [0, 1], [0], [0, 1], [0], [], [1], [], [1], [0, 1], [0], [0, 1], [0]], ⟨![12, 0, 11, 1, 0, 0, 7, 0, 14, 0, 0, 1, 9, 1, 5], ![⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry24 : Sparse.Entry 8 := ⟨scheme24, [0], addr24⟩

theorem ok24 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames24 entry24
      (pool.extend plan 24) guard 24 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved24 : Star.Resolved 4 5844 (pool.extend plan 24) guard 24 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames24 entry24 (pool.extend plan 24) guard 24 ok24

def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![5, 10], ![[], [1], [1], [0, 1], [0, 1], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0], [0]], ⟨![0, 12, 11, 13, 0, 0, 11, 0, 2, 12, 0, 13, 9, 1, 9], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry23 : Sparse.Entry 8 := ⟨scheme23, [0], addr23⟩

theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved23 : Star.Resolved 4 5844 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

def frames22 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 12], ![[], [0], [0], [0], [0], [], [], [0, 1], [0, 1], [1], [1], [1], [1], [0, 1], [0, 1]], ⟨![0, 7, 0, 7, 10, 1, 10, 3, 1, 4, 8, 4, 0, 3, 11], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry22 : Sparse.Entry 8 := ⟨scheme22, [0], addr22⟩

theorem ok22 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames22 entry22
      (pool.extend plan 22) guard 22 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved22 : Star.Resolved 4 5844 (pool.extend plan 22) guard 22 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames22 entry22 (pool.extend plan 22) guard 22 ok22

def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 12], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 7, 0, 13, 1, 10, 4, 6, 4, 8, 4, 0, 4, 12], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 7, 0, 13, 1, 10, 0, 2, 0, 12, 0, 4, 0, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry19 : Sparse.Entry 8 := ⟨scheme19, [0], addr19⟩

theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 5844 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true


end Levine.ChartWalshPrice.SignedPivot4_5844
