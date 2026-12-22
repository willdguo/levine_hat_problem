import Levine.ChartWalshData.SignedPivot4_5822Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_5822

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Fixed

def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩]

theorem verified : symmetries.all (Symmetry.Action.valid 5822) = true :=
  by kernel_check_true

def guard := Symmetry.guard symmetries Representatives.guard

theorem guard_ok : Pivot.Spaces.Safe 4 5822 guard :=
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

def scheme7 : Scheme 4 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr7 : ℕ → ℕ := fun _ => 0

def scheme8 : Scheme 4 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun _ => 0

def scheme10 : Scheme 4 := ⟨[10], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr10 : ℕ → ℕ := fun _ => 0

def scheme13 : Scheme 4 := ⟨[13], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr13 : ℕ → ℕ := fun _ => 0

def scheme15 : Scheme 4 := ⟨[15], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr15 : ℕ → ℕ := fun _ => 0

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

def scheme28 : Scheme 8 := ⟨[1, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr28 : ℕ → ℕ := fun _ => 0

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

def scheme49 : Scheme 8 := ⟨[2, 13], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr49 : ℕ → ℕ := fun _ => 0

def frames49 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 6], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0], [], [0], []], ⟨![7, 0, 0, 1, 3, 0, 0, 6, 3, 14, 9, 3, 0, 15, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![3, 4], ![[0, 1], [], [0, 1], [0], [1], [0], [1], [1], [0], [1], [0], [0, 1], [], [0, 1], []], ⟨![5, 0, 2, 0, 0, 1, 3, 5, 2, 13, 8, 1, 0, 13, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0], [], [0], []], ⟨![0, 0, 7, 5, 0, 4, 3, 5, 7, 13, 13, 4, 0, 8, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 5], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [0, 1], [1], [0, 1], [1], [0], [], [0], []], ⟨![0, 0, 7, 1, 4, 0, 7, 1, 3, 9, 9, 4, 0, 8, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry49 : Sparse.Entry 8 := ⟨scheme49, [0, 1], addr49⟩

theorem ok49 :
    LocalDoubleCut.Contraction.test grid4.rotate 5822 frames49 entry49
      (pool.extend plan 49) guard 49 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved49 : Star.Resolved 4 5822 (pool.extend plan 49) guard 49 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames49 entry49 (pool.extend plan 49) guard 49 ok49

def frames47 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 12], ![[0, 1], [1], [0], [], [0, 1], [1], [0], [0], [1], [0, 1], [], [0], [1], [0, 1], []], ⟨![7, 0, 0, 0, 2, 1, 1, 7, 2, 15, 8, 3, 0, 15, 0], ![⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry47 : Sparse.Entry 8 := ⟨scheme47, [2], addr47⟩

theorem ok47 :
    LocalDoubleCut.Contraction.test grid4.rotate 5822 frames47 entry47
      (pool.extend plan 47) guard 47 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved47 : Star.Resolved 4 5822 (pool.extend plan 47) guard 47 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames47 entry47 (pool.extend plan 47) guard 47 ok47

def frames46 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 12], ![[0, 1], [1], [0], [0, 1], [], [0], [1], [1], [0], [], [0, 1], [0], [1], [0, 1], []], ⟨![7, 0, 0, 7, 5, 6, 6, 0, 5, 8, 15, 3, 0, 15, 0], ![⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry46 : Sparse.Entry 8 := ⟨scheme46, [2], addr46⟩

theorem ok46 :
    LocalDoubleCut.Contraction.test grid4.rotate 5822 frames46 entry46
      (pool.extend plan 46) guard 46 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved46 : Star.Resolved 4 5822 (pool.extend plan 46) guard 46 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames46 entry46 (pool.extend plan 46) guard 46 ok46

def frames45 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 12], ![[0, 1], [1], [0], [1], [0], [], [0, 1], [0, 1], [], [0], [1], [0], [1], [0, 1], []], ⟨![7, 0, 0, 0, 2, 1, 1, 7, 2, 15, 8, 3, 0, 15, 0], ![⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry45 : Sparse.Entry 8 := ⟨scheme45, [2], addr45⟩

theorem ok45 :
    LocalDoubleCut.Contraction.test grid4.rotate 5822 frames45 entry45
      (pool.extend plan 45) guard 45 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved45 : Star.Resolved 4 5822 (pool.extend plan 45) guard 45 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames45 entry45 (pool.extend plan 45) guard 45 ok45

def frames44 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 12], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [], [0, 1], [1], [0], [0], [1], [0, 1], []], ⟨![7, 0, 0, 7, 5, 6, 6, 0, 5, 8, 15, 3, 0, 15, 0], ![⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry44 : Sparse.Entry 8 := ⟨scheme44, [2], addr44⟩

theorem ok44 :
    LocalDoubleCut.Contraction.test grid4.rotate 5822 frames44 entry44
      (pool.extend plan 44) guard 44 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved44 : Star.Resolved 4 5822 (pool.extend plan 44) guard 44 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames44 entry44 (pool.extend plan 44) guard 44 ok44

def frames35 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 7], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [1], [0], [], [0, 1], [0, 1], [], [0], [1]], ⟨![7, 0, 0, 7, 5, 6, 6, 0, 5, 8, 15, 3, 0, 15, 0], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![3, 10], ![[1], [0, 1], [0], [0], [0, 1], [1], [], [0, 1], [0], [], [1], [1], [], [0], [0, 1]], ⟨![8, 8, 7, 0, 13, 9, 6, 8, 2, 8, 0, 12, 0, 8, 8], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 5], ![[1], [0], [0, 1], [0, 1], [0], [1], [], [0], [0, 1], [], [1], [1], [], [0, 1], [0]], ⟨![1, 0, 6, 1, 5, 0, 6, 0, 3, 8, 9, 5, 0, 9, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry35 : Sparse.Entry 8 := ⟨scheme35, [0, 2], addr35⟩

theorem ok35 :
    LocalDoubleCut.Contraction.test grid4.rotate 5822 frames35 entry35
      (pool.extend plan 35) guard 35 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved35 : Star.Resolved 4 5822 (pool.extend plan 35) guard 35 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames35 entry35 (pool.extend plan 35) guard 35 ok35

def frames34 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 6], ![[0], [0, 1], [1], [], [0], [0, 1], [1], [0], [], [1], [0, 1], [0], [], [1], [0, 1]], ⟨![5, 3, 1, 0, 0, 2, 0, 5, 2, 14, 11, 1, 0, 14, 3], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 9], ![[0], [0, 1], [1], [], [0], [0, 1], [1], [0], [], [1], [0, 1], [0], [], [1], [0, 1]], ⟨![0, 8, 15, 0, 5, 9, 14, 0, 2, 0, 0, 4, 0, 0, 8], ![⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 9], ![[0], [0, 1], [1], [], [0], [0, 1], [1], [0], [], [1], [0, 1], [0], [], [1], [0, 1]], ⟨![5, 13, 15, 0, 0, 12, 14, 5, 2, 0, 5, 1, 0, 0, 13], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 2], ![[0, 1], [0], [1], [], [0, 1], [0], [1], [0, 1], [], [1], [0], [0, 1], [], [1], [0]], ⟨![7, 0, 0, 0, 2, 1, 1, 7, 2, 15, 8, 3, 0, 15, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry34 : Sparse.Entry 8 := ⟨scheme34, [0], addr34⟩

theorem ok34 :
    LocalDoubleCut.Contraction.test grid4.rotate 5822 frames34 entry34
      (pool.extend plan 34) guard 34 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved34 : Star.Resolved 4 5822 (pool.extend plan 34) guard 34 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames34 entry34 (pool.extend plan 34) guard 34 ok34

def frames33 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 6], ![[0, 1], [1], [0], [0, 1], [], [0], [1], [], [0, 1], [1], [0], [0, 1], [], [0], [1]], ⟨![1, 6, 0, 1, 5, 6, 0, 0, 3, 14, 15, 5, 0, 15, 6], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![5, 8], ![[1], [0, 1], [0], [1], [], [0], [0, 1], [], [1], [0, 1], [0], [1], [], [0], [0, 1]], ⟨![2, 3, 6, 2, 5, 0, 5, 0, 0, 11, 9, 6, 0, 9, 3], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 8], ![[1], [0, 1], [0], [1], [], [0], [0, 1], [], [1], [0, 1], [0], [1], [], [0], [0, 1]], ⟨![2, 5, 0, 2, 5, 6, 3, 0, 0, 13, 15, 6, 0, 15, 5], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 9], ![[0], [1], [0, 1], [0], [], [0, 1], [1], [], [0], [1], [0, 1], [0], [], [0, 1], [1]], ⟨![0, 8, 15, 0, 5, 9, 14, 0, 2, 0, 0, 4, 0, 0, 8], ![⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![3, 9], ![[0], [1], [0, 1], [0], [], [0, 1], [1], [], [0], [1], [0, 1], [0], [], [0, 1], [1]], ⟨![0, 8, 15, 0, 5, 9, 14, 0, 2, 0, 0, 4, 0, 0, 8], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![5, 6], ![[0, 1], [1], [0], [0, 1], [], [0], [1], [], [0, 1], [1], [0], [0, 1], [], [0], [1]], ⟨![7, 6, 6, 7, 5, 0, 0, 0, 5, 14, 9, 3, 0, 9, 6], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry33 : Sparse.Entry 8 := ⟨scheme33, [0], addr33⟩

theorem ok33 :
    LocalDoubleCut.Contraction.test grid4.rotate 5822 frames33 entry33
      (pool.extend plan 33) guard 33 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved33 : Star.Resolved 4 5822 (pool.extend plan 33) guard 33 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames33 entry33 (pool.extend plan 33) guard 33 ok33

def frames28 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 12], ![[], [0], [0], [0, 1], [0, 1], [1], [1], [0], [0], [], [], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 7, 0, 5, 1, 6, 0, 2, 8, 8, 4, 0, 8, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry28 : Sparse.Entry 8 := ⟨scheme28, [2], addr28⟩

theorem ok28 :
    LocalDoubleCut.Contraction.test grid4.rotate 5822 frames28 entry28
      (pool.extend plan 28) guard 28 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved28 : Star.Resolved 4 5822 (pool.extend plan 28) guard 28 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames28 entry28 (pool.extend plan 28) guard 28 ok28

def frames25 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 12], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [0], [], [], [0], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 7, 0, 5, 1, 6, 0, 2, 8, 8, 4, 0, 8, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry25 : Sparse.Entry 8 := ⟨scheme25, [0, 2], addr25⟩

