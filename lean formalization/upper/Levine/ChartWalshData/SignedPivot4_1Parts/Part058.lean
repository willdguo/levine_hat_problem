import Levine.ChartWalshData.SignedPivot4_1Parts.Part057

namespace Levine.ChartWalshPrice.SignedPivot4_1

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open LocalDoubleCut.Polar.Batch

theorem ok60 :
    LocalDoubleCut.Five.test grid4.rotate 1 five60 entry60 (pool.extend plan 60) guard 60 = true :=
  by kernel_check_true

theorem resolved60 : Star.Resolved 4 1 (pool.extend plan 60) guard 60 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five60
    entry60 (pool.extend plan 60) guard 60 ok60

def five59 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 2, 4, 8, 0, 8, 0, 0, 0, 0, 0, 0], ![true, true, false, true, false, false, true, true, false, false, true, false, true, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(12, 4), (8, 3), (4, 1), (2, 0), (5, 2)]⟩

def entry59 : Sparse.Entry 12 := ⟨scheme59, [14, 4, 3, 21, 2, 8, 9, 23], addr59⟩

theorem ok59 :
    LocalDoubleCut.Five.test grid4.rotate 1 five59 entry59 (pool.extend plan 59) guard 59 = true :=
  by kernel_check_true

theorem resolved59 : Star.Resolved 4 1 (pool.extend plan 59) guard 59 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five59
    entry59 (pool.extend plan 59) guard 59 ok59

def five58 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 2, 4, 8, 0, 8, 0, 0, 0, 0, 0, 0], ![true, true, false, true, false, false, true, false, true, true, false, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(8, 4), (12, 3), (10, 3), (7, 3), (14, 4), (11, 4), (5, 1), (10, 0), (5, 2)]⟩

def entry58 : Sparse.Entry 12 := ⟨scheme58, [0, 8, 5, 4, 14, 20, 1, 21], addr58⟩

theorem ok58 :
    LocalDoubleCut.Five.test grid4.rotate 1 five58 entry58 (pool.extend plan 58) guard 58 = true :=
  by kernel_check_true

theorem resolved58 : Star.Resolved 4 1 (pool.extend plan 58) guard 58 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five58
    entry58 (pool.extend plan 58) guard 58 ok58

def five57 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 2, 4, 8, 0, 8, 0, 0, 0, 0, 0, 0], ![true, true, false, false, true, true, false, true, false, false, true, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(10, 4), (5, 4), (4, 4), (8, 3)]⟩

def entry57 : Sparse.Entry 12 := ⟨scheme57, [5], addr57⟩

theorem ok57 :
    LocalDoubleCut.Five.test grid4.rotate 1 five57 entry57 (pool.extend plan 57) guard 57 = true :=
  by kernel_check_true

theorem resolved57 : Star.Resolved 4 1 (pool.extend plan 57) guard 57 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five57
    entry57 (pool.extend plan 57) guard 57 ok57

def five56 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 2, 4, 8, 0, 8, 0, 0, 0, 0, 0, 0], ![true, false, true, true, false, true, false, true, false, true, false, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(12, 4), (5, 4), (2, 4), (8, 3)]⟩

def entry56 : Sparse.Entry 12 := ⟨scheme56, [0, 3], addr56⟩

theorem ok56 :
    LocalDoubleCut.Five.test grid4.rotate 1 five56 entry56 (pool.extend plan 56) guard 56 = true :=
  by kernel_check_true

theorem resolved56 : Star.Resolved 4 1 (pool.extend plan 56) guard 56 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five56
    entry56 (pool.extend plan 56) guard 56 ok56

def five55 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 2, 4, 8, 0, 8, 0, 0, 0, 0, 0, 0], ![true, false, true, false, true, false, true, false, true, false, true, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(12, 4), (4, 4), (5, 2)]⟩

def entry55 : Sparse.Entry 12 := ⟨scheme55, [4, 8], addr55⟩

end Levine.ChartWalshPrice.SignedPivot4_1
