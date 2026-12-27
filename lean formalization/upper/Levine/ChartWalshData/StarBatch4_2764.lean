import Levine.MiddleRankIndex
import Levine.LocalDoubleFrameSearch
import Levine.ChartWalshStarTail
import Levine.LocalDoubleFive
import Levine.ChartWalshStarPacked
import Levine.ChartWalshSymmetry
import Levine.LocalDoubleStackedSearch
import Levine.ChartWalshImageCases
import Levine.PolarBatchData
import Levine.PolarSectionColumns
import Levine.ChartWalshTickets
import Levine.ChartWalshRotation
import Levine.ChartWalshIntervals
import Levine.Quotient.Archive.Dims4

namespace Levine.ChartWalshPrice.SignedPivot4_2764

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨48, [
  ⟨0x1000100010001000000000000000000010001000100010000, 0x200000001c000000180000001400000018000000140000001800000014000000180000001400000018000000140000001800000014000000100000001c0000001c00000020000000180000001400000018000000140000001c000000100000001400000018000000180000001400000018000000140000001400000018000000200000001c000000180000001400000014000000180000001c000000100000001800000014000000180000001400000014000000180000001400000018000000200000001c000000140000001800000018000000140000001c0000001000000018000000140000001400000018000000180000001400000014000000180000001c0000001c000000240000001c000000200000002000000020000000180000001c0000001c000000240000001c000000200000002000000008000000180000001c0000001c0000002000000020000000240000001c00000020000000180000001c0000001c0000002000000020000000240000001c00000008000000180000002000000018000000200000002000000020000000200000002000000018000000200000001800000020000000200000002000000020000000080000001800000018000000180000001c0000001c0000001c0000001c000000200000001000000018000000180000001c0000001c0000001c0000001c0000001000000010000000200000001c00000018000000140000001800000014000000100000001c00000018000000140000001800000014000000180000001400000018000000140000001c000000200000001800000014000000180000001400000014000000180000001400000018000000180000001400000018000000140000001c00000010000000200000001c0000001800000014000000140000001800000014000000180000001800000014000000180000001400000014000000180000001c00000010000000200000001c0000001400000018000000180000001400000014000000180000001800000014000000140000001800000018000000140000001c000000100000001c0000001c000000240000001c000000200000002000000018000000200000001c0000001c000000240000001c000000200000002000000018000000080000001c0000001c0000002000000020000000240000001c00000018000000200000001c0000001c0000002000000020000000240000001c00000018000000080000002000000018000000200000002000000020000000200000001800000020000000200000001800000020000000200000002000000020000000180000000800000020000000200000002400000024000000240000002400000020000000200000002000000020000000240000002400000024000000240000002000000000⟩]⟩

private def pool : Star.Pool := ⟨[
  ⟨0, ⟨⟨0, 4, ![2, 0, 2, 1, 2, 1, 2, 1, 0, 1, 0, 1, 1, 1, 1]⟩, ⟨80, 0x1000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010200000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000000fd⟩⟩⟩]⟩

private theorem valid : fastValid 4 2764 plan = true := by kernel_check_true
private theorem star_ok : pool.fast 4 2764 = true := by kernel_check_true

namespace Representatives

private def guard (_ _ : ℕ) := false

private theorem guard_ok : Pivot.Spaces.Safe 4 2764 guard := by
  intro n i j _ _ _ _ a m _ h
  contradiction

end Representatives

open GraphCutSpan.Fixed

private def symmetries : List (Symmetry.Action 4) := [
  ]

private theorem verified : symmetries.all (Symmetry.Action.valid 2764) = true :=
  by kernel_check_true

private def guard := Symmetry.guard symmetries Representatives.guard

private theorem guard_ok : Pivot.Spaces.Safe 4 2764 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

private def scheme1 : Scheme 4 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr1 : ℕ → ℕ := fun _ => 0

private def scheme2 : Scheme 4 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr2 : ℕ → ℕ := fun _ => 0

private def scheme6 : Scheme 4 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr6 : ℕ → ℕ := fun _ => 0

private def scheme8 : Scheme 4 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr8 : ℕ → ℕ := fun _ => 0

private def scheme9 : Scheme 4 := ⟨[9], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr9 : ℕ → ℕ := fun _ => 0

private def scheme16 : Scheme 8 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr16 : ℕ → ℕ := fun _ => 0

private def scheme18 : Scheme 8 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr18 : ℕ → ℕ := fun _ => 0

private def scheme19 : Scheme 8 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr19 : ℕ → ℕ := fun _ => 0

private def scheme23 : Scheme 8 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr23 : ℕ → ℕ := fun _ => 0

private def scheme24 : Scheme 8 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr24 : ℕ → ℕ := fun _ => 0

private def scheme27 : Scheme 8 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr27 : ℕ → ℕ := fun _ => 0

private def scheme31 : Scheme 8 := ⟨[6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr31 : ℕ → ℕ := fun _ => 0

private def scheme36 : Scheme 8 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr36 : ℕ → ℕ := fun _ => 0

private def scheme51 : Scheme 12 := ⟨[1, 2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr51 : ℕ → ℕ := fun _ => 0

private def scheme52 : Scheme 12 := ⟨[1, 2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr52 : ℕ → ℕ := fun _ => 0

private def scheme54 : Scheme 12 := ⟨[1, 6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr54 : ℕ → ℕ := fun _ => 0

private def scheme55 : Scheme 12 := ⟨[2, 4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr55 : ℕ → ℕ := fun _ => 0

private def scheme62 : Scheme 12 := ⟨[2, 4, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr62 : ℕ → ℕ := fun _ => 0

private def five62 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 7, 0, 1, 4, 2, 0, 8, 4, 8, 4, 8, 0, 8], ![true, false, true, false, true, false, true, true, false, true, false, true, false, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], []⟩
private def entry62 : Sparse.Entry 12 := ⟨scheme62, [0], addr62⟩
private def five55 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 7, 0, 1, 4, 2, 0, 8, 4, 8, 4, 8, 0, 8], ![true, false, true, false, true, false, true, false, true, false, true, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], []⟩
private def entry55 : Sparse.Entry 12 := ⟨scheme55, [0], addr55⟩
private def five54 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 7, 0, 1, 4, 2, 0, 8, 4, 8, 4, 8, 0, 8], ![false, true, true, true, true, false, false, true, true, false, false, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], []⟩
private def entry54 : Sparse.Entry 12 := ⟨scheme54, [0], addr54⟩
private def five52 : LocalDoubleCut.Five.Table 12 := ⟨4, ![0, 0, 7, 0, 1, 4, 2, 0, 8, 4, 8, 4, 8, 0, 8], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], []⟩
private def entry52 : Sparse.Entry 12 := ⟨scheme52, [0], addr52⟩
private def five51 : LocalDoubleCut.Five.Table 12 := ⟨8, ![0, 0, 7, 0, 1, 4, 2, 0, 8, 4, 8, 4, 8, 0, 8], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]], []⟩
private def entry51 : Sparse.Entry 12 := ⟨scheme51, [0], addr51⟩
private def frames36 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![7, 9], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [0], [0, 1], [1], [], [1], [], [0], [0, 1]], ⟨![4, 4, 7, 4, 1, 4, 6, 0, 12, 0, 8, 0, 8, 0, 12], ![⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry36 : Sparse.Entry 8 := ⟨scheme36, [0], addr36⟩

private def frames31 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 2], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [0, 1], [1], [], [0], [], [0], [0, 1], [1]], ⟨![0, 7, 0, 7, 6, 4, 2, 7, 15, 4, 8, 4, 8, 7, 15], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [0, 1], [1], [], [0], [], [0], [0, 1], [1]], ⟨![0, 1, 6, 1, 0, 4, 2, 1, 9, 4, 8, 4, 8, 1, 9], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry31 : Sparse.Entry 8 := ⟨scheme31, [0], addr31⟩

private def frames27 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![5, 7], ![[1], [], [1], [0], [0, 1], [0], [0, 1], [1], [], [1], [], [0, 1], [0], [0, 1], [0]], ⟨![0, 0, 7, 4, 5, 0, 6, 0, 8, 4, 8, 0, 12, 4, 12], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry27 : Sparse.Entry 8 := ⟨scheme27, [0], addr27⟩

private def frames24 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![5, 8], ![[1], [], [1], [0], [0, 1], [0], [0, 1], [], [1], [], [1], [0], [0, 1], [0], [0, 1]], ⟨![8, 0, 15, 4, 13, 0, 14, 0, 0, 4, 0, 0, 4, 4, 4], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩]⟩⟩]

private def entry24 : Sparse.Entry 8 := ⟨scheme24, [0], addr24⟩

private def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![5, 9], ![[], [1], [1], [0, 1], [0, 1], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0], [0]], ⟨![0, 4, 3, 0, 1, 0, 6, 0, 8, 0, 12, 4, 8, 4, 12], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry23 : Sparse.Entry 8 := ⟨scheme23, [0], addr23⟩

private def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![7, 9], ![[0, 1], [0, 1], [], [0, 1], [], [], [0, 1], [0], [1], [1], [0], [1], [0], [0], [1]], ⟨![4, 4, 7, 4, 1, 4, 6, 0, 12, 0, 8, 0, 8, 0, 12], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry19 : Sparse.Entry 8 := ⟨scheme19, [0], addr19⟩

private def frames18 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![0, 0, 7, 0, 1, 4, 2, 0, 8, 4, 8, 4, 8, 0, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 9], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![0, 0, 7, 0, 1, 4, 2, 4, 12, 0, 12, 0, 12, 4, 12], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry18 : Sparse.Entry 8 := ⟨scheme18, [0], addr18⟩

private def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![5, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 7, 4, 5, 0, 6, 0, 8, 4, 8, 0, 12, 4, 12], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry16 : Sparse.Entry 8 := ⟨scheme16, [0], addr16⟩

private def frames9 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 4], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [0], [], [1], [0, 1], [2], [0, 2], [0, 1, 2], [1, 2]], ⟨![0, 7, 0, 1, 0, 2, 4, 0, 8, 3, 15, 5, 9, 6, 14], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry9 : Sparse.Entry 4 := ⟨scheme9, [], addr9⟩

private def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 4], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [], [0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2]], ⟨![0, 7, 0, 1, 0, 2, 4, 0, 8, 3, 15, 5, 9, 6, 14], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry8 : Sparse.Entry 4 := ⟨scheme8, [], addr8⟩

private def frames6 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 7], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [2], [0, 2], [0, 1, 2], [1, 2], [0, 1, 2], [1, 2], [2], [0, 2]], ⟨![0, 7, 0, 7, 6, 4, 2, 0, 8, 3, 15, 3, 15, 0, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 2, 8], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [0, 2], [2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2], [0, 2], [2]], ⟨![0, 7, 0, 7, 6, 4, 2, 8, 0, 11, 7, 11, 7, 8, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry6 : Sparse.Entry 4 := ⟨scheme6, [0], addr6⟩

private def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 4, 7], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [2], [0, 2], [2], [0, 2], [0, 1, 2], [1, 2], [0, 1, 2], [1, 2]], ⟨![0, 0, 7, 1, 0, 5, 3, 0, 8, 4, 8, 5, 9, 1, 9], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 6, 8], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [0, 2], [2], [0, 2], [2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 7, 2, 3, 6, 0, 8, 0, 12, 0, 14, 2, 10, 2], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

private def entry2 : Sparse.Entry 4 := ⟨scheme2, [], addr2⟩

private def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 7], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 7, 0, 1, 0, 2, 4, 0, 8, 3, 15, 5, 9, 6, 14], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4, 8], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 7, 0, 1, 0, 2, 4, 8, 0, 11, 7, 13, 1, 14, 6], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry1 : Sparse.Entry 4 := ⟨scheme1, [], addr1⟩

private theorem ok62 :
    LocalDoubleCut.Five.test grid4.rotate 2764 five62 entry62 (pool.extend plan 62) guard 62 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    kernel_check_true

private theorem resolved62 : Star.Resolved 4 2764 (pool.extend plan 62) guard 62 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five62
    entry62 (pool.extend plan 62) guard 62 ok62

private theorem ok55 :
    LocalDoubleCut.Five.test grid4.rotate 2764 five55 entry55 (pool.extend plan 55) guard 55 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    kernel_check_true

private theorem resolved55 : Star.Resolved 4 2764 (pool.extend plan 55) guard 55 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five55
    entry55 (pool.extend plan 55) guard 55 ok55

private theorem shared54 :
    (LocalDoubleCut.Five.sparseTest grid4.rotate 2764 five54 entry54 (pool.extend plan 54) guard 54 &&
    (LocalDoubleCut.Five.sparseTest grid4.rotate 2764 five52 entry52 (pool.extend plan 52) guard 52 &&
    LocalDoubleCut.Five.sparseTest grid4.rotate 2764 five51 entry51 (pool.extend plan 51) guard 51)) = true := by kernel_check_true

private theorem ok54 :
    LocalDoubleCut.Five.test grid4.rotate 2764 five54 entry54 (pool.extend plan 54) guard 54 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp shared54).1

private theorem resolved54 : Star.Resolved 4 2764 (pool.extend plan 54) guard 54 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five54
    entry54 (pool.extend plan 54) guard 54 ok54