theorem ok25 :
    LocalDoubleCut.Contraction.test grid4.rotate 5822 frames25 entry25
      (pool.extend plan 25) guard 25 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved25 : Star.Resolved 4 5822 (pool.extend plan 25) guard 25 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames25 entry25 (pool.extend plan 25) guard 25 ok25

def frames24 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 6], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [], [0], [], [0], [0, 1], [1], [0, 1], [1]], ⟨![7, 0, 0, 1, 3, 0, 0, 0, 5, 8, 15, 5, 6, 9, 6], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![8, 12], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [], [0], [], [0], [0, 1], [1], [0, 1], [1]], ⟨![2, 0, 5, 2, 5, 3, 6, 0, 0, 8, 10, 6, 0, 10, 0], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 13], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [], [0], [], [0], [1], [0, 1], [1], [0, 1]], ⟨![0, 0, 7, 8, 13, 9, 14, 0, 2, 8, 8, 12, 8, 0, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 3], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [], [0], [], [0], [1], [0, 1], [1], [0, 1]], ⟨![7, 0, 0, 0, 2, 1, 1, 0, 5, 8, 15, 4, 7, 8, 7], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry24 : Sparse.Entry 8 := ⟨scheme24, [0, 1], addr24⟩

theorem ok24 :
    LocalDoubleCut.Contraction.test grid4.rotate 5822 frames24 entry24
      (pool.extend plan 24) guard 24 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved24 : Star.Resolved 4 5822 (pool.extend plan 24) guard 24 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames24 entry24 (pool.extend plan 24) guard 24 ok24

