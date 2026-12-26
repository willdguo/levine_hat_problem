import Levine.ChartWalshData.SignedPivot4_1Parts.Part058

namespace Levine.ChartWalshPrice.SignedPivot4_1

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open LocalDoubleCut.Polar.Batch

theorem ok55 :
    LocalDoubleCut.Five.test grid4.rotate 1 five55 entry55 (pool.extend plan 55) guard 55 = true :=
  by kernel_check_true

theorem resolved55 : Star.Resolved 4 1 (pool.extend plan 55) guard 55 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five55
    entry55 (pool.extend plan 55) guard 55 ok55

def five54 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 1, 0, 2, 4, 8, 0, 8, 0, 0, 0, 0, 0, 0], ![false, true, true, true, true, false, false, true, true, false, false, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], [(7, 4), (4, 4), (2, 4), (8, 4)]⟩

def entry54 : Sparse.Entry 12 := ⟨scheme54, [8, 4], addr54⟩

theorem ok54 :
    LocalDoubleCut.Five.test grid4.rotate 1 five54 entry54 (pool.extend plan 54) guard 54 = true :=
  by kernel_check_true

theorem resolved54 : Star.Resolved 4 1 (pool.extend plan 54) guard 54 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five54
    entry54 (pool.extend plan 54) guard 54 ok54

def five53 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 1, 0, 2, 4, 8, 0, 8, 0, 0, 0, 0, 0, 0], ![false, true, true, false, false, true, true, false, false, true, true, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], [(10, 4), (5, 4), (2, 4), (8, 3)]⟩

def entry53 : Sparse.Entry 12 := ⟨scheme53, [0, 3], addr53⟩

theorem ok53 :
    LocalDoubleCut.Five.test grid4.rotate 1 five53 entry53 (pool.extend plan 53) guard 53 = true :=
  by kernel_check_true

theorem resolved53 : Star.Resolved 4 1 (pool.extend plan 53) guard 53 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five53
    entry53 (pool.extend plan 53) guard 53 ok53

def five52 : LocalDoubleCut.Five.Table 12 := ⟨4, ![0, 0, 1, 0, 2, 4, 8, 0, 8, 0, 0, 0, 0, 0, 0], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], [(12, 4), (5, 4), (4, 4), (8, 3)]⟩

def entry52 : Sparse.Entry 12 := ⟨scheme52, [2, 9, 7], addr52⟩

theorem ok52 :
    LocalDoubleCut.Five.test grid4.rotate 1 five52 entry52 (pool.extend plan 52) guard 52 = true :=
  by kernel_check_true

theorem resolved52 : Star.Resolved 4 1 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five52
    entry52 (pool.extend plan 52) guard 52 ok52

def five51 : LocalDoubleCut.Five.Table 12 := ⟨8, ![0, 0, 1, 0, 2, 4, 8, 0, 8, 0, 0, 0, 0, 0, 0], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]], [(12, 4), (8, 4), (4, 1), (2, 0), (5, 2), (6, 3)]⟩

def entry51 : Sparse.Entry 12 := ⟨scheme51, [20, 8, 2, 3, 4, 9], addr51⟩

theorem ok51 :
    LocalDoubleCut.Five.test grid4.rotate 1 five51 entry51 (pool.extend plan 51) guard 51 = true :=
  by kernel_check_true

theorem resolved51 : Star.Resolved 4 1 (pool.extend plan 51) guard 51 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five51
    entry51 (pool.extend plan 51) guard 51 ok51

def frames50 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 7], ![[], [0], [0], [0, 1], [0, 1], [1], [1], [1], [1], [0, 1], [0, 1], [0], [0], [], []], ⟨![0, 1, 0, 1, 3, 4, 8, 0, 8, 1, 1, 1, 1, 0, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 7], ![[], [0, 1], [0, 1], [0], [0], [1], [1], [1], [1], [0], [0], [0, 1], [0, 1], [], []], ⟨![0, 2, 3, 2, 0, 4, 8, 0, 8, 2, 2, 2, 2, 0, 0], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![5, 10], ![[], [0, 1], [0, 1], [1], [1], [0], [0], [0], [0], [1], [1], [0, 1], [0, 1], [], []], ⟨![0, 4, 5, 0, 2, 0, 12, 4, 12, 0, 0, 4, 4, 0, 0], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

def entry50 : Sparse.Entry 8 := ⟨scheme50, [10], addr50⟩

end Levine.ChartWalshPrice.SignedPivot4_1