private theorem ok52 :
    LocalDoubleCut.Five.test grid4.rotate 2764 five52 entry52 (pool.extend plan 52) guard 52 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).1

private theorem resolved52 : Star.Resolved 4 2764 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five52
    entry52 (pool.extend plan 52) guard 52 ok52

private theorem ok51 :
    LocalDoubleCut.Five.test grid4.rotate 2764 five51 entry51 (pool.extend plan 51) guard 51 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).2

private theorem resolved51 : Star.Resolved 4 2764 (pool.extend plan 51) guard 51 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five51
    entry51 (pool.extend plan 51) guard 51 ok51

private theorem shared36 :
    (LocalDoubleCut.Contraction.sparseTest grid4.rotate 2764 frames36 entry36
      (pool.extend plan 36) guard 36 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 2764 frames31 entry31
      (pool.extend plan 31) guard 31) = true := by kernel_check_true

private theorem ok36 :
    LocalDoubleCut.Contraction.test grid4.rotate 2764 frames36 entry36
      (pool.extend plan 36) guard 36 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp shared36).1

private theorem resolved36 : Star.Resolved 4 2764 (pool.extend plan 36) guard 36 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames36 entry36 (pool.extend plan 36) guard 36 ok36

private theorem ok31 :
    LocalDoubleCut.Contraction.test grid4.rotate 2764 frames31 entry31
      (pool.extend plan 31) guard 31 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared36).2

private theorem resolved31 : Star.Resolved 4 2764 (pool.extend plan 31) guard 31 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames31 entry31 (pool.extend plan 31) guard 31 ok31

private theorem shared27 :
    ((LocalDoubleCut.Contraction.sparseTest grid4.rotate 2764 frames27 entry27
      (pool.extend plan 27) guard 27 &&
    (LocalDoubleCut.Contraction.sparseTest grid4.rotate 2764 frames24 entry24
      (pool.extend plan 24) guard 24 &&
    LocalDoubleCut.Contraction.sparseTest grid4.rotate 2764 frames23 entry23
      (pool.extend plan 23) guard 23)) &&
    (LocalDoubleCut.Contraction.sparseTest grid4.rotate 2764 frames19 entry19
      (pool.extend plan 19) guard 19 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 2764 frames18 entry18
      (pool.extend plan 18) guard 18 &&
    LocalDoubleCut.Contraction.sparseTest grid4.rotate 2764 frames16 entry16
      (pool.extend plan 16) guard 16))) = true := by kernel_check_true

private theorem ok27 :
    LocalDoubleCut.Contraction.test grid4.rotate 2764 frames27 entry27
      (pool.extend plan 27) guard 27 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).1

private theorem resolved27 : Star.Resolved 4 2764 (pool.extend plan 27) guard 27 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames27 entry27 (pool.extend plan 27) guard 27 ok27

private theorem ok24 :
    LocalDoubleCut.Contraction.test grid4.rotate 2764 frames24 entry24
      (pool.extend plan 24) guard 24 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).2).1

private theorem resolved24 : Star.Resolved 4 2764 (pool.extend plan 24) guard 24 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames24 entry24 (pool.extend plan 24) guard 24 ok24

private theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 2764 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).2).2

private theorem resolved23 : Star.Resolved 4 2764 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

private theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 2764 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).1

private theorem resolved19 : Star.Resolved 4 2764 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

private theorem ok18 :
    LocalDoubleCut.Contraction.test grid4.rotate 2764 frames18 entry18
      (pool.extend plan 18) guard 18 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).2).1

private theorem resolved18 : Star.Resolved 4 2764 (pool.extend plan 18) guard 18 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames18 entry18 (pool.extend plan 18) guard 18 ok18

private theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 2764 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).2).2

private theorem resolved16 : Star.Resolved 4 2764 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

private theorem shared9 :
    ((LocalDoubleCut.Contraction.sparseTest grid4.rotate 2764 frames9 entry9
      (pool.extend plan 9) guard 9 &&
    LocalDoubleCut.Contraction.sparseTest grid4.rotate 2764 frames8 entry8
      (pool.extend plan 8) guard 8) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 2764 frames6 entry6
      (pool.extend plan 6) guard 6 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 2764 frames2 entry2
      (pool.extend plan 2) guard 2 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 2764 frames1 entry1
      (pool.extend plan 1) guard 1))) = true := by kernel_check_true

private theorem ok9 :
    LocalDoubleCut.Contraction.test grid4.rotate 2764 frames9 entry9
      (pool.extend plan 9) guard 9 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared9).1).1

private theorem resolved9 : Star.Resolved 4 2764 (pool.extend plan 9) guard 9 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames9 entry9 (pool.extend plan 9) guard 9 ok9

private theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 2764 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared9).1).2

private theorem resolved8 : Star.Resolved 4 2764 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

private theorem ok6 :
    LocalDoubleCut.Contraction.test grid4.rotate 2764 frames6 entry6
      (pool.extend plan 6) guard 6 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared9).2).1

private theorem resolved6 : Star.Resolved 4 2764 (pool.extend plan 6) guard 6 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames6 entry6 (pool.extend plan 6) guard 6 ok6

private theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 2764 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared9).2).2).1

private theorem resolved2 : Star.Resolved 4 2764 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2

private theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 2764 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared9).2).2).2

private theorem resolved1 : Star.Resolved 4 2764 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

private def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [], addr2⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [0], addr6⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [], addr9⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0], addr19⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0], addr24⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0], addr27⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0], addr31⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0], addr36⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0], addr55⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0], addr62⟩⟩
  | _ => ⟨0, none⟩

private def hints : Guide := #[0x1]

private def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 0, 3, 0], [(6, 7), (6, 5), (6, 4), (6, 0), (5, 7), (5, 4), (5, 0), (4, 7), (4, 0), (2, 1), (2, 0), (1, 2), (2, 1)]⟩
private theorem descent0_ok : descent0.valid 2764 = true := by kernel_check_true

private def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 1, 3, 1, 0, 2], [(6, 7), (6, 3), (1, 3)]⟩
private theorem descent1_ok : descent1.valid 2764 = true := by kernel_check_true

private def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 1, 3, 1, 2, 3, 0], [(6, 5), (6, 4), (6, 3), (6, 0), (5, 7), (5, 0), (4, 7), (4, 0), (1, 3), (1, 0)]⟩
private theorem descent2_ok : descent2.valid 2764 = true := by kernel_check_true

private def descent3 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 0, 2, 1, 3, 1, 2, 3, 0, 1], [(6, 7), (6, 5), (6, 3), (4, 7), (4, 0), (2, 3), (2, 0)]⟩
private theorem descent3_ok : descent3.valid 2764 = true := by kernel_check_true

private theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 2764 (pool.extend plan p) guard p) ∨ Star.Redirect 4 2764 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inr resolved1))
      (Star.Tail.step (a:=2) (by decide) (Or.inl (Or.inr resolved2))
      (Star.Tail.step (a:=3) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=4) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=5) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=6) (by decide) (Or.inl (Or.inr resolved6))
      (Star.Tail.step (a:=7) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=8) (by decide) (Or.inl (Or.inr resolved8))
      (Star.Tail.step (a:=9) (by decide) (Or.inl (Or.inr resolved9))
      (Star.Tail.step (a:=10) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=11) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=12) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=14) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=15) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inr resolved16))
      (Star.Tail.step (a:=17) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=18) (by decide) (Or.inl (Or.inr resolved18))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inr resolved19))
      (Star.Tail.step (a:=20) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=21) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=22) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=23) (by decide) (Or.inl (Or.inr resolved23))
      (Star.Tail.step (a:=24) (by decide) (Or.inl (Or.inr resolved24))
      (Star.Tail.step (a:=25) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=26) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=27) (by decide) (Or.inl (Or.inr resolved27))
      (Star.Tail.step (a:=28) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=29) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=30) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=31) (by decide) (Or.inl (Or.inr resolved31))
      (Star.Tail.step (a:=32) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=33) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=34) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=35) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=36) (by decide) (Or.inl (Or.inr resolved36))
      (Star.Tail.step (a:=37) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=38) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=39) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=40) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=41) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=42) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=43) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=44) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=45) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=46) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=47) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=48) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=49) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=50) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=51) (by decide) (Or.inl (Or.inr resolved51))
      (Star.Tail.step (a:=52) (by decide) (Or.inl (Or.inr resolved52))
      (Star.Tail.step (a:=53) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=54) (by decide) (Or.inl (Or.inr resolved54))
      (Star.Tail.step (a:=55) (by decide) (Or.inl (Or.inr resolved55))
      (Star.Tail.step (a:=56) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=57) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=58) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=59) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=60) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=61) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=62) (by decide) (Or.inl (Or.inr resolved62))
      (Star.Tail.step (a:=63) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=64) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=65) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=66) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 2764) :=
  Star.checked_of_descent (Archive.dims4 2764 (by decide) (by decide))
    patterns4 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid4.rotate) layout4.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot4_2764

namespace Levine.ChartWalshPrice.SignedPivot4_2059

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨48, [
  ⟨0x10001000000000001000100000000000100010000000000010001, 0x2000000018000000180000001800000020000000180000001800000018000000200000001800000018000000180000000c0000001800000018000000180000001c000000200000001c00000018000000200000001c00000020000000140000001c000000200000001c000000180000000c0000001c00000020000000140000001c0000001c000000200000001800000020000000200000001c000000140000001c0000001c00000020000000180000000c000000200000001c00000014000000180000001400000014000000180000002000000014000000140000001000000018000000140000001400000018000000100000001400000014000000100000001800000014000000140000001800000018000000140000001400000018000000200000001400000014000000100000001000000014000000140000001000000018000000200000001c0000001c0000001c0000001c000000200000001800000020000000200000001c00000014000000140000001c000000200000000c000000180000001c000000200000001c0000001c000000200000001c00000018000000200000001c000000200000001400000014000000200000001c0000000c0000001800000018000000180000002000000020000000180000001800000018000000200000001800000018000000180000001800000018000000180000000c000000200000001c0000001c00000010000000180000001c0000001c00000018000000180000001c0000001c00000018000000100000001c0000001c00000010000000200000001800000014000000140000001c0000001400000018000000180000001800000018000000140000001c00000014000000140000001800000010000000200000001400000018000000140000001c0000001800000014000000180000001800000014000000180000001c000000140000001800000014000000100000002000000020000000200000001800000020000000200000002000000018000000180000002000000020000000200000001800000020000000200000000800000020000000200000002000000018000000180000002000000020000000200000002000000020000000200000001800000018000000200000002000000008000000200000001c000000180000001c0000001c000000180000001c00000020000000200000001c000000180000001c0000001c000000180000001c0000000c00000020000000180000001c0000001c0000001c0000001c000000180000002000000020000000180000001c0000001c0000001c0000001c000000180000000c00000020000000240000002400000020000000200000002400000024000000200000002000000024000000240000002000000020000000240000002400000000⟩]⟩

private def pool : Star.Pool := ⟨[
  ⟨0, ⟨⟨0, 4, ![1, 1, 2, 1, 2, 2, 1, 1, 0, 0, 1, 0, 1, 1, 0]⟩, ⟨80, 0x1000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000104000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000000f9⟩⟩⟩]⟩

private theorem valid : fastValid 4 2059 plan = true := by kernel_check_true
private theorem star_ok : pool.fast 4 2059 = true := by kernel_check_true

namespace Representatives

private def guard (_ _ : ℕ) := false

private theorem guard_ok : Pivot.Spaces.Safe 4 2059 guard := by
  intro n i j _ _ _ _ a m _ h
  contradiction

end Representatives

open GraphCutSpan.Fixed

private def symmetries : List (Symmetry.Action 4) := [
  ]

private theorem verified : symmetries.all (Symmetry.Action.valid 2059) = true :=
  by kernel_check_true

private def guard := Symmetry.guard symmetries Representatives.guard

private theorem guard_ok : Pivot.Spaces.Safe 4 2059 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

private def scheme1 : Scheme 4 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr1 : ℕ → ℕ := fun _ => 0

private def scheme3 : Scheme 4 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr3 : ℕ → ℕ := fun _ => 0

private def scheme4 : Scheme 4 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr4 : ℕ → ℕ := fun _ => 0

private def scheme5 : Scheme 4 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr5 : ℕ → ℕ := fun _ => 0

private def scheme9 : Scheme 4 := ⟨[9], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr9 : ℕ → ℕ := fun _ => 0

private def scheme12 : Scheme 4 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr12 : ℕ → ℕ := fun _ => 0

private def scheme16 : Scheme 8 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr16 : ℕ → ℕ := fun _ => 0

private def scheme17 : Scheme 8 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr17 : ℕ → ℕ := fun _ => 0

private def scheme19 : Scheme 8 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr19 : ℕ → ℕ := fun _ => 0