def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 6], ![[], [0, 1], [0, 1], [0], [0], [1], [1], [], [], [0, 1], [0, 1], [0], [0], [1], [1]], ⟨![0, 3, 4, 5, 0, 7, 0, 0, 2, 11, 11, 1, 5, 14, 6], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![3, 9], ![[], [1], [1], [0], [0], [0, 1], [0, 1], [], [], [1], [1], [0], [0], [0, 1], [0, 1]], ⟨![0, 8, 15, 0, 5, 9, 14, 0, 2, 0, 0, 4, 0, 0, 8], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 9], ![[], [1], [1], [0], [0], [0, 1], [0, 1], [], [], [1], [1], [0], [0], [0, 1], [0, 1]], ⟨![0, 8, 15, 5, 0, 12, 11, 0, 2, 0, 0, 1, 5, 5, 13], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![5, 9], ![[], [1], [1], [0, 1], [0, 1], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0], [0]], ⟨![0, 8, 15, 9, 12, 0, 7, 0, 2, 0, 0, 13, 9, 9, 1], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 4], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 7, 5, 0, 4, 3, 0, 2, 8, 8, 1, 5, 13, 5], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

def entry23 : Sparse.Entry 8 := ⟨scheme23, [0], addr23⟩

theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 5822 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved23 : Star.Resolved 4 5822 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23


end Levine.ChartWalshPrice.SignedPivot4_5822
