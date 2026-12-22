import Levine.ChartWalshData.SignedPivot4_5857Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_5857

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Fixed

def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[2], [(5, 4), (4, 5), (5, 4), (3, 2), (2, 3), (3, 2)]⟩,
  ⟨[3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(7, 5), (7, 4), (7, 1), (7, 0), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2)]⟩,
  ⟨[2, 3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(7, 5), (7, 4), (7, 1), (7, 0), (5, 4), (4, 5), (5, 4), (3, 1), (3, 0), (2, 1), (2, 0)]⟩,
  ⟨[2, 3, 1, 0, 2, 3, 1, 0, 2, 3, 0, 1, 3], [(7, 3), (7, 1), (7, 0), (6, 7), (6, 1), (6, 0), (5, 7), (5, 4), (5, 1), (5, 0), (7, 5), (4, 5), (5, 4), (2, 3), (2, 1), (2, 0), (1, 3), (1, 0), (3, 1), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3], [(7, 4), (7, 3), (7, 1), (7, 0), (6, 7), (6, 4), (6, 1), (6, 0), (5, 7), (5, 4), (5, 1), (5, 0), (7, 5), (3, 2), (3, 1), (3, 0), (2, 3), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3], [(7, 5), (7, 2), (7, 1), (7, 0), (6, 7), (6, 4), (6, 1), (6, 0), (5, 7), (5, 4), (5, 1), (5, 0), (7, 5), (3, 2), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3], [(7, 5), (7, 4), (7, 2), (7, 1), (7, 0), (6, 7), (6, 1), (6, 0), (5, 7), (5, 4), (5, 1), (5, 0), (7, 5), (4, 5), (5, 4), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 0), (3, 1), (0, 3), (0, 1), (1, 0)]⟩]

theorem verified : symmetries.all (Symmetry.Action.valid 5857) = true :=
  by kernel_check_true

def guard := Symmetry.guard symmetries Representatives.guard

theorem guard_ok : Pivot.Spaces.Safe 4 5857 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

def scheme1 : Scheme 4 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun j => match j with
      | 5 => 32784
      | 6 => 32785
      | _ => 0

def scheme3 : Scheme 4 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun _ => 0

def scheme4 : Scheme 4 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr4 : ℕ → ℕ := fun _ => 0

def scheme16 : Scheme 8 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr16 : ℕ → ℕ := fun j => match j with
      | 117 => 16
      | 118 => 17
      | _ => 0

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

def scheme37 : Scheme 8 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
def addr37 : ℕ → ℕ := fun j => readGuide #[0x35000000340000003000000033000000000000003200000000000000000000000000000037000000360000000000000031] (j % 13)

def frames37 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 3], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [], [], [0], [0]], ⟨![0, 7, 0, 0, 5, 6, 3, 0, 6, 5, 3, 8, 8, 15, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![1, 3], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [], [], [0], [0]], ⟨![0, 0, 7, 0, 5, 1, 4, 0, 6, 2, 4, 8, 8, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 7], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [], [], [0], [0]], ⟨![0, 0, 7, 0, 5, 1, 4, 0, 6, 2, 4, 8, 8, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry37 : Sparse.Entry 8 := ⟨scheme37, [0, 2], addr37⟩

theorem ok37 :
    LocalDoubleCut.Contraction.test grid4.rotate 5857 frames37 entry37
      (pool.extend plan 37) guard 37 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved37 : Star.Resolved 4 5857 (pool.extend plan 37) guard 37 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames37 entry37 (pool.extend plan 37) guard 37 ok37

def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 11], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 7, 0, 5, 1, 4, 8, 14, 10, 12, 0, 0, 0, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 13], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 7, 0, 5, 1, 4, 8, 14, 10, 12, 0, 0, 0, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 11], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 7, 0, 5, 1, 4, 8, 14, 10, 12, 0, 0, 0, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry19 : Sparse.Entry 8 := ⟨scheme19, [0], addr19⟩

theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 5857 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved19 : Star.Resolved 4 5857 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

def frames17 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 7], ![[], [0], [0], [], [], [0], [0], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1]], ⟨![0, 7, 0, 0, 5, 6, 3, 0, 6, 5, 3, 8, 8, 15, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![11, 14], ![[], [0, 1], [0, 1], [], [], [0, 1], [0, 1], [0], [0], [1], [1], [0], [0], [1], [1]], ⟨![0, 0, 7, 0, 5, 1, 4, 8, 14, 10, 12, 0, 0, 0, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![12, 13], ![[], [0, 1], [0, 1], [], [], [0, 1], [0, 1], [0], [0], [1], [1], [0], [0], [1], [1]], ⟨![0, 0, 7, 0, 5, 1, 4, 8, 14, 10, 12, 0, 0, 0, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry17 : Sparse.Entry 8 := ⟨scheme17, [0], addr17⟩

theorem ok17 :
    LocalDoubleCut.Contraction.test grid4.rotate 5857 frames17 entry17
      (pool.extend plan 17) guard 17 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved17 : Star.Resolved 4 5857 (pool.extend plan 17) guard 17 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames17 entry17 (pool.extend plan 17) guard 17 ok17

def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 7, 0, 5, 1, 4, 0, 6, 2, 4, 8, 8, 8, 8], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![3, 11], ![[], [], [], [0], [0], [0], [0], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1], [1], [1]], ⟨![0, 0, 7, 0, 5, 1, 4, 8, 14, 10, 12, 0, 0, 0, 0], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![7, 14], ![[], [], [], [0, 1], [0, 1], [0, 1], [0, 1], [0], [0], [0], [0], [1], [1], [1], [1]], ⟨![0, 0, 7, 8, 13, 9, 12, 0, 6, 2, 4, 0, 0, 0, 0], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![3, 10], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 7, 0, 5, 1, 4, 4, 2, 6, 0, 12, 12, 12, 12], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry16 : Sparse.Entry 8 := ⟨scheme16, [0, 1], addr16⟩

theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 5857 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved16 : Star.Resolved 4 5857 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

def frames4 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 1, 11], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 7, 0, 5, 1, 4, 8, 14, 10, 12, 0, 0, 0, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

def entry4 : Sparse.Entry 4 := ⟨scheme4, [], addr4⟩

theorem ok4 :
    LocalDoubleCut.Contraction.test grid4.rotate 5857 frames4 entry4
      (pool.extend plan 4) guard 4 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved4 : Star.Resolved 4 5857 (pool.extend plan 4) guard 4 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames4 entry4 (pool.extend plan 4) guard 4 ok4

def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 3, 11], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [1, 2], [0, 1, 2], [0, 1, 2], [1, 2], [2], [0, 2], [0, 2], [2]], ⟨![0, 0, 7, 0, 5, 1, 4, 8, 14, 10, 12, 0, 0, 0, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 3, 13], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2], [0, 2], [2], [2], [0, 2]], ⟨![0, 0, 7, 0, 5, 1, 4, 8, 14, 10, 12, 0, 0, 0, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 3, 11], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [1, 2], [0, 1, 2], [0, 1, 2], [1, 2], [2], [0, 2], [0, 2], [2]], ⟨![0, 0, 7, 0, 5, 1, 4, 8, 14, 10, 12, 0, 0, 0, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry3 : Sparse.Entry 4 := ⟨scheme3, [0], addr3⟩

theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 5857 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved3 : Star.Resolved 4 5857 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 3, 11], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2], [2], [2], [0, 2], [0, 2]], ⟨![0, 7, 0, 0, 5, 6, 3, 8, 14, 13, 11, 0, 0, 7, 7], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 3, 12], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2], [2], [2], [0, 2], [0, 2]], ⟨![0, 0, 7, 0, 5, 1, 4, 8, 14, 10, 12, 0, 0, 0, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry1 : Sparse.Entry 4 := ⟨scheme1, [], addr1⟩

theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 5857 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  kernel_check_true

theorem resolved1 : Star.Resolved 4 5857 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [], addr4⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 1], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0], addr17⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0], addr19⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0, 2], addr37⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0], [(6, 5), (6, 4), (1, 0), (0, 1), (1, 0)]⟩
theorem descent0_ok : descent0.valid 5857 = true := by kernel_check_true

def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 3, 1], [(6, 7), (6, 2), (4, 7), (4, 2), (0, 2)]⟩
theorem descent1_ok : descent1.valid 5857 = true := by kernel_check_true

def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 3, 1, 0, 2], [(6, 5), (6, 4), (5, 7), (5, 4), (5, 2), (4, 7), (4, 5), (4, 2), (5, 4), (3, 2), (2, 3), (3, 2), (1, 3), (1, 0), (0, 3), (0, 1), (1, 0)]⟩
theorem descent2_ok : descent2.valid 5857 = true := by kernel_check_true

def descent3 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[3, 1, 0, 2, 3, 0, 1, 2, 3, 0, 1, 3], [(7, 5), (7, 4), (7, 1), (7, 0), (6, 7), (6, 3), (6, 1), (6, 0), (4, 7), (4, 3), (4, 1), (4, 0), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2), (0, 2)]⟩
theorem descent3_ok : descent3.valid 5857 = true := by kernel_check_true

def descent4 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3], [(7, 5), (7, 4), (7, 2), (7, 1), (7, 0), (6, 7), (6, 5), (6, 4), (6, 1), (6, 0), (5, 7), (5, 4), (5, 1), (5, 0), (7, 5), (4, 5), (5, 4), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 0), (3, 1), (0, 1), (1, 0)]⟩
theorem descent4_ok : descent4.valid 5857 = true := by kernel_check_true

theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 5857 (pool.extend plan p) guard p) ∨ Star.Redirect 4 5857 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inr resolved1))
      (Star.Tail.step (a:=2) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=3) (by decide) (Or.inl (Or.inr resolved3))
      (Star.Tail.step (a:=4) (by decide) (Or.inl (Or.inr resolved4))
      (Star.Tail.step (a:=5) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=6) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=7) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=8) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=9) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=10) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=11) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=12) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=14) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=15) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inr resolved16))
      (Star.Tail.step (a:=17) (by decide) (Or.inl (Or.inr resolved17))
      (Star.Tail.step (a:=18) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inr resolved19))
      (Star.Tail.step (a:=20) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=21) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=22) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=23) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=24) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=25) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=26) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=27) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=28) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=29) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=30) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=31) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=32) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=33) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=34) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=35) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=36) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=37) (by decide) (Or.inl (Or.inr resolved37))
      (Star.Tail.step (a:=38) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=39) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=40) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=41) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=42) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=43) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=44) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=45) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=46) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=47) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=48) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=49) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=50) (by decide) (Or.inr (Star.smaller descent4_ok (by kernel_check_true)))
      (Star.Tail.step (a:=51) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=52) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=53) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=54) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=55) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=56) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=57) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=58) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=59) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=60) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=61) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=62) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=63) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=64) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=65) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=66) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))


end Levine.ChartWalshPrice.SignedPivot4_5857