private def scheme20 : Scheme 8 := ⟨[3, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr20 : ℕ → ℕ := fun _ => 0

private def scheme23 : Scheme 8 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr23 : ℕ → ℕ := fun _ => 0

private def scheme25 : Scheme 8 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr25 : ℕ → ℕ := fun _ => 0

private def scheme29 : Scheme 8 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr29 : ℕ → ℕ := fun _ => 0

private def scheme30 : Scheme 8 := ⟨[5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr30 : ℕ → ℕ := fun _ => 0

private def scheme37 : Scheme 8 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr37 : ℕ → ℕ := fun _ => 0

private def scheme48 : Scheme 8 := ⟨[3, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr48 : ℕ → ℕ := fun _ => 0

private def scheme51 : Scheme 12 := ⟨[1, 2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr51 : ℕ → ℕ := fun _ => 0

private def scheme52 : Scheme 12 := ⟨[1, 2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr52 : ℕ → ℕ := fun _ => 0

private def scheme53 : Scheme 12 := ⟨[1, 4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr53 : ℕ → ℕ := fun _ => 0

private def scheme59 : Scheme 12 := ⟨[3, 5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr59 : ℕ → ℕ := fun _ => 0

private def scheme60 : Scheme 12 := ⟨[3, 4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr60 : ℕ → ℕ := fun _ => 0

private def scheme65 : Scheme 12 := ⟨[1, 2, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr65 : ℕ → ℕ := fun _ => 0

private def five65 : LocalDoubleCut.Five.Table 12 := ⟨4, ![0, 0, 11, 0, 1, 2, 0, 0, 4, 4, 0, 0, 8, 8, 0], ![false, false, false, true, true, true, true, true, true, true, true, false, false, false, false], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], []⟩
private def entry65 : Sparse.Entry 12 := ⟨scheme65, [0], addr65⟩
private def five60 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 11, 0, 1, 2, 0, 0, 4, 4, 0, 0, 8, 8, 0], ![true, true, false, false, true, true, false, false, true, true, false, false, true, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], []⟩
private def entry60 : Sparse.Entry 12 := ⟨scheme60, [0], addr60⟩
private def five59 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 11, 0, 1, 2, 0, 0, 4, 4, 0, 0, 8, 8, 0], ![true, true, false, true, false, false, true, true, false, false, true, false, true, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], []⟩
private def entry59 : Sparse.Entry 12 := ⟨scheme59, [0], addr59⟩
private def five53 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 11, 0, 1, 2, 0, 0, 4, 4, 0, 0, 8, 8, 0], ![false, true, true, false, false, true, true, false, false, true, true, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], []⟩
private def entry53 : Sparse.Entry 12 := ⟨scheme53, [0], addr53⟩
private def five52 : LocalDoubleCut.Five.Table 12 := ⟨4, ![0, 0, 11, 0, 1, 2, 0, 0, 4, 4, 0, 0, 8, 8, 0], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], []⟩
private def entry52 : Sparse.Entry 12 := ⟨scheme52, [0], addr52⟩
private def five51 : LocalDoubleCut.Five.Table 12 := ⟨8, ![0, 0, 11, 0, 1, 2, 0, 0, 4, 4, 0, 0, 8, 8, 0], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]], []⟩
private def entry51 : Sparse.Entry 12 := ⟨scheme51, [0], addr51⟩
private def frames48 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 4], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [], [0], [0], []], ⟨![0, 0, 11, 1, 0, 3, 1, 1, 5, 5, 1, 0, 8, 8, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 5], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [], [0], [0], []], ⟨![0, 0, 11, 2, 3, 0, 2, 2, 6, 6, 2, 0, 8, 8, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry48 : Sparse.Entry 8 := ⟨scheme48, [0], addr48⟩

private def frames37 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 5], ![[], [0, 1], [0, 1], [0], [0], [1], [1], [0], [0], [1], [1], [], [], [0, 1], [0, 1]], ⟨![0, 3, 8, 1, 0, 0, 2, 1, 5, 6, 2, 0, 8, 11, 3], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![1, 4], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [], [], [0], [0]], ⟨![0, 0, 11, 1, 0, 3, 1, 1, 5, 5, 1, 0, 8, 8, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry37 : Sparse.Entry 8 := ⟨scheme37, [0], addr37⟩

private def frames30 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 2], ![[0], [0, 1], [1], [0], [], [1], [0, 1], [0], [], [1], [0, 1], [], [0], [0, 1], [1]], ⟨![0, 11, 0, 0, 1, 9, 11, 0, 4, 15, 11, 0, 8, 3, 11], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 5], ![[0], [0, 1], [1], [0], [], [1], [0, 1], [0], [], [1], [0, 1], [], [0], [0, 1], [1]], ⟨![0, 2, 9, 0, 1, 0, 2, 0, 4, 6, 2, 0, 8, 10, 2], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry30 : Sparse.Entry 8 := ⟨scheme30, [0], addr30⟩

private def frames29 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 2], ![[0], [0, 1], [1], [], [0], [0, 1], [1], [], [0], [0, 1], [1], [], [0], [0, 1], [1]], ⟨![0, 11, 0, 0, 1, 9, 11, 0, 4, 15, 11, 0, 8, 3, 11], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry29 : Sparse.Entry 8 := ⟨scheme29, [0], addr29⟩

private def frames25 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 4], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 11, 1, 0, 3, 1, 0, 4, 4, 0, 1, 9, 9, 1], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![3, 4], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [0, 1], [], [], [0, 1], [1], [0], [0], [1]], ⟨![1, 1, 11, 0, 0, 3, 0, 1, 4, 4, 1, 1, 8, 8, 1], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry25 : Sparse.Entry 8 := ⟨scheme25, [0], addr25⟩

private def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 12], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 11, 0, 8, 9, 1, 3, 0, 4, 15, 11, 8, 0, 11, 3], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 4], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 11, 1, 0, 3, 1, 0, 4, 4, 0, 1, 9, 9, 1], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry23 : Sparse.Entry 8 := ⟨scheme23, [0], addr23⟩

private def frames20 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 12], ![[0], [0], [], [], [0], [0], [], [0, 1], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1]], ⟨![1, 1, 11, 0, 0, 3, 0, 9, 12, 12, 9, 9, 0, 0, 9], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 12], ![[0], [0], [], [], [0], [0], [], [0, 1], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 11, 0, 1, 2, 0, 8, 12, 12, 8, 8, 0, 0, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry20 : Sparse.Entry 8 := ⟨scheme20, [0], addr20⟩

private def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 8], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 11, 0, 1, 2, 0, 4, 0, 0, 4, 4, 12, 12, 4], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![8, 12], ![[0, 1], [0, 1], [], [0, 1], [], [], [0, 1], [1], [0], [0], [1], [0], [1], [1], [0]], ⟨![12, 12, 11, 12, 1, 2, 12, 8, 0, 0, 8, 4, 0, 0, 4], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry19 : Sparse.Entry 8 := ⟨scheme19, [0], addr19⟩

private def frames17 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 12], ![[], [0], [0], [], [], [0], [0], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1]], ⟨![0, 11, 0, 0, 1, 9, 11, 8, 12, 7, 3, 8, 0, 11, 3], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 8], ![[], [0], [0], [], [], [0], [0], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 11, 0, 1, 2, 0, 4, 0, 0, 4, 4, 12, 12, 4], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry17 : Sparse.Entry 8 := ⟨scheme17, [0], addr17⟩

private def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![8, 12], ![[], [], [], [0, 1], [0, 1], [0, 1], [0, 1], [0], [0], [0], [0], [1], [1], [1], [1]], ⟨![0, 0, 11, 12, 13, 14, 12, 4, 0, 0, 4, 8, 0, 0, 8], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 11, 1, 0, 3, 1, 0, 4, 4, 0, 1, 9, 9, 1], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry16 : Sparse.Entry 8 := ⟨scheme16, [0], addr16⟩

private def frames12 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 4], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [0, 2], [2], [1, 2], [0, 1, 2], [], [0], [0, 1], [1]], ⟨![0, 11, 0, 1, 0, 8, 10, 1, 5, 14, 10, 0, 8, 3, 11], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 5, 8], ![[0], [0, 1, 2], [1, 2], [0, 2], [2], [1], [0, 1], [0, 2], [2], [1], [0, 1], [], [0], [0, 1, 2], [1, 2]], ⟨![0, 6, 13, 4, 5, 0, 2, 4, 0, 6, 2, 0, 8, 14, 6], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

private def entry12 : Sparse.Entry 4 := ⟨scheme12, [0], addr12⟩

private def frames9 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 4], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [0], [], [1], [0, 1], [2], [0, 2], [0, 1, 2], [1, 2]], ⟨![0, 11, 0, 1, 0, 8, 10, 0, 4, 15, 11, 1, 9, 2, 10], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 5, 12], ![[0, 1, 2], [1, 2], [0], [2], [0, 1], [1], [0, 2], [0, 1, 2], [], [0], [1, 2], [0, 1], [2], [0, 2], [1]], ⟨![1, 10, 0, 8, 8, 0, 3, 1, 4, 15, 10, 9, 0, 11, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry9 : Sparse.Entry 4 := ⟨scheme9, [], addr9⟩

private def frames5 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 8], ![[0], [0, 1], [1], [0], [], [1], [0, 1], [0, 2], [2], [1, 2], [0, 1, 2], [2], [0, 2], [0, 1, 2], [1, 2]], ⟨![0, 11, 0, 0, 1, 9, 11, 4, 0, 11, 15, 4, 12, 7, 15], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 5, 12], ![[0], [0, 1], [1], [0], [], [1], [0, 1], [2], [0, 2], [0, 1, 2], [1, 2], [0, 2], [2], [1, 2], [0, 1, 2]], ⟨![0, 2, 9, 0, 1, 0, 2, 8, 12, 14, 10, 8, 0, 2, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 8, 12], ![[1, 2], [0, 1, 2], [0], [1, 2], [], [0], [0, 1, 2], [2], [1], [0, 1], [0, 2], [1], [2], [0, 2], [0, 1]], ⟨![12, 7, 0, 12, 1, 9, 7, 8, 0, 11, 3, 4, 0, 11, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry5 : Sparse.Entry 4 := ⟨scheme5, [], addr5⟩

private def frames4 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 8], ![[1], [0, 1], [0], [], [1], [0, 1], [0], [1, 2], [2], [0, 2], [0, 1, 2], [1, 2], [2], [0, 2], [0, 1, 2]], ⟨![1, 10, 0, 0, 0, 8, 11, 5, 0, 11, 14, 5, 12, 7, 14], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry4 : Sparse.Entry 4 := ⟨scheme4, [], addr4⟩

private def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 4, 8], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0, 2], [2], [2], [0, 2], [1, 2], [0, 1, 2], [0, 1, 2], [1, 2]], ⟨![0, 0, 11, 1, 0, 3, 1, 4, 0, 0, 4, 5, 13, 13, 5], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 5, 12], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [1, 2], [0, 1, 2], [0, 1, 2], [1, 2], [0, 2], [2], [2], [0, 2]], ⟨![0, 0, 11, 2, 3, 0, 2, 10, 14, 14, 10, 8, 0, 0, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry3 : Sparse.Entry 4 := ⟨scheme3, [0], addr3⟩

private def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 8], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 11, 0, 1, 0, 8, 10, 4, 0, 11, 15, 5, 13, 6, 14], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry1 : Sparse.Entry 4 := ⟨scheme1, [], addr1⟩

private theorem ok65 :
    LocalDoubleCut.Five.test grid4.rotate 2059 five65 entry65 (pool.extend plan 65) guard 65 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    kernel_check_true

private theorem resolved65 : Star.Resolved 4 2059 (pool.extend plan 65) guard 65 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five65
    entry65 (pool.extend plan 65) guard 65 ok65

private theorem shared60 :
    (LocalDoubleCut.Five.sparseTest grid4.rotate 2059 five60 entry60 (pool.extend plan 60) guard 60 &&
    LocalDoubleCut.Five.sparseTest grid4.rotate 2059 five59 entry59 (pool.extend plan 59) guard 59) = true := by kernel_check_true

private theorem ok60 :
    LocalDoubleCut.Five.test grid4.rotate 2059 five60 entry60 (pool.extend plan 60) guard 60 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp shared60).1

private theorem resolved60 : Star.Resolved 4 2059 (pool.extend plan 60) guard 60 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five60
    entry60 (pool.extend plan 60) guard 60 ok60

private theorem ok59 :
    LocalDoubleCut.Five.test grid4.rotate 2059 five59 entry59 (pool.extend plan 59) guard 59 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp shared60).2

private theorem resolved59 : Star.Resolved 4 2059 (pool.extend plan 59) guard 59 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five59
    entry59 (pool.extend plan 59) guard 59 ok59

private theorem shared53 :
    (LocalDoubleCut.Five.sparseTest grid4.rotate 2059 five53 entry53 (pool.extend plan 53) guard 53 &&
    (LocalDoubleCut.Five.sparseTest grid4.rotate 2059 five52 entry52 (pool.extend plan 52) guard 52 &&
    LocalDoubleCut.Five.sparseTest grid4.rotate 2059 five51 entry51 (pool.extend plan 51) guard 51)) = true := by kernel_check_true

private theorem ok53 :
    LocalDoubleCut.Five.test grid4.rotate 2059 five53 entry53 (pool.extend plan 53) guard 53 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp shared53).1

private theorem resolved53 : Star.Resolved 4 2059 (pool.extend plan 53) guard 53 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five53
    entry53 (pool.extend plan 53) guard 53 ok53

private theorem ok52 :
    LocalDoubleCut.Five.test grid4.rotate 2059 five52 entry52 (pool.extend plan 52) guard 52 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared53).2).1

