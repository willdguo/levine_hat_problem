import Levine.ChartWalshData.SignedPivot4_1Parts.Part067

namespace Levine.ChartWalshPrice.SignedPivot4_1

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open LocalDoubleCut.Polar.Batch

theorem ok10 :
    LocalDoubleCut.Contraction.test grid4.rotate 1 frames10 entry10
      (pool.extend plan 10) guard 10 = true := by kernel_check_true

theorem resolved10 : Star.Resolved 4 1 (pool.extend plan 10) guard 10 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames10 entry10 (pool.extend plan 10) guard 10 ok10

def frames9 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [0, 1, 2], [], [0], [1, 2], [1], [0, 2], [2], [0, 1]], ⟨![11, 10, 0, 9, 0, 7, 0, 11, 8, 1, 10, 2, 9, 8, 3], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 5, 7], ![[2], [0, 2], [0], [0, 1, 2], [0, 1], [1], [1, 2], [2], [], [0], [0, 2], [0, 1], [0, 1, 2], [1, 2], [1]], ⟨![0, 1, 0, 5, 7, 0, 12, 0, 8, 1, 1, 5, 5, 4, 4], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 5, 6], ![[1, 2], [0, 2], [0, 1], [0, 1, 2], [0], [1], [2], [1, 2], [], [0, 1], [0, 2], [0], [0, 1, 2], [2], [1]], ⟨![12, 10, 7, 14, 0, 0, 0, 12, 8, 6, 10, 2, 14, 8, 4], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry9 : Sparse.Entry 4 := ⟨scheme9, [], addr9⟩

theorem ok9 :
    LocalDoubleCut.Contraction.test grid4.rotate 1 frames9 entry9
      (pool.extend plan 9) guard 9 = true := by kernel_check_true

theorem resolved9 : Star.Resolved 4 1 (pool.extend plan 9) guard 9 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames9 entry9 (pool.extend plan 9) guard 9 ok9

def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [], [0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2]], ⟨![11, 10, 0, 9, 0, 7, 0, 0, 3, 10, 1, 9, 2, 3, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![5, 6, 10], ![[0, 1], [0, 1, 2], [2], [1, 2], [0, 2], [0], [1], [], [0, 1], [0, 1, 2], [2], [1, 2], [0, 2], [0], [1]], ⟨![12, 12, 1, 8, 6, 0, 0, 0, 4, 12, 0, 8, 4, 4, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry8 : Sparse.Entry 4 := ⟨scheme8, [], addr8⟩

theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 1 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by kernel_check_true

theorem resolved8 : Star.Resolved 4 1 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

def frames7 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 7], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [2], [0, 1, 2], [1, 2], [0, 2], [0, 2], [1, 2], [0, 1, 2], [2]], ⟨![3, 2, 0, 1, 0, 7, 8, 0, 11, 2, 1, 1, 2, 3, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 5, 8], ![[1], [0, 1], [0], [0], [0, 1], [1], [], [1, 2], [2], [0, 2], [0, 1, 2], [0, 1, 2], [0, 2], [2], [1, 2]], ⟨![4, 5, 0, 1, 7, 0, 8, 12, 0, 9, 13, 13, 9, 8, 12], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![4, 5, 7], ![[1], [0], [0, 1], [0, 1], [0], [1], [], [2], [1, 2], [0, 2], [0, 1, 2], [0, 1, 2], [0, 2], [1, 2], [2]], ⟨![4, 2, 7, 6, 0, 0, 8, 0, 12, 2, 6, 6, 2, 4, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry7 : Sparse.Entry 4 := ⟨scheme7, [], addr7⟩

theorem ok7 :
    LocalDoubleCut.Contraction.test grid4.rotate 1 frames7 entry7
      (pool.extend plan 7) guard 7 = true := by kernel_check_true

theorem resolved7 : Star.Resolved 4 1 (pool.extend plan 7) guard 7 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames7 entry7 (pool.extend plan 7) guard 7 ok7

def frames6 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 6, 7], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [2], [1, 2], [0, 1, 2], [0, 2], [0, 1, 2], [0, 2], [2], [1, 2]], ⟨![8, 9, 0, 9, 3, 4, 0, 0, 0, 9, 1, 9, 1, 0, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![4, 6, 7], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [2], [1, 2], [0, 1, 2], [0, 2], [0, 1, 2], [0, 2], [2], [1, 2]], ⟨![8, 10, 3, 10, 0, 4, 0, 0, 0, 10, 2, 10, 2, 0, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

def entry6 : Sparse.Entry 4 := ⟨scheme6, [], addr6⟩

theorem ok6 :
    LocalDoubleCut.Contraction.test grid4.rotate 1 frames6 entry6
      (pool.extend plan 6) guard 6 = true := by kernel_check_true

theorem resolved6 : Star.Resolved 4 1 (pool.extend plan 6) guard 6 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames6 entry6 (pool.extend plan 6) guard 6 ok6

def frames5 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 6, 7], ![[0, 1], [1], [0], [0, 1], [], [0], [1], [2], [0, 1, 2], [1, 2], [0, 2], [0, 1, 2], [2], [0, 2], [1, 2]], ⟨![9, 8, 0, 9, 2, 5, 0, 0, 1, 8, 1, 9, 0, 1, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![5, 6, 7], ![[0, 1], [1], [0], [0, 1], [], [0], [1], [2], [0, 1, 2], [1, 2], [0, 2], [0, 1, 2], [2], [0, 2], [1, 2]], ⟨![12, 8, 5, 12, 2, 0, 0, 0, 4, 8, 4, 12, 0, 4, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

def entry5 : Sparse.Entry 4 := ⟨scheme5, [], addr5⟩

end Levine.ChartWalshPrice.SignedPivot4_1
