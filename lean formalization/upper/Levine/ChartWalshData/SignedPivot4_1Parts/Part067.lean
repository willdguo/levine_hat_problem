import Levine.ChartWalshData.SignedPivot4_1Parts.Part066

namespace Levine.ChartWalshPrice.SignedPivot4_1

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open LocalDoubleCut.Polar.Batch

theorem ok15 :
    LocalDoubleCut.Contraction.test grid4.rotate 1 frames15 entry15
      (pool.extend plan 15) guard 15 = true := by kernel_check_true

theorem resolved15 : Star.Resolved 4 1 (pool.extend plan 15) guard 15 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames15 entry15 (pool.extend plan 15) guard 15 ok15

def frames14 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [0, 1], [2], [0, 2], [1], [1, 2], [0], [], [0, 1, 2]], ⟨![11, 10, 0, 9, 0, 7, 0, 3, 0, 9, 2, 10, 1, 0, 11], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![5, 6, 10], ![[0, 1], [1, 2], [0, 2], [0, 1, 2], [2], [0], [1], [0], [1], [0, 1, 2], [2], [1, 2], [0, 2], [], [0, 1]], ⟨![12, 8, 5, 12, 2, 0, 0, 4, 0, 12, 0, 8, 4, 0, 12], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

def entry14 : Sparse.Entry 4 := ⟨scheme14, [25], addr14⟩

theorem ok14 :
    LocalDoubleCut.Contraction.test grid4.rotate 1 frames14 entry14
      (pool.extend plan 14) guard 14 = true := by kernel_check_true

theorem resolved14 : Star.Resolved 4 1 (pool.extend plan 14) guard 14 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames14 entry14 (pool.extend plan 14) guard 14 ok14

def frames13 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [1], [0, 2], [2], [0, 1], [0, 1, 2], [], [0], [1, 2]], ⟨![11, 10, 0, 9, 0, 7, 0, 2, 1, 8, 3, 11, 0, 1, 10], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![5, 6, 7], ![[0, 1], [1, 2], [0, 2], [0, 1, 2], [2], [0], [1], [2], [0, 1, 2], [1], [0], [0, 1], [], [0, 2], [1, 2]], ⟨![12, 8, 5, 12, 2, 0, 0, 0, 4, 8, 4, 12, 0, 4, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

def entry13 : Sparse.Entry 4 := ⟨scheme13, [], addr13⟩

theorem ok13 :
    LocalDoubleCut.Contraction.test grid4.rotate 1 frames13 entry13
      (pool.extend plan 13) guard 13 = true := by kernel_check_true

theorem resolved13 : Star.Resolved 4 1 (pool.extend plan 13) guard 13 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames13 entry13 (pool.extend plan 13) guard 13 ok13

def frames12 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [0, 2], [1], [0, 1], [2], [], [0, 1, 2], [1, 2], [0]], ⟨![11, 10, 0, 9, 0, 7, 0, 9, 10, 3, 8, 0, 11, 10, 1], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 5, 7], ![[0, 2], [1, 2], [0, 1], [2], [0], [1], [0, 1, 2], [2], [0], [1], [0, 1, 2], [], [0, 2], [1, 2], [0, 1]], ⟨![2, 4, 7, 0, 0, 0, 14, 0, 10, 4, 6, 0, 2, 4, 6], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry12 : Sparse.Entry 4 := ⟨scheme12, [25], addr12⟩

theorem ok12 :
    LocalDoubleCut.Contraction.test grid4.rotate 1 frames12 entry12
      (pool.extend plan 12) guard 12 = true := by kernel_check_true

theorem resolved12 : Star.Resolved 4 1 (pool.extend plan 12) guard 12 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames12 entry12 (pool.extend plan 12) guard 12 ok12

def frames11 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [0], [1, 2], [0, 1, 2], [], [2], [0, 1], [1], [0, 2]], ⟨![11, 10, 0, 9, 0, 7, 0, 1, 2, 11, 0, 8, 3, 2, 9], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![5, 6, 7], ![[0, 1], [0, 1, 2], [2], [1, 2], [0, 2], [0], [1], [2], [0, 1, 2], [0, 1], [], [1], [0], [0, 2], [1, 2]], ⟨![12, 12, 1, 8, 6, 0, 0, 0, 4, 12, 0, 8, 4, 4, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

def entry11 : Sparse.Entry 4 := ⟨scheme11, [], addr11⟩

theorem ok11 :
    LocalDoubleCut.Contraction.test grid4.rotate 1 frames11 entry11
      (pool.extend plan 11) guard 11 = true := by kernel_check_true

theorem resolved11 : Star.Resolved 4 1 (pool.extend plan 11) guard 11 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames11 entry11 (pool.extend plan 11) guard 11 ok11

def frames10 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [1, 2], [0], [], [0, 1, 2], [0, 1], [2], [0, 2], [1]], ⟨![11, 10, 0, 9, 0, 7, 0, 10, 9, 0, 11, 3, 8, 9, 2], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 5, 7], ![[0, 2], [2], [0], [1, 2], [0, 1], [1], [0, 1, 2], [2], [0], [], [0, 2], [1], [0, 1, 2], [1, 2], [0, 1]], ⟨![1, 0, 0, 4, 7, 0, 13, 0, 9, 0, 1, 4, 5, 4, 5], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

def entry10 : Sparse.Entry 4 := ⟨scheme10, [23], addr10⟩

end Levine.ChartWalshPrice.SignedPivot4_1