private theorem resolved52 : Star.Resolved 4 2059 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five52
    entry52 (pool.extend plan 52) guard 52 ok52

private theorem ok51 :
    LocalDoubleCut.Five.test grid4.rotate 2059 five51 entry51 (pool.extend plan 51) guard 51 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared53).2).2

private theorem resolved51 : Star.Resolved 4 2059 (pool.extend plan 51) guard 51 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five51
    entry51 (pool.extend plan 51) guard 51 ok51

private theorem ok48 :
    LocalDoubleCut.Contraction.test grid4.rotate 2059 frames48 entry48
      (pool.extend plan 48) guard 48 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  kernel_check_true

private theorem resolved48 : Star.Resolved 4 2059 (pool.extend plan 48) guard 48 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames48 entry48 (pool.extend plan 48) guard 48 ok48

private theorem shared37 :
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 2059 frames37 entry37
      (pool.extend plan 37) guard 37 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 2059 frames30 entry30
      (pool.extend plan 30) guard 30 &&
    LocalDoubleCut.Contraction.sparseTest grid4.rotate 2059 frames29 entry29
      (pool.extend plan 29) guard 29)) = true := by kernel_check_true

private theorem ok37 :
    LocalDoubleCut.Contraction.test grid4.rotate 2059 frames37 entry37
      (pool.extend plan 37) guard 37 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared37).1

private theorem resolved37 : Star.Resolved 4 2059 (pool.extend plan 37) guard 37 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames37 entry37 (pool.extend plan 37) guard 37 ok37

private theorem ok30 :
    LocalDoubleCut.Contraction.test grid4.rotate 2059 frames30 entry30
      (pool.extend plan 30) guard 30 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared37).2).1

private theorem resolved30 : Star.Resolved 4 2059 (pool.extend plan 30) guard 30 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames30 entry30 (pool.extend plan 30) guard 30 ok30

private theorem ok29 :
    LocalDoubleCut.Contraction.test grid4.rotate 2059 frames29 entry29
      (pool.extend plan 29) guard 29 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared37).2).2

private theorem resolved29 : Star.Resolved 4 2059 (pool.extend plan 29) guard 29 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames29 entry29 (pool.extend plan 29) guard 29 ok29

private theorem shared25 :
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 2059 frames25 entry25
      (pool.extend plan 25) guard 25 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 2059 frames23 entry23
      (pool.extend plan 23) guard 23 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 2059 frames20 entry20
      (pool.extend plan 20) guard 20)) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 2059 frames19 entry19
      (pool.extend plan 19) guard 19 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 2059 frames17 entry17
      (pool.extend plan 17) guard 17 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 2059 frames16 entry16
      (pool.extend plan 16) guard 16))) = true := by kernel_check_true

private theorem ok25 :
    LocalDoubleCut.Contraction.test grid4.rotate 2059 frames25 entry25
      (pool.extend plan 25) guard 25 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).1

private theorem resolved25 : Star.Resolved 4 2059 (pool.extend plan 25) guard 25 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames25 entry25 (pool.extend plan 25) guard 25 ok25

private theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 2059 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).2).1

private theorem resolved23 : Star.Resolved 4 2059 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

private theorem ok20 :
    LocalDoubleCut.Contraction.test grid4.rotate 2059 frames20 entry20
      (pool.extend plan 20) guard 20 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).2).2

private theorem resolved20 : Star.Resolved 4 2059 (pool.extend plan 20) guard 20 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames20 entry20 (pool.extend plan 20) guard 20 ok20

private theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 2059 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).1

private theorem resolved19 : Star.Resolved 4 2059 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

private theorem ok17 :
    LocalDoubleCut.Contraction.test grid4.rotate 2059 frames17 entry17
      (pool.extend plan 17) guard 17 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).2).1

private theorem resolved17 : Star.Resolved 4 2059 (pool.extend plan 17) guard 17 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames17 entry17 (pool.extend plan 17) guard 17 ok17

private theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 2059 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).2).2

private theorem resolved16 : Star.Resolved 4 2059 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

private theorem shared12 :
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 2059 frames12 entry12
      (pool.extend plan 12) guard 12 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 2059 frames9 entry9
      (pool.extend plan 9) guard 9 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 2059 frames5 entry5
      (pool.extend plan 5) guard 5)) &&
    (LocalDoubleCut.Contraction.sparseTest grid4.rotate 2059 frames4 entry4
      (pool.extend plan 4) guard 4 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 2059 frames3 entry3
      (pool.extend plan 3) guard 3 &&
    LocalDoubleCut.Contraction.sparseTest grid4.rotate 2059 frames1 entry1
      (pool.extend plan 1) guard 1))) = true := by kernel_check_true

private theorem ok12 :
    LocalDoubleCut.Contraction.test grid4.rotate 2059 frames12 entry12
      (pool.extend plan 12) guard 12 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared12).1).1

private theorem resolved12 : Star.Resolved 4 2059 (pool.extend plan 12) guard 12 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames12 entry12 (pool.extend plan 12) guard 12 ok12

private theorem ok9 :
    LocalDoubleCut.Contraction.test grid4.rotate 2059 frames9 entry9
      (pool.extend plan 9) guard 9 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared12).1).2).1

private theorem resolved9 : Star.Resolved 4 2059 (pool.extend plan 9) guard 9 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames9 entry9 (pool.extend plan 9) guard 9 ok9

private theorem ok5 :
    LocalDoubleCut.Contraction.test grid4.rotate 2059 frames5 entry5
      (pool.extend plan 5) guard 5 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared12).1).2).2

private theorem resolved5 : Star.Resolved 4 2059 (pool.extend plan 5) guard 5 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames5 entry5 (pool.extend plan 5) guard 5 ok5

private theorem ok4 :
    LocalDoubleCut.Contraction.test grid4.rotate 2059 frames4 entry4
      (pool.extend plan 4) guard 4 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared12).2).1

private theorem resolved4 : Star.Resolved 4 2059 (pool.extend plan 4) guard 4 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames4 entry4 (pool.extend plan 4) guard 4 ok4

private theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 2059 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared12).2).2).1

private theorem resolved3 : Star.Resolved 4 2059 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

private theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 2059 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared12).2).2).2

private theorem resolved1 : Star.Resolved 4 2059 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

private def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [], addr5⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [], addr9⟩⟩
  | 12 => ⟨4, some ⟨scheme12, [0], addr12⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0], addr17⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0], addr20⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0], addr25⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0], addr30⟩⟩
  | 37 => ⟨8, some ⟨scheme37, [0], addr37⟩⟩
  | 48 => ⟨8, some ⟨scheme48, [0], addr48⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0], addr53⟩⟩
  | 59 => ⟨12, some ⟨scheme59, [0], addr59⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [0], addr60⟩⟩
  | 65 => ⟨12, some ⟨scheme65, [0], addr65⟩⟩
  | _ => ⟨0, none⟩

private def hints : Guide := #[0x1]

private def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0], [(5, 4), (4, 5), (5, 4), (1, 0), (0, 1), (1, 0)]⟩
private theorem descent0_ok : descent0.valid 2059 = true := by kernel_check_true

private def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(5, 4), (4, 5), (5, 4), (1, 3), (1, 2), (0, 3), (0, 2)]⟩
private theorem descent1_ok : descent1.valid 2059 = true := by kernel_check_true

private def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 3, 1, 0, 3, 1, 0, 2, 3, 1, 0, 2, 3, 0, 1, 3], [(7, 6), (7, 5), (7, 4), (7, 1), (7, 0), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (0, 3)]⟩
private theorem descent2_ok : descent2.valid 2059 = true := by kernel_check_true

private theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 2059 (pool.extend plan p) guard p) ∨ Star.Redirect 4 2059 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inr resolved1))
      (Star.Tail.step (a:=2) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=3) (by decide) (Or.inl (Or.inr resolved3))
      (Star.Tail.step (a:=4) (by decide) (Or.inl (Or.inr resolved4))
      (Star.Tail.step (a:=5) (by decide) (Or.inl (Or.inr resolved5))
      (Star.Tail.step (a:=6) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=7) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=8) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=9) (by decide) (Or.inl (Or.inr resolved9))
      (Star.Tail.step (a:=10) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=11) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=12) (by decide) (Or.inl (Or.inr resolved12))
      (Star.Tail.step (a:=13) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=14) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=15) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inr resolved16))
      (Star.Tail.step (a:=17) (by decide) (Or.inl (Or.inr resolved17))
      (Star.Tail.step (a:=18) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inr resolved19))
      (Star.Tail.step (a:=20) (by decide) (Or.inl (Or.inr resolved20))
      (Star.Tail.step (a:=21) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=22) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=23) (by decide) (Or.inl (Or.inr resolved23))
      (Star.Tail.step (a:=24) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=25) (by decide) (Or.inl (Or.inr resolved25))
      (Star.Tail.step (a:=26) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=27) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=28) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=29) (by decide) (Or.inl (Or.inr resolved29))
      (Star.Tail.step (a:=30) (by decide) (Or.inl (Or.inr resolved30))
      (Star.Tail.step (a:=31) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=32) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=33) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=34) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=35) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=36) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=37) (by decide) (Or.inl (Or.inr resolved37))
      (Star.Tail.step (a:=38) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=39) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=40) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=41) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=42) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=43) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=44) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=45) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=46) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=47) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=48) (by decide) (Or.inl (Or.inr resolved48))
      (Star.Tail.step (a:=49) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=50) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=51) (by decide) (Or.inl (Or.inr resolved51))
      (Star.Tail.step (a:=52) (by decide) (Or.inl (Or.inr resolved52))
      (Star.Tail.step (a:=53) (by decide) (Or.inl (Or.inr resolved53))
      (Star.Tail.step (a:=54) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=55) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=56) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=57) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=58) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=59) (by decide) (Or.inl (Or.inr resolved59))
      (Star.Tail.step (a:=60) (by decide) (Or.inl (Or.inr resolved60))
      (Star.Tail.step (a:=61) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=62) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=63) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=64) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=65) (by decide) (Or.inl (Or.inr resolved65))
      (Star.Tail.step (a:=66) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 2059) :=
  Star.checked_of_descent (Archive.dims4 2059 (by decide) (by decide))
    patterns4 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid4.rotate) layout4.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot4_2059

namespace Levine.ChartWalshPrice.SignedPivot4_1962

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨48, [
  ⟨0x10005000700050007000700000000000100050007000500070007, 0xd4000000d4000000d400000088000000940000008800000092000000e2000000d4000000940000009400000088000000d40000008800000092000000a2000000b600000104000000e4000000a2000000a4000000a2000000d2000000c0000000b6000000c4000000a4000000a2000000e4000000a2000000d20000007a000000b6000000dc00000114000000aa000000ac000000d2000000aa000000c0000000b60000009c000000d4000000aa000000ec000000d2000000aa00000072000000b6000000dc000000ec000000d2000000d4000000aa000000aa000000c0000000b60000009c000000ac000000d200000114000000aa000000aa00000072000000fc000000f2000000ea000000a40000007c000000da000000e2000000d8000000fc000000b2000000aa000000a4000000c0000000da000000e200000098000000fc000000f2000000c0000000da000000aa000000a4000000e2000000d8000000fc000000b20000007c000000da000000ea000000a4000000e200000098000000fc000000c0000000fa000000e2000000ba000000e2000000ac000000d0000000fc00000074000000ba000000e2000000fa000000e2000000ac00000090000000e00000010400000114000000fc000000d4000000fc000000fc000000c0000000e0000000c4000000d4000000fc00000114000000fc000000fc00000040000000d6000000b4000000bc0000009a000000bc0000009a000000a200000102000000d6000000b4000000bc0000009a000000bc0000009a000000a200000082000000d600000104000000e4000000c2000000e4000000c2000000f200000100000000d600000104000000e4000000c2000000e4000000c2000000f20000005a000000d6000000dc00000114000000ca000000ec000000f2000000ca00000100000000d6000000dc00000114000000ca000000ec000000f2000000ca00000052000000d6000000dc000000ec000000f200000114000000ca000000ca00000100000000d6000000dc000000ec000000f200000114000000ca000000ca0000005200000100000000dc000000e4000000c4000000bc000000ec000000f40000010000000100000000dc000000e4000000c4000000bc000000ec000000f40000005800000100000000dc000000bc000000ec000000e4000000c4000000f40000010000000100000000dc000000bc000000ec000000e4000000c4000000f40000005800000100000000b4000000ec000000f4000000ec000000f4000000cc0000010000000100000000b4000000ec000000f4000000ec000000f4000000cc000000500000010000000104000001140000011c000001140000011c0000011c000001000000010000000104000001140000011c000001140000011c0000011c00000000⟩,
  ⟨0x100010001000100000000000100010001000000010001, 0x1e0000001e0000001e000000140000001400000014000000140000001e0000001e0000001400000014000000140000001e00000014000000140000001800000018000000240000001e0000001600000016000000160000001c00000018000000180000001c00000016000000160000001e000000160000001c00000012000000180000001e0000002400000016000000160000001c000000160000001800000018000000160000001c000000160000001e0000001c0000001600000012000000180000001e0000001e0000001c0000001c0000001600000016000000180000001800000016000000160000001c00000024000000160000001600000012000000240000002400000024000000180000001000000020000000200000001c000000240000001800000018000000180000001c00000020000000200000001800000024000000240000001c000000200000001800000018000000200000001c0000002400000018000000100000002000000024000000180000002000000018000000240000001c00000024000000200000001800000020000000180000001c00000024000000100000001800000020000000240000002000000018000000180000001e0000002400000024000000220000001c0000002200000022000000180000001e0000001c0000001c000000220000002400000022000000220000000c0000001e0000001800000018000000160000001c0000001600000016000000240000001e0000001c0000001c00000016000000180000001600000016000000120000001e000000240000001e0000001c000000220000001c00000022000000240000001e00000028000000220000001c0000001e0000001c000000220000000c0000001e0000001e000000240000001c00000022000000220000001c000000240000001e00000022000000280000001c0000001e000000220000001c0000000c0000001e0000001e0000001e00000022000000280000001c0000001c000000240000001e000000220000002200000022000000240000001c0000001c0000000c000000240000001e0000001e0000001c0000001c0000002200000022000000240000002400000022000000220000001c0000001800000022000000220000000c000000240000001e0000001800000022000000220000001c000000220000002400000024000000220000001c000000220000001e0000001c000000220000000c00000024000000180000001e0000002200000022000000220000001c00000024000000240000001c00000022000000220000001e000000220000001c0000000c00000024000000240000002400000028000000280000002800000028000000240000002400000028000000280000002800000024000000280000002800000000⟩]⟩

private def pool : Star.Pool := ⟨[
  ]⟩

private theorem valid : fastValid 4 1962 plan = true := by kernel_check_true
private theorem star_ok : pool.fast 4 1962 = true := by kernel_check_true

namespace Representatives

open LocalDoubleCut.Polar.Batch

private def fill := widen 8 0 0

private def blocks := masks 8 0 [
  ]

private def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x91, fill 0x5941⟩,
  ⟨fill 0xa2, fill 0x6a42⟩,
  ⟨fill 0x88, fill 0x7380⟩], [
  ⟨0, 1, fill 0x4388⟩,
  ⟨0, 2, fill 0x4276⟩,
  ⟨1, 2, fill 0x4175⟩]⟩

private theorem noGraph : casesByBlock.test 4 1962 0 blocks = true := by kernel_check_true

private def guard (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

private theorem guard_ok : Pivot.Spaces.Safe 4 1962 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph

end Representatives

open GraphCutSpan.Fixed

private def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩]

private theorem verified : symmetries.all (Symmetry.Action.valid 1962) = true :=
  by kernel_check_true

private def guard := Symmetry.guard symmetries Representatives.guard

private theorem guard_ok : Pivot.Spaces.Safe 4 1962 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

private def scheme1 : Scheme 4 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr1 : ℕ → ℕ := fun _ => 0

private def scheme3 : Scheme 4 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr3 : ℕ → ℕ := fun _ => 0

private def scheme7 : Scheme 4 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr7 : ℕ → ℕ := fun _ => 0

private def scheme8 : Scheme 4 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr8 : ℕ → ℕ := fun _ => 0

private def scheme11 : Scheme 4 := ⟨[11], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr11 : ℕ → ℕ := fun _ => 0

private def scheme16 : Scheme 8 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr16 : ℕ → ℕ := fun _ => 0

private def scheme19 : Scheme 8 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr19 : ℕ → ℕ := fun _ => 0

private def scheme20 : Scheme 8 := ⟨[3, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr20 : ℕ → ℕ := fun _ => 0

private def scheme23 : Scheme 8 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr23 : ℕ → ℕ := fun _ => 0

private def scheme25 : Scheme 8 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr25 : ℕ → ℕ := fun _ => 0

private def scheme26 : Scheme 8 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr26 : ℕ → ℕ := fun _ => 0

private def scheme27 : Scheme 8 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr27 : ℕ → ℕ := fun _ => 0

private def scheme32 : Scheme 8 := ⟨[7, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr32 : ℕ → ℕ := fun _ => 0

private def scheme35 : Scheme 8 := ⟨[7, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr35 : ℕ → ℕ := fun _ => 0

private def scheme51 : Scheme 12 := ⟨[1, 2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr51 : ℕ → ℕ := fun _ => 0

private def scheme52 : Scheme 12 := ⟨[1, 2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr52 : ℕ → ℕ := fun _ => 0

private def scheme54 : Scheme 12 := ⟨[1, 6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr54 : ℕ → ℕ := fun _ => 0

private def scheme57 : Scheme 12 := ⟨[3, 4, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr57 : ℕ → ℕ := fun _ => 0

private def scheme58 : Scheme 12 := ⟨[3, 5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr58 : ℕ → ℕ := fun _ => 0

private def five58 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 7, 0, 1, 2, 4, 0, 0, 0, 8, 8, 0, 0, 0], ![true, true, false, true, false, false, true, false, true, true, false, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(11, 4), (6, 4)]⟩
private def entry58 : Sparse.Entry 12 := ⟨scheme58, [0], addr58⟩
private def five57 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 7, 0, 1, 2, 4, 0, 0, 0, 8, 8, 0, 0, 0], ![true, true, false, false, true, true, false, true, false, false, true, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(5, 4), (11, 4), (10, 4)]⟩
private def entry57 : Sparse.Entry 12 := ⟨scheme57, [0], addr57⟩
private def five54 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 7, 0, 1, 2, 4, 0, 0, 0, 8, 8, 0, 0, 0], ![false, true, true, true, true, false, false, true, true, false, false, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], [(4, 4), (2, 4), (5, 3), (11, 2)]⟩
private def entry54 : Sparse.Entry 12 := ⟨scheme54, [0], addr54⟩
private def five52 : LocalDoubleCut.Five.Table 12 := ⟨4, ![0, 0, 7, 0, 1, 2, 4, 0, 0, 0, 8, 8, 0, 0, 0], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], [(11, 4), (5, 4), (4, 4)]⟩
private def entry52 : Sparse.Entry 12 := ⟨scheme52, [0], addr52⟩
private def five51 : LocalDoubleCut.Five.Table 12 := ⟨8, ![0, 0, 7, 0, 1, 2, 4, 0, 0, 0, 8, 8, 0, 0, 0], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]], [(11, 4), (5, 0), (4, 1), (2, 3), (6, 2), (12, 4), (6, 3)]⟩
private def entry51 : Sparse.Entry 12 := ⟨scheme51, [0], addr51⟩
private def frames35 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 4], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [1], [0], [], [0, 1], [0, 1], [], [0], [1]], ⟨![6, 1, 0, 7, 0, 4, 4, 1, 7, 0, 14, 14, 0, 7, 1], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![1, 10], ![[1], [0], [0, 1], [0, 1], [0], [1], [], [0], [0, 1], [], [1], [1], [], [0, 1], [0]], ⟨![8, 0, 15, 8, 1, 10, 4, 0, 8, 0, 0, 0, 0, 8, 0], ![⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 2], ![[0], [0, 1], [1], [1], [0, 1], [0], [], [0, 1], [1], [], [0], [0], [], [1], [0, 1]], ⟨![0, 7, 0, 7, 6, 2, 4, 7, 7, 0, 8, 8, 0, 7, 7], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [1], [0, 1], [0, 1], [1], [0], [], [1], [0, 1], [], [0], [0], [], [0, 1], [1]], ⟨![0, 1, 6, 1, 0, 2, 4, 1, 1, 0, 8, 8, 0, 1, 1], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry35 : Sparse.Entry 8 := ⟨scheme35, [0], addr35⟩

private def frames32 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 4], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [0], [1], [0, 1], [], [], [0, 1], [1], [0]], ⟨![6, 1, 0, 7, 0, 4, 4, 7, 1, 6, 8, 8, 6, 1, 7], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 5], ![[1], [0], [0, 1], [0, 1], [0], [1], [], [0, 1], [0], [1], [], [], [1], [0], [0, 1]], ⟨![2, 0, 5, 2, 1, 0, 4, 2, 0, 2, 8, 8, 2, 0, 2], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 2], ![[0], [0, 1], [1], [1], [0, 1], [0], [], [1], [0, 1], [0], [], [], [0], [0, 1], [1]], ⟨![0, 7, 0, 7, 6, 2, 4, 7, 7, 0, 8, 8, 0, 7, 7], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [1], [0, 1], [0, 1], [1], [0], [], [0, 1], [1], [0], [], [], [0], [1], [0, 1]], ⟨![0, 1, 6, 1, 0, 2, 4, 1, 1, 0, 8, 8, 0, 1, 1], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 5], ![[1], [0, 1], [0], [0], [0, 1], [1], [], [0], [0, 1], [1], [], [], [1], [0, 1], [0]], ⟨![2, 5, 0, 7, 4, 0, 4, 7, 5, 2, 8, 8, 2, 5, 7], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry32 : Sparse.Entry 8 := ⟨scheme32, [0], addr32⟩

private def frames27 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 11], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [0], [], [0], [], [1], [0, 1], [1], [0, 1]], ⟨![0, 0, 7, 8, 9, 10, 12, 0, 0, 0, 8, 0, 8, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 5], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [0], [], [0], [], [0, 1], [1], [0, 1], [1]], ⟨![7, 0, 0, 2, 4, 0, 1, 7, 0, 7, 8, 13, 2, 5, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 4], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [0], [], [0], [], [1], [0, 1], [1], [0, 1]], ⟨![7, 0, 0, 6, 0, 4, 5, 7, 0, 7, 8, 9, 6, 1, 6], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 5], ![[0, 1], [], [0, 1], [1], [0], [1], [0], [0, 1], [], [0, 1], [], [0], [1], [0], [1]], ⟨![3, 0, 4, 2, 0, 0, 5, 3, 0, 3, 8, 9, 2, 1, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry27 : Sparse.Entry 8 := ⟨scheme27, [0], addr27⟩

private def frames26 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 11], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [], [0], [0], [], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 7, 8, 9, 10, 12, 0, 0, 0, 8, 0, 8, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![5, 6], ![[0, 1], [0, 1], [], [1], [0], [0], [1], [], [0, 1], [0, 1], [], [1], [0], [0], [1]], ⟨![6, 6, 7, 4, 3, 0, 0, 0, 6, 6, 8, 12, 2, 2, 4], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 6], ![[0, 1], [0, 1], [], [1], [0], [0], [1], [], [0, 1], [0, 1], [], [1], [0], [0], [1]], ⟨![5, 5, 7, 4, 0, 3, 0, 0, 5, 5, 8, 12, 1, 1, 4], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 11], ![[0, 1], [0, 1], [], [1], [0], [0], [1], [], [0, 1], [0, 1], [], [1], [0], [0], [1]], ⟨![9, 9, 7, 8, 0, 3, 12, 0, 9, 9, 8, 0, 1, 1, 8], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry26 : Sparse.Entry 8 := ⟨scheme26, [0], addr26⟩

private def frames25 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 11], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 7, 8, 9, 10, 12, 0, 0, 0, 8, 0, 8, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 6], ![[0, 1], [0, 1], [], [1], [0], [0], [1], [0, 1], [], [], [0, 1], [0], [1], [1], [0]], ⟨![5, 5, 7, 4, 0, 3, 0, 5, 0, 0, 13, 9, 4, 4, 1], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry25 : Sparse.Entry 8 := ⟨scheme25, [1], addr25⟩

private def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 11], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 7, 8, 9, 10, 12, 0, 0, 0, 8, 0, 8, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 7, 0, 1, 0, 4, 2, 0, 0, 7, 15, 9, 1, 6, 6], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 5], ![[], [0], [0], [0, 1], [0, 1], [1], [1], [], [], [0], [0], [0, 1], [0, 1], [1], [1]], ⟨![0, 7, 0, 5, 4, 0, 6, 0, 0, 7, 15, 13, 5, 2, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 5], ![[], [0, 1], [0, 1], [0], [0], [1], [1], [], [], [0, 1], [0, 1], [0], [0], [1], [1]], ⟨![0, 3, 4, 1, 0, 0, 6, 0, 0, 3, 11, 9, 1, 2, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry23 : Sparse.Entry 8 := ⟨scheme23, [0], addr23⟩

private def frames20 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 10], ![[0], [0], [], [], [0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 7, 0, 1, 2, 4, 8, 8, 8, 0, 0, 8, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 7], ![[0], [0], [], [], [0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1]], ⟨![1, 1, 7, 0, 0, 3, 4, 0, 1, 1, 8, 8, 1, 1, 0], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry20 : Sparse.Entry 8 := ⟨scheme20, [1], addr20⟩

private def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 10], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 7, 0, 1, 2, 4, 8, 8, 8, 0, 0, 8, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry19 : Sparse.Entry 8 := ⟨scheme19, [1], addr19⟩

private def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 10], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 7, 0, 1, 2, 4, 8, 8, 8, 0, 0, 8, 8, 8], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![4, 10], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 7, 1, 0, 3, 5, 8, 8, 8, 0, 1, 9, 9, 9], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry16 : Sparse.Entry 8 := ⟨scheme16, [1], addr16⟩

private def frames11 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 4], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [1], [0, 1], [0], [], [0, 1, 2], [1, 2], [2], [0, 2]], ⟨![0, 7, 0, 1, 0, 4, 2, 7, 7, 0, 8, 14, 6, 1, 1], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 5, 11], ![[1, 2], [0], [0, 1, 2], [0, 1], [0, 2], [1], [2], [0, 1, 2], [0], [1, 2], [], [2], [1], [0, 2], [0, 1]], ⟨![10, 0, 13, 2, 9, 0, 12, 10, 0, 10, 8, 0, 2, 8, 2], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [0], [1, 2], [0, 1, 2], [], [2], [0, 1], [1], [0, 2]], ⟨![2, 5, 0, 3, 0, 4, 0, 7, 5, 2, 8, 12, 6, 1, 3], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry11 : Sparse.Entry 4 := ⟨scheme11, [], addr11⟩

private def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 4], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [], [0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2]], ⟨![0, 7, 0, 1, 0, 4, 2, 0, 0, 7, 15, 9, 1, 6, 6], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 5, 10], ![[0], [0, 2], [2], [0, 1, 2], [1, 2], [1], [0, 1], [], [0], [0, 2], [2], [0, 1, 2], [1, 2], [1], [0, 1]], ⟨![0, 8, 15, 10, 11, 0, 6, 0, 0, 8, 0, 2, 10, 2, 2], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry8 : Sparse.Entry 4 := ⟨scheme8, [0], addr8⟩

private def frames7 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 10], ![[0], [0, 1], [1], [1], [0, 1], [0], [], [1, 2], [0, 1, 2], [0, 2], [2], [2], [0, 2], [0, 1, 2], [1, 2]], ⟨![0, 7, 0, 7, 6, 2, 4, 15, 15, 8, 0, 0, 8, 15, 15], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 5, 10], ![[1], [0], [0, 1], [0, 1], [0], [1], [], [0, 1, 2], [0, 2], [1, 2], [2], [2], [1, 2], [0, 2], [0, 1, 2]], ⟨![2, 1, 4, 3, 0, 0, 4, 11, 9, 10, 0, 0, 10, 9, 11], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry7 : Sparse.Entry 4 := ⟨scheme7, [0], addr7⟩

private def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 6, 10], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [2], [0, 2], [0, 2], [2], [1, 2], [0, 1, 2], [0, 1, 2], [1, 2]], ⟨![0, 0, 7, 4, 5, 6, 0, 8, 8, 8, 0, 4, 12, 12, 12], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 4, 10], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [2], [0, 2], [0, 2], [2], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 7, 1, 0, 3, 5, 8, 8, 8, 0, 1, 9, 9, 9], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

private def entry3 : Sparse.Entry 4 := ⟨scheme3, [1], addr3⟩

private def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 4, 10], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [0, 2], [0, 2], [2], [2], [0, 1, 2], [0, 1, 2], [1, 2], [1, 2]], ⟨![0, 0, 7, 1, 0, 3, 5, 8, 8, 8, 0, 1, 9, 9, 9], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 5, 10], ![[], [0], [0], [0, 1], [0, 1], [1], [1], [0, 2], [0, 2], [2], [2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 0, 7, 2, 3, 0, 6, 8, 8, 8, 0, 2, 10, 10, 10], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry1 : Sparse.Entry 4 := ⟨scheme1, [1], addr1⟩

private theorem shared58 :
    (LocalDoubleCut.Five.stackedTest grid4.rotate 1962 five58 entry58 (pool.extend plan 58) guard 58 &&
    LocalDoubleCut.Five.stackedTest grid4.rotate 1962 five57 entry57 (pool.extend plan 57) guard 57) = true := by kernel_check_true

private theorem ok58 :
    LocalDoubleCut.Five.test grid4.rotate 1962 five58 entry58 (pool.extend plan 58) guard 58 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp shared58).1

private theorem resolved58 : Star.Resolved 4 1962 (pool.extend plan 58) guard 58 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five58
    entry58 (pool.extend plan 58) guard 58 ok58

private theorem ok57 :
    LocalDoubleCut.Five.test grid4.rotate 1962 five57 entry57 (pool.extend plan 57) guard 57 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp shared58).2

private theorem resolved57 : Star.Resolved 4 1962 (pool.extend plan 57) guard 57 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five57
    entry57 (pool.extend plan 57) guard 57 ok57

private theorem shared54 :
    (LocalDoubleCut.Five.stackedTest grid4.rotate 1962 five54 entry54 (pool.extend plan 54) guard 54 &&
    (LocalDoubleCut.Five.stackedTest grid4.rotate 1962 five52 entry52 (pool.extend plan 52) guard 52 &&
    LocalDoubleCut.Five.stackedTest grid4.rotate 1962 five51 entry51 (pool.extend plan 51) guard 51)) = true := by kernel_check_true

private theorem ok54 :
    LocalDoubleCut.Five.test grid4.rotate 1962 five54 entry54 (pool.extend plan 54) guard 54 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp shared54).1

private theorem resolved54 : Star.Resolved 4 1962 (pool.extend plan 54) guard 54 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five54
    entry54 (pool.extend plan 54) guard 54 ok54

private theorem ok52 :
    LocalDoubleCut.Five.test grid4.rotate 1962 five52 entry52 (pool.extend plan 52) guard 52 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).1

private theorem resolved52 : Star.Resolved 4 1962 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five52
    entry52 (pool.extend plan 52) guard 52 ok52

private theorem ok51 :
    LocalDoubleCut.Five.test grid4.rotate 1962 five51 entry51 (pool.extend plan 51) guard 51 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).2

private theorem resolved51 : Star.Resolved 4 1962 (pool.extend plan 51) guard 51 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five51
    entry51 (pool.extend plan 51) guard 51 ok51

private theorem shared35 :
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1962 frames35 entry35
      (pool.extend plan 35) guard 35 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1962 frames32 entry32
      (pool.extend plan 32) guard 32) = true := by kernel_check_true

private theorem ok35 :
    LocalDoubleCut.Contraction.test grid4.rotate 1962 frames35 entry35
      (pool.extend plan 35) guard 35 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared35).1

private theorem resolved35 : Star.Resolved 4 1962 (pool.extend plan 35) guard 35 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames35 entry35 (pool.extend plan 35) guard 35 ok35

private theorem ok32 :
    LocalDoubleCut.Contraction.test grid4.rotate 1962 frames32 entry32
      (pool.extend plan 32) guard 32 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared35).2

private theorem resolved32 : Star.Resolved 4 1962 (pool.extend plan 32) guard 32 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames32 entry32 (pool.extend plan 32) guard 32 ok32

private theorem shared27 :
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 1962 frames27 entry27
      (pool.extend plan 27) guard 27 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1962 frames26 entry26
      (pool.extend plan 26) guard 26 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1962 frames25 entry25
      (pool.extend plan 25) guard 25)) &&
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 1962 frames23 entry23
      (pool.extend plan 23) guard 23 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1962 frames20 entry20
      (pool.extend plan 20) guard 20) &&
    (LocalDoubleCut.Contraction.sparseTest grid4.rotate 1962 frames19 entry19
      (pool.extend plan 19) guard 19 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1962 frames16 entry16
      (pool.extend plan 16) guard 16))) = true := by kernel_check_true

private theorem ok27 :
    LocalDoubleCut.Contraction.test grid4.rotate 1962 frames27 entry27
      (pool.extend plan 27) guard 27 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).1

private theorem resolved27 : Star.Resolved 4 1962 (pool.extend plan 27) guard 27 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames27 entry27 (pool.extend plan 27) guard 27 ok27

private theorem ok26 :
    LocalDoubleCut.Contraction.test grid4.rotate 1962 frames26 entry26
      (pool.extend plan 26) guard 26 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).2).1

private theorem resolved26 : Star.Resolved 4 1962 (pool.extend plan 26) guard 26 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames26 entry26 (pool.extend plan 26) guard 26 ok26

private theorem ok25 :
    LocalDoubleCut.Contraction.test grid4.rotate 1962 frames25 entry25
      (pool.extend plan 25) guard 25 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).2).2

private theorem resolved25 : Star.Resolved 4 1962 (pool.extend plan 25) guard 25 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames25 entry25 (pool.extend plan 25) guard 25 ok25

private theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 1962 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).1).1

private theorem resolved23 : Star.Resolved 4 1962 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

private theorem ok20 :
    LocalDoubleCut.Contraction.test grid4.rotate 1962 frames20 entry20
      (pool.extend plan 20) guard 20 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).1).2

private theorem resolved20 : Star.Resolved 4 1962 (pool.extend plan 20) guard 20 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames20 entry20 (pool.extend plan 20) guard 20 ok20

private theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 1962 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).2).1

private theorem resolved19 : Star.Resolved 4 1962 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

private theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 1962 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).2).2

private theorem resolved16 : Star.Resolved 4 1962 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

private theorem shared11 :
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 1962 frames11 entry11
      (pool.extend plan 11) guard 11 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1962 frames8 entry8
      (pool.extend plan 8) guard 8) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1962 frames7 entry7
      (pool.extend plan 7) guard 7 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1962 frames3 entry3
      (pool.extend plan 3) guard 3 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1962 frames1 entry1
      (pool.extend plan 1) guard 1))) = true := by kernel_check_true

private theorem ok11 :
    LocalDoubleCut.Contraction.test grid4.rotate 1962 frames11 entry11
      (pool.extend plan 11) guard 11 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared11).1).1

private theorem resolved11 : Star.Resolved 4 1962 (pool.extend plan 11) guard 11 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames11 entry11 (pool.extend plan 11) guard 11 ok11

private theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 1962 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared11).1).2

private theorem resolved8 : Star.Resolved 4 1962 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

private theorem ok7 :
    LocalDoubleCut.Contraction.test grid4.rotate 1962 frames7 entry7
      (pool.extend plan 7) guard 7 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared11).2).1

private theorem resolved7 : Star.Resolved 4 1962 (pool.extend plan 7) guard 7 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames7 entry7 (pool.extend plan 7) guard 7 ok7

private theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 1962 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared11).2).2).1

private theorem resolved3 : Star.Resolved 4 1962 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

private theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 1962 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared11).2).2).2

private theorem resolved1 : Star.Resolved 4 1962 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

private def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [1], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [1], addr3⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [0], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [0], addr8⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [], addr11⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [1], addr16⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [1], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [1], addr20⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [1], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [0], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0], addr27⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0], addr32⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0], addr35⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0], addr58⟩⟩
  | _ => ⟨0, none⟩

private def hints : Guide := #[0x10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

private def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0], [(5, 4), (4, 5), (5, 4), (1, 0), (0, 1), (1, 0)]⟩
private theorem descent0_ok : descent0.valid 1962 = true := by kernel_check_true

private def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 2, 1, 3, 1, 0, 2], [(6, 4), (4, 5), (5, 4), (2, 3), (2, 1), (2, 0), (1, 2), (2, 1), (0, 3), (0, 1), (1, 0)]⟩
private theorem descent1_ok : descent1.valid 1962 = true := by kernel_check_true

private def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 2], [(6, 5), (4, 5), (2, 0), (0, 3), (0, 2), (2, 0)]⟩
private theorem descent2_ok : descent2.valid 1962 = true := by kernel_check_true

private theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 1962 (pool.extend plan p) guard p) ∨ Star.Redirect 4 1962 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inr resolved1))
      (Star.Tail.step (a:=2) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=3) (by decide) (Or.inl (Or.inr resolved3))
      (Star.Tail.step (a:=4) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=5) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=6) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=7) (by decide) (Or.inl (Or.inr resolved7))
      (Star.Tail.step (a:=8) (by decide) (Or.inl (Or.inr resolved8))
      (Star.Tail.step (a:=9) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=10) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=11) (by decide) (Or.inl (Or.inr resolved11))
      (Star.Tail.step (a:=12) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=14) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=15) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inr resolved16))
      (Star.Tail.step (a:=17) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=18) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inr resolved19))
      (Star.Tail.step (a:=20) (by decide) (Or.inl (Or.inr resolved20))
      (Star.Tail.step (a:=21) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=22) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=23) (by decide) (Or.inl (Or.inr resolved23))
      (Star.Tail.step (a:=24) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=25) (by decide) (Or.inl (Or.inr resolved25))
      (Star.Tail.step (a:=26) (by decide) (Or.inl (Or.inr resolved26))
      (Star.Tail.step (a:=27) (by decide) (Or.inl (Or.inr resolved27))
      (Star.Tail.step (a:=28) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=29) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=30) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=31) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=32) (by decide) (Or.inl (Or.inr resolved32))
      (Star.Tail.step (a:=33) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=34) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=35) (by decide) (Or.inl (Or.inr resolved35))
      (Star.Tail.step (a:=36) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=37) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=38) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=39) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=40) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=41) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=42) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=43) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=44) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=45) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=46) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=47) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=48) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=49) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=50) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=51) (by decide) (Or.inl (Or.inr resolved51))
      (Star.Tail.step (a:=52) (by decide) (Or.inl (Or.inr resolved52))
      (Star.Tail.step (a:=53) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=54) (by decide) (Or.inl (Or.inr resolved54))
      (Star.Tail.step (a:=55) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=56) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=57) (by decide) (Or.inl (Or.inr resolved57))
      (Star.Tail.step (a:=58) (by decide) (Or.inl (Or.inr resolved58))
      (Star.Tail.step (a:=59) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=60) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=61) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=62) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=63) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=64) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=65) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=66) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 1962) :=
  Star.checked_of_descent (Archive.dims4 1962 (by decide) (by decide))
    patterns4 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid4.rotate) layout4.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot4_1962

namespace Levine.ChartWalshPrice.SignedPivot4_2802

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨48, [
  ⟨0x100010000000000000000000100010001000100000000000000000001, 0x18000000180000001c000000140000002000000018000000140000001400000018000000180000001c000000140000000c000000180000001400000014000000140000001400000014000000140000002000000010000000100000001000000014000000140000001400000014000000100000001000000010000000100000001c000000140000001800000018000000200000001800000014000000140000001c000000140000001800000018000000080000001800000014000000140000001800000018000000180000001800000020000000180000001800000010000000180000001800000018000000180000000c00000018000000180000001000000014000000140000002000000010000000140000001400000010000000100000001400000014000000100000001000000014000000140000001000000010000000180000001800000020000000180000001c00000014000000140000001400000018000000180000000c000000180000001c0000001400000014000000140000001c000000140000002000000018000000180000001800000014000000140000001c00000014000000080000001800000018000000180000001400000014000000180000001800000020000000180000001800000018000000180000001000000018000000180000000c00000018000000180000001800000018000000100000001800000020000000180000001000000014000000140000001400000014000000180000000c0000001800000010000000140000001400000014000000140000001800000020000000140000001400000018000000100000001400000014000000180000000c00000014000000140000001800000010000000140000001400000020000000200000001800000018000000180000001800000018000000180000002000000008000000180000001800000018000000180000001800000018000000180000002000000014000000140000001400000014000000180000001000000018000000100000001400000014000000140000001400000018000000100000001c0000001c0000001c00000014000000180000001800000018000000200000001c0000001c0000001c00000014000000180000001800000018000000080000001c0000001c00000018000000180000001c0000001400000018000000200000001c0000001c00000018000000180000001c0000001400000018000000080000002000000018000000180000001800000018000000180000001800000020000000200000001800000018000000180000001800000018000000180000000800000020000000200000001c0000001c0000001c0000001c000000200000002000000020000000200000001c0000001c0000001c0000001c0000002000000000⟩,
  ⟨0x100010000000100000001000000000001000100010000000000010001, 0x22000000200000002200000018000000240000001a0000001c0000001a0000001e000000240000002200000018000000100000001e0000001c0000001a000000200000001c0000001a0000001a0000002800000010000000160000001a0000001c000000200000001a0000001a0000001400000014000000160000001a000000280000001a0000001c0000001e000000240000001a0000001c0000001a000000240000001e0000001c0000001e0000000c0000001e0000001c0000001a00000024000000200000001e0000001e000000240000001c000000220000001600000020000000240000001e0000001e0000000e0000002000000022000000160000001c0000002000000028000000100000001a0000001a0000001a000000160000001c0000002000000014000000140000001a0000001a000000160000001a0000002200000020000000240000001a00000022000000180000001c0000001a0000002200000020000000100000001e0000002200000018000000180000001e000000280000001c000000240000001c0000001e0000001e0000001e0000001a000000280000001c0000000a000000200000001e0000001e0000001a0000001e0000002200000020000000240000001a0000001c0000001e00000022000000140000002200000020000000100000001e0000001c0000001e0000001e0000001800000018000000240000001e00000016000000180000001c00000016000000160000001c000000120000001e000000160000001c0000001800000016000000160000001a000000240000001a0000001c0000001e0000001800000016000000180000001e000000120000001a0000001c0000002200000014000000160000001800000024000000240000001e000000220000001e000000220000001c0000001c000000280000000c0000001e00000022000000220000001e0000001c0000001c0000001e000000280000001e0000001e0000001a000000200000001e0000001200000020000000160000001e0000001e0000001c0000001e0000001e000000120000002200000024000000240000001e00000020000000220000001a000000240000002200000024000000280000001a00000020000000220000001e0000000a00000022000000220000001e00000022000000240000001c00000018000000240000002200000022000000220000001e000000240000001c0000001c0000000c000000280000001e0000001e0000002400000020000000220000001a00000024000000280000001e000000220000002000000020000000220000001e0000000a00000028000000280000002400000028000000240000002800000024000000240000002800000028000000280000002400000024000000280000002800000000⟩]⟩

private def pool : Star.Pool := ⟨[
  ]⟩

private theorem valid : fastValid 4 2802 plan = true := by kernel_check_true
private theorem star_ok : pool.fast 4 2802 = true := by kernel_check_true

namespace Representatives

open LocalDoubleCut.Polar.Batch

private def fill := widen 8 0 0

private def blocks := masks 8 0 [
  ]

private def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x11, fill 0x5541⟩,
  ⟨fill 0x48, fill 0x6180⟩,
  ⟨fill 0x80, fill 0x2d20⟩], [
  ⟨0, 1, fill 0x2720⟩,
  ⟨0, 2, fill 0x6180⟩,
  ⟨1, 2, fill 0x470b⟩]⟩

private theorem noGraph : casesByBlock.test 4 2802 0 blocks = true := by kernel_check_true

private def guard (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

private theorem guard_ok : Pivot.Spaces.Safe 4 2802 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph

end Representatives

open GraphCutSpan.Fixed

private def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩]

private theorem verified : symmetries.all (Symmetry.Action.valid 2802) = true :=
  by kernel_check_true

private def guard := Symmetry.guard symmetries Representatives.guard

private theorem guard_ok : Pivot.Spaces.Safe 4 2802 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

private def scheme1 : Scheme 4 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr1 : ℕ → ℕ := fun _ => 0

private def scheme2 : Scheme 4 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr2 : ℕ → ℕ := fun _ => 0

private def scheme3 : Scheme 4 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr3 : ℕ → ℕ := fun _ => 0

private def scheme6 : Scheme 4 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr6 : ℕ → ℕ := fun _ => 0

private def scheme7 : Scheme 4 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr7 : ℕ → ℕ := fun _ => 0

private def scheme8 : Scheme 4 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr8 : ℕ → ℕ := fun _ => 0

private def scheme16 : Scheme 8 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr16 : ℕ → ℕ := fun _ => 0

private def scheme18 : Scheme 8 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr18 : ℕ → ℕ := fun _ => 0

private def scheme19 : Scheme 8 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr19 : ℕ → ℕ := fun _ => 0

private def scheme20 : Scheme 8 := ⟨[3, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr20 : ℕ → ℕ := fun _ => 0

private def scheme22 : Scheme 8 := ⟨[1, 6], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr22 : ℕ → ℕ := fun _ => 0

private def scheme23 : Scheme 8 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr23 : ℕ → ℕ := fun _ => 0

private def scheme24 : Scheme 8 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr24 : ℕ → ℕ := fun _ => 0

private def scheme25 : Scheme 8 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr25 : ℕ → ℕ := fun _ => 0

private def scheme31 : Scheme 8 := ⟨[6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr31 : ℕ → ℕ := fun _ => 0

private def scheme32 : Scheme 8 := ⟨[7, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr32 : ℕ → ℕ := fun _ => 0

private def scheme51 : Scheme 12 := ⟨[1, 2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr51 : ℕ → ℕ := fun _ => 0

private def scheme52 : Scheme 12 := ⟨[1, 2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr52 : ℕ → ℕ := fun _ => 0

private def scheme54 : Scheme 12 := ⟨[1, 6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr54 : ℕ → ℕ := fun _ => 0

private def scheme55 : Scheme 12 := ⟨[2, 4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr55 : ℕ → ℕ := fun _ => 0

private def scheme56 : Scheme 12 := ⟨[2, 5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr56 : ℕ → ℕ := fun _ => 0

private def scheme58 : Scheme 12 := ⟨[3, 5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr58 : ℕ → ℕ := fun _ => 0

private def five58 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![true, true, false, true, false, false, true, false, true, true, false, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry58 : Sparse.Entry 12 := ⟨scheme58, [0], addr58⟩
private def five56 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![true, false, true, true, false, true, false, true, false, true, false, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry56 : Sparse.Entry 12 := ⟨scheme56, [0], addr56⟩
private def five55 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![true, false, true, false, true, false, true, false, true, false, true, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry55 : Sparse.Entry 12 := ⟨scheme55, [0], addr55⟩
private def five54 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![false, true, true, true, true, false, false, true, true, false, false, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry54 : Sparse.Entry 12 := ⟨scheme54, [0], addr54⟩
private def five52 : LocalDoubleCut.Five.Table 12 := ⟨4, ![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry52 : Sparse.Entry 12 := ⟨scheme52, [0], addr52⟩
private def five51 : LocalDoubleCut.Five.Table 12 := ⟨8, ![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry51 : Sparse.Entry 12 := ⟨scheme51, [0], addr51⟩
private def frames32 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 7], ![[0], [0, 1], [1], [1], [0, 1], [0], [], [1], [0, 1], [0], [], [], [0], [0, 1], [1]], ⟨![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 7], ![[0, 1], [0], [1], [1], [0], [0, 1], [], [1], [0], [0, 1], [], [], [0, 1], [0], [1]], ⟨![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry32 : Sparse.Entry 8 := ⟨scheme32, [0], addr32⟩

private def frames31 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 1], ![[0], [1], [0, 1], [1], [0, 1], [], [0], [1], [0, 1], [], [0], [], [0], [1], [0, 1]], ⟨![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 6], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [0, 1], [0], [], [1], [], [1], [0, 1], [0]], ⟨![2, 1, 0, 1, 2, 8, 0, 1, 11, 4, 14, 12, 6, 9, 3], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry31 : Sparse.Entry 8 := ⟨scheme31, [1], addr31⟩

private def frames25 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 11], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 3, 12, 13, 4, 14, 0, 8, 4, 12, 0, 8, 4, 12], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 11], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 3, 12, 13, 4, 14, 0, 8, 4, 12, 0, 8, 4, 12], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry25 : Sparse.Entry 8 := ⟨scheme25, [0], addr25⟩

private def frames24 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 3], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [], [0], [], [0], [1], [0, 1], [1], [0, 1]], ⟨![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 4], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [], [0], [], [0], [0, 1], [1], [0, 1], [1]], ⟨![3, 0, 0, 2, 0, 10, 3, 0, 11, 4, 15, 14, 5, 10, 1], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry24 : Sparse.Entry 8 := ⟨scheme24, [0], addr24⟩

private def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 3], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 4], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 3, 0, 1, 0, 10, 0, 0, 8, 7, 15, 13, 5, 10, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry23 : Sparse.Entry 8 := ⟨scheme23, [0], addr23⟩

private def frames22 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 7], ![[], [0], [0], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1]], ⟨![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![3, 7], ![[], [0], [0], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1]], ⟨![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry22 : Sparse.Entry 8 := ⟨scheme22, [1, 0], addr22⟩

private def frames20 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 7], ![[0], [0], [], [], [0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 7], ![[0], [0], [], [], [0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry20 : Sparse.Entry 8 := ⟨scheme20, [0], addr20⟩

private def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry19 : Sparse.Entry 8 := ⟨scheme19, [1, 0], addr19⟩

private def frames18 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![3, 0, 0, 0, 2, 8, 1, 0, 11, 4, 15, 12, 7, 8, 3], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![1, 0, 2, 0, 0, 8, 3, 0, 9, 4, 13, 12, 5, 8, 1], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry18 : Sparse.Entry 8 := ⟨scheme18, [1], addr18⟩

private def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 3, 1, 0, 9, 3, 0, 8, 4, 12, 13, 5, 9, 1], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![6, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 3, 2, 3, 10, 0, 0, 8, 4, 12, 14, 6, 10, 2], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry16 : Sparse.Entry 8 := ⟨scheme16, [0], addr16⟩

private def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 1, 4], ![[0], [1], [0, 1], [0, 2], [2], [0, 1, 2], [1, 2], [], [0], [1], [0, 1], [0, 2], [2], [0, 1, 2], [1, 2]], ⟨![0, 0, 3, 1, 0, 9, 3, 0, 8, 4, 12, 13, 5, 9, 1], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry8 : Sparse.Entry 4 := ⟨scheme8, [], addr8⟩

private def frames7 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 1, 7], ![[0], [1], [0, 1], [0, 1], [1], [0], [], [2], [0, 2], [1, 2], [0, 1, 2], [0, 1, 2], [1, 2], [0, 2], [2]], ⟨![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4, 7], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [2], [0, 1, 2], [1, 2], [0, 2], [0, 2], [1, 2], [0, 1, 2], [2]], ⟨![2, 1, 0, 3, 0, 10, 2, 0, 10, 5, 15, 15, 5, 10, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry7 : Sparse.Entry 4 := ⟨scheme7, [0], addr7⟩

private def frames6 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 1, 7], ![[0], [1], [0, 1], [1], [0, 1], [], [0], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2], [2], [0, 2]], ⟨![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 6, 7], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [2], [1, 2], [0, 1, 2], [0, 2], [0, 1, 2], [0, 2], [2], [1, 2]], ⟨![2, 1, 0, 1, 2, 8, 0, 0, 10, 5, 15, 13, 7, 8, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry6 : Sparse.Entry 4 := ⟨scheme6, [1], addr6⟩

private def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 3, 7], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [2], [0, 2], [0, 2], [2], [1, 2], [0, 1, 2], [0, 1, 2], [1, 2]], ⟨![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 6, 7], ![[0, 1], [0, 1], [], [1], [0], [0], [1], [2], [0, 1, 2], [0, 1, 2], [2], [1, 2], [0, 2], [0, 2], [1, 2]], ⟨![3, 3, 3, 2, 0, 9, 0, 0, 11, 7, 12, 14, 5, 9, 2], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry3 : Sparse.Entry 4 := ⟨scheme3, [0], addr3⟩

private def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 3, 7], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4, 7], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [2], [0, 2], [2], [0, 2], [0, 1, 2], [1, 2], [0, 1, 2], [1, 2]], ⟨![3, 0, 0, 2, 0, 10, 3, 0, 11, 4, 15, 14, 5, 10, 1], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry2 : Sparse.Entry 4 := ⟨scheme2, [0], addr2⟩

private def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 3, 7], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 0, 3, 0, 1, 8, 2, 0, 8, 4, 12, 12, 4, 8, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4, 7], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 3, 0, 1, 0, 10, 0, 0, 8, 7, 15, 13, 5, 10, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry1 : Sparse.Entry 4 := ⟨scheme1, [0], addr1⟩

private theorem shared58 :
    (LocalDoubleCut.Five.sparseTest grid4.rotate 2802 five58 entry58 (pool.extend plan 58) guard 58 &&
    (LocalDoubleCut.Five.sparseTest grid4.rotate 2802 five56 entry56 (pool.extend plan 56) guard 56 &&
    LocalDoubleCut.Five.sparseTest grid4.rotate 2802 five55 entry55 (pool.extend plan 55) guard 55)) = true := by kernel_check_true

private theorem ok58 :
    LocalDoubleCut.Five.test grid4.rotate 2802 five58 entry58 (pool.extend plan 58) guard 58 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp shared58).1

private theorem resolved58 : Star.Resolved 4 2802 (pool.extend plan 58) guard 58 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five58
    entry58 (pool.extend plan 58) guard 58 ok58

private theorem ok56 :
    LocalDoubleCut.Five.test grid4.rotate 2802 five56 entry56 (pool.extend plan 56) guard 56 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared58).2).1

private theorem resolved56 : Star.Resolved 4 2802 (pool.extend plan 56) guard 56 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five56
    entry56 (pool.extend plan 56) guard 56 ok56

private theorem ok55 :
    LocalDoubleCut.Five.test grid4.rotate 2802 five55 entry55 (pool.extend plan 55) guard 55 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared58).2).2

private theorem resolved55 : Star.Resolved 4 2802 (pool.extend plan 55) guard 55 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five55
    entry55 (pool.extend plan 55) guard 55 ok55

private theorem shared54 :
    (LocalDoubleCut.Five.sparseTest grid4.rotate 2802 five54 entry54 (pool.extend plan 54) guard 54 &&
    (LocalDoubleCut.Five.sparseTest grid4.rotate 2802 five52 entry52 (pool.extend plan 52) guard 52 &&
    LocalDoubleCut.Five.sparseTest grid4.rotate 2802 five51 entry51 (pool.extend plan 51) guard 51)) = true := by kernel_check_true

private theorem ok54 :
    LocalDoubleCut.Five.test grid4.rotate 2802 five54 entry54 (pool.extend plan 54) guard 54 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp shared54).1

private theorem resolved54 : Star.Resolved 4 2802 (pool.extend plan 54) guard 54 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five54
    entry54 (pool.extend plan 54) guard 54 ok54

private theorem ok52 :
    LocalDoubleCut.Five.test grid4.rotate 2802 five52 entry52 (pool.extend plan 52) guard 52 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).1

private theorem resolved52 : Star.Resolved 4 2802 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five52
    entry52 (pool.extend plan 52) guard 52 ok52

private theorem ok51 :
    LocalDoubleCut.Five.test grid4.rotate 2802 five51 entry51 (pool.extend plan 51) guard 51 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).2

private theorem resolved51 : Star.Resolved 4 2802 (pool.extend plan 51) guard 51 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five51
    entry51 (pool.extend plan 51) guard 51 ok51

private theorem shared32 :
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 2802 frames32 entry32
      (pool.extend plan 32) guard 32 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 2802 frames31 entry31
      (pool.extend plan 31) guard 31) = true := by kernel_check_true

private theorem ok32 :
    LocalDoubleCut.Contraction.test grid4.rotate 2802 frames32 entry32
      (pool.extend plan 32) guard 32 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared32).1

private theorem resolved32 : Star.Resolved 4 2802 (pool.extend plan 32) guard 32 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames32 entry32 (pool.extend plan 32) guard 32 ok32

private theorem ok31 :
    LocalDoubleCut.Contraction.test grid4.rotate 2802 frames31 entry31
      (pool.extend plan 31) guard 31 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared32).2

private theorem resolved31 : Star.Resolved 4 2802 (pool.extend plan 31) guard 31 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames31 entry31 (pool.extend plan 31) guard 31 ok31

private theorem shared25 :
    (((LocalDoubleCut.Contraction.stackedTest grid4.rotate 2802 frames25 entry25
      (pool.extend plan 25) guard 25 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 2802 frames24 entry24
      (pool.extend plan 24) guard 24) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 2802 frames23 entry23
      (pool.extend plan 23) guard 23 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 2802 frames22 entry22
      (pool.extend plan 22) guard 22)) &&
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 2802 frames20 entry20
      (pool.extend plan 20) guard 20 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 2802 frames19 entry19
      (pool.extend plan 19) guard 19) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 2802 frames18 entry18
      (pool.extend plan 18) guard 18 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 2802 frames16 entry16
      (pool.extend plan 16) guard 16))) = true := by kernel_check_true

private theorem ok25 :
    LocalDoubleCut.Contraction.test grid4.rotate 2802 frames25 entry25
      (pool.extend plan 25) guard 25 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).1).1

private theorem resolved25 : Star.Resolved 4 2802 (pool.extend plan 25) guard 25 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames25 entry25 (pool.extend plan 25) guard 25 ok25

private theorem ok24 :
    LocalDoubleCut.Contraction.test grid4.rotate 2802 frames24 entry24
      (pool.extend plan 24) guard 24 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).1).2

private theorem resolved24 : Star.Resolved 4 2802 (pool.extend plan 24) guard 24 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames24 entry24 (pool.extend plan 24) guard 24 ok24

private theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 2802 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).2).1

private theorem resolved23 : Star.Resolved 4 2802 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

private theorem ok22 :
    LocalDoubleCut.Contraction.test grid4.rotate 2802 frames22 entry22
      (pool.extend plan 22) guard 22 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).2).2

private theorem resolved22 : Star.Resolved 4 2802 (pool.extend plan 22) guard 22 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames22 entry22 (pool.extend plan 22) guard 22 ok22

private theorem ok20 :
    LocalDoubleCut.Contraction.test grid4.rotate 2802 frames20 entry20
      (pool.extend plan 20) guard 20 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).1).1

private theorem resolved20 : Star.Resolved 4 2802 (pool.extend plan 20) guard 20 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames20 entry20 (pool.extend plan 20) guard 20 ok20

private theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 2802 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).1).2

private theorem resolved19 : Star.Resolved 4 2802 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

private theorem ok18 :
    LocalDoubleCut.Contraction.test grid4.rotate 2802 frames18 entry18
      (pool.extend plan 18) guard 18 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).2).1

private theorem resolved18 : Star.Resolved 4 2802 (pool.extend plan 18) guard 18 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames18 entry18 (pool.extend plan 18) guard 18 ok18

private theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 2802 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).2).2

private theorem resolved16 : Star.Resolved 4 2802 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

private theorem shared8 :
    ((LocalDoubleCut.Contraction.sparseTest grid4.rotate 2802 frames8 entry8
      (pool.extend plan 8) guard 8 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 2802 frames7 entry7
      (pool.extend plan 7) guard 7 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 2802 frames6 entry6
      (pool.extend plan 6) guard 6)) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 2802 frames3 entry3
      (pool.extend plan 3) guard 3 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 2802 frames2 entry2
      (pool.extend plan 2) guard 2 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 2802 frames1 entry1
      (pool.extend plan 1) guard 1))) = true := by kernel_check_true

private theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 2802 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).1).1

private theorem resolved8 : Star.Resolved 4 2802 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

private theorem ok7 :
    LocalDoubleCut.Contraction.test grid4.rotate 2802 frames7 entry7
      (pool.extend plan 7) guard 7 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).1).2).1

private theorem resolved7 : Star.Resolved 4 2802 (pool.extend plan 7) guard 7 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames7 entry7 (pool.extend plan 7) guard 7 ok7

private theorem ok6 :
    LocalDoubleCut.Contraction.test grid4.rotate 2802 frames6 entry6
      (pool.extend plan 6) guard 6 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).1).2).2

private theorem resolved6 : Star.Resolved 4 2802 (pool.extend plan 6) guard 6 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames6 entry6 (pool.extend plan 6) guard 6 ok6

private theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 2802 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).2).1

private theorem resolved3 : Star.Resolved 4 2802 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

private theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 2802 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).2).2).1

private theorem resolved2 : Star.Resolved 4 2802 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2

private theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 2802 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).2).2).2

private theorem resolved1 : Star.Resolved 4 2802 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

private def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [0], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [1], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [0], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [], addr8⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [1], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [1, 0], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [1, 0], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0], addr25⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [1], addr31⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0], addr32⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0], addr56⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0], addr58⟩⟩
  | _ => ⟨0, none⟩

private def hints : Guide := #[0x10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

private def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 1, 3, 1, 2], [(7, 3), (0, 3)]⟩
private theorem descent0_ok : descent0.valid 2802 = true := by kernel_check_true

private def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 1, 3, 1, 0, 2], [(6, 3), (1, 3)]⟩
private theorem descent1_ok : descent1.valid 2802 = true := by kernel_check_true

private def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 0, 2, 1, 3, 1, 0, 2], [(7, 6), (6, 3), (5, 4), (2, 3), (2, 1), (1, 2), (2, 1)]⟩
private theorem descent2_ok : descent2.valid 2802 = true := by kernel_check_true

private theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 2802 (pool.extend plan p) guard p) ∨ Star.Redirect 4 2802 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inr resolved1))
      (Star.Tail.step (a:=2) (by decide) (Or.inl (Or.inr resolved2))
      (Star.Tail.step (a:=3) (by decide) (Or.inl (Or.inr resolved3))
      (Star.Tail.step (a:=4) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=5) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=6) (by decide) (Or.inl (Or.inr resolved6))
      (Star.Tail.step (a:=7) (by decide) (Or.inl (Or.inr resolved7))
      (Star.Tail.step (a:=8) (by decide) (Or.inl (Or.inr resolved8))
      (Star.Tail.step (a:=9) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=10) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=11) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=12) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=14) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=15) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inr resolved16))
      (Star.Tail.step (a:=17) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=18) (by decide) (Or.inl (Or.inr resolved18))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inr resolved19))
      (Star.Tail.step (a:=20) (by decide) (Or.inl (Or.inr resolved20))
      (Star.Tail.step (a:=21) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=22) (by decide) (Or.inl (Or.inr resolved22))
      (Star.Tail.step (a:=23) (by decide) (Or.inl (Or.inr resolved23))
      (Star.Tail.step (a:=24) (by decide) (Or.inl (Or.inr resolved24))
      (Star.Tail.step (a:=25) (by decide) (Or.inl (Or.inr resolved25))
      (Star.Tail.step (a:=26) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=27) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=28) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=29) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=30) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=31) (by decide) (Or.inl (Or.inr resolved31))
      (Star.Tail.step (a:=32) (by decide) (Or.inl (Or.inr resolved32))
      (Star.Tail.step (a:=33) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=34) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=35) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=36) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=37) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=38) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=39) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=40) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=41) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=42) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=43) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=44) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=45) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=46) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=47) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=48) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=49) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=50) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=51) (by decide) (Or.inl (Or.inr resolved51))
      (Star.Tail.step (a:=52) (by decide) (Or.inl (Or.inr resolved52))
      (Star.Tail.step (a:=53) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=54) (by decide) (Or.inl (Or.inr resolved54))
      (Star.Tail.step (a:=55) (by decide) (Or.inl (Or.inr resolved55))
      (Star.Tail.step (a:=56) (by decide) (Or.inl (Or.inr resolved56))
      (Star.Tail.step (a:=57) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=58) (by decide) (Or.inl (Or.inr resolved58))
      (Star.Tail.step (a:=59) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=60) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=61) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=62) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=63) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=64) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=65) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=66) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 2802) :=
  Star.checked_of_descent (Archive.dims4 2802 (by decide) (by decide))
    patterns4 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid4.rotate) layout4.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot4_2802

namespace Levine.ChartWalshPrice.StarBatch4_2764
open MiddleRankIndex
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def index : Verified 4 := Verified.ofList [
  Verified.single (r := 4) (k := 2764) SignedPivot4_2764.checked,
  Verified.single (r := 4) (k := 2059) SignedPivot4_2059.checked,
  Verified.single (r := 4) (k := 1962) SignedPivot4_1962.checked,
  Verified.single (r := 4) (k := 2802) SignedPivot4_2802.checked]

end Levine.ChartWalshPrice.StarBatch4_2764
