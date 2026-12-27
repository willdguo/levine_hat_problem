import Levine.MiddleRankIndex
import Levine.LocalDoubleSix
import Levine.LocalDoubleFiveFrame
import Levine.ChartWalshStarTail
import Levine.ChartWalshStarPacked
import Levine.ChartWalshSymmetry
import Levine.LocalDoubleStackedSearch
import Levine.ChartWalshImageCases
import Levine.PolarBatchData
import Levine.PolarSectionColumns
import Levine.ChartWalshTickets
import Levine.ChartWalshRotation
import Levine.ChartWalshIntervals
import Levine.Quotient.Archive.Dims5
import Levine.PolarSectionScores

namespace Levine.ChartWalshPrice.SignedPivot5_521

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨104, [
  ⟨0x1000100010001000000000000000000010001000100010000, 0x200000001c0000001c000000180000001400000018000000180000001c000000200000001c00000014000000100000001c00000010000000180000001c00000020000000200000002000000018000000140000001c0000001c0000001c0000002000000020000000180000000c0000001c000000140000001c0000001c00000020000000200000001c0000001c00000018000000180000001c0000001c00000020000000200000001400000014000000200000000c0000001c0000001c0000001c000000200000001c0000001800000014000000180000001c000000180000001c0000002000000014000000100000001c000000100000001c0000001800000018000000100000001c0000001c000000140000001c0000001000000010000000180000001000000014000000140000001c0000001400000010000000100000001800000014000000200000001c00000014000000200000001400000010000000180000001400000018000000140000001c00000018000000140000001000000018000000140000001c00000020000000180000001c00000014000000100000001800000014000000140000001800000020000000140000001400000010000000180000001800000020000000200000001800000020000000180000001000000018000000180000001800000018000000200000001800000018000000100000001c000000180000001c000000180000001c0000002000000014000000180000001c000000180000001c000000180000001c00000010000000140000001800000018000000180000001c000000140000001800000020000000140000001400000018000000180000001c00000014000000180000001000000014000000140000001c0000001c0000001c0000001c000000200000002000000018000000180000001c0000001c0000001c0000001c000000200000000c0000001800000018000000180000001c0000001c000000180000001c000000200000001800000014000000180000001c0000001c000000180000001c000000100000001800000014000000240000001c000000180000001800000018000000200000001c0000001c000000240000001c000000180000001800000018000000080000001c0000001c000000200000001c000000180000001400000014000000200000001c00000018000000200000001c0000001800000014000000140000000c0000001c000000180000002400000020000000180000001c0000001c00000020000000200000001c0000002400000020000000180000001c0000001c00000008000000200000001c000000200000002000000018000000180000001800000020000000200000001800000020000000200000001800000018000000180000000c0000002000000018000000200000001c000000200000001c000000200000001c0000000c0000001c0000001800000014000000200000001c000000200000001c00000018000000140000001c0000001c00000020000000180000001c0000001c0000001000000018000000140000001400000020000000180000001c0000001c00000018000000100000001c0000001c0000001c0000001c0000002000000018000000100000001800000014000000140000001c0000001c000000200000001800000018000000100000001c00000020000000200000001c000000200000001c00000014000000180000001400000018000000200000001c000000200000001c0000001c0000000c00000020000000180000001400000014000000140000001400000010000000180000001800000010000000140000001400000014000000140000001800000010000000200000001c0000001800000014000000140000001800000014000000180000001800000014000000180000001400000014000000180000001c00000010000000200000001c0000001400000018000000180000001400000014000000180000001800000014000000140000001800000018000000140000001c000000100000002000000020000000180000001800000018000000180000001800000018000000180000001800000018000000180000001800000018000000200000000c0000001c000000180000001800000014000000180000001400000014000000200000001c000000180000001800000014000000180000001400000014000000100000001c0000001c0000001c00000014000000180000001800000018000000200000001c0000001c0000001c00000014000000180000001800000018000000100000001c0000001c00000018000000180000001c0000001400000018000000200000001c0000001c00000018000000180000001c0000001400000018000000100000001c000000200000001c000000180000001c000000180000001c000000200000001c000000200000001c000000180000001c000000180000001c0000000c00000020000000180000002000000020000000200000002000000018000000200000002000000018000000200000002000000020000000200000001800000008000000200000001c000000240000002000000020000000240000001c00000020000000200000001c000000240000002000000020000000240000001c00000004000000200000001c000000200000002400000024000000200000001c00000020000000200000001c000000200000002400000024000000200000001c0000000400000020000000200000002400000024000000240000002400000020000000200000002000000020000000240000002400000024000000240000002000000000⟩,
  ⟨0x100000000000100000001000100000001000000000001000000010001, 0x1c0000001c00000020000000180000001800000018000000140000001c0000001c0000001c00000018000000100000002000000010000000140000001c0000001c000000200000002400000018000000180000001c000000180000001c0000001c000000200000001c0000000c0000002000000014000000180000001c0000001c00000020000000200000001c0000001c00000018000000180000001c0000001c000000200000001800000014000000240000000c000000180000001c000000180000002000000020000000180000001800000018000000180000001800000018000000200000001800000010000000200000001000000018000000180000001c00000010000000180000001c000000100000001c00000014000000100000001c000000100000001000000014000000180000001400000014000000100000001c000000140000001c0000001c000000100000002000000018000000100000001c000000140000001400000014000000180000001800000018000000100000001c000000140000001800000020000000140000001c00000018000000100000001c0000001400000010000000180000001c0000001400000018000000100000001c000000180000001c0000002000000014000000200000001c000000100000001c0000001800000014000000180000001c000000180000001c000000100000001c0000001c00000020000000180000002000000020000000140000001c0000001c0000001c0000002000000018000000200000000c000000140000001c000000180000001c00000020000000140000001c000000200000001400000018000000180000001c00000020000000140000001c0000000c00000014000000180000001c00000020000000200000001c0000002400000020000000180000001c0000001c00000020000000200000001c0000002400000008000000180000001c000000180000002000000020000000180000002000000020000000180000001800000018000000200000002000000018000000200000000c0000001800000018000000200000001800000018000000180000001800000020000000180000001800000020000000180000001800000018000000180000000c00000018000000180000001c000000180000001800000014000000140000002000000018000000140000001c00000018000000180000001400000014000000100000001800000014000000200000001c000000180000001c0000001c000000200000001c00000018000000200000001c000000180000001c0000001c0000000c0000001c000000180000001c0000001c000000180000001800000018000000200000001c000000140000001c0000001c000000180000001800000018000000100000001c000000140000002000000020000000200000001800000020000000180000000c0000002000000018000000180000002000000018000000200000001800000018000000180000001c0000002000000020000000140000001c00000018000000100000001c000000140000001800000020000000140000001c0000001800000018000000140000001c000000200000001c000000180000002000000014000000100000001c00000014000000180000001c00000018000000200000001400000018000000140000001c000000200000001c000000180000001c00000018000000140000001800000014000000180000001c000000180000001c000000180000001c0000001000000024000000180000001400000018000000140000001800000014000000180000001c00000010000000140000001800000014000000180000001c00000010000000240000001c0000001800000018000000140000001c00000018000000180000001c000000140000001800000018000000140000001c000000200000000c000000240000001c000000140000001c000000180000001800000018000000180000001c00000014000000140000001c0000001800000018000000200000000c0000002400000020000000180000001c000000180000001c0000001c000000180000001c00000018000000180000001c000000180000001c00000024000000080000001c000000180000001800000014000000180000001400000014000000200000001c000000180000001800000014000000180000001400000014000000100000001c0000001c0000001c00000014000000180000001800000018000000200000001c0000001c0000001c00000014000000180000001800000018000000100000001c0000001c00000018000000180000001c0000001400000018000000200000001c0000001c00000018000000180000001c0000001400000018000000100000001c000000200000001c000000180000001c000000180000001c000000200000001c000000200000001c000000180000001c000000180000001c0000000c00000024000000180000001c000000200000001c000000200000001c0000002000000024000000180000001c000000200000001c000000200000001c00000008000000240000001c00000020000000200000001c000000240000002000000020000000240000001c00000020000000200000001c000000240000002000000004000000240000001c0000001c0000002400000020000000200000002000000020000000240000001c0000001c000000240000002000000020000000200000000400000024000000200000002000000024000000200000002400000024000000200000002400000020000000200000002400000020000000240000002400000000⟩]⟩

private def pool : Star.Pool := ⟨[
  ]⟩

private theorem valid : fastValid 5 521 plan = true := by kernel_check_true
private theorem star_ok : pool.fast 5 521 = true := by kernel_check_true

namespace Representatives

private def guard (_ _ : ℕ) := false

private theorem guard_ok : Pivot.Spaces.Safe 5 521 guard := by
  intro n i j _ _ _ _ a m _ h
  contradiction

end Representatives

open GraphCutSpan.Fixed

private def symmetries : List (Symmetry.Action 5) := [
  ]

private theorem verified : symmetries.all (Symmetry.Action.valid 521) = true :=
  by kernel_check_true

private def guard := Symmetry.guard symmetries Representatives.guard

private theorem guard_ok : Pivot.Spaces.Safe 5 521 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

private def scheme1 : Scheme 5 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr1 : ℕ → ℕ := fun _ => 0

private def scheme2 : Scheme 5 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr2 : ℕ → ℕ := fun _ => 0

private def scheme3 : Scheme 5 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr3 : ℕ → ℕ := fun _ => 0

private def scheme5 : Scheme 5 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr5 : ℕ → ℕ := fun _ => 0

private def scheme6 : Scheme 5 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr6 : ℕ → ℕ := fun _ => 0

private def scheme8 : Scheme 5 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr8 : ℕ → ℕ := fun _ => 0

private def scheme9 : Scheme 5 := ⟨[9], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr9 : ℕ → ℕ := fun _ => 0

private def scheme10 : Scheme 5 := ⟨[10], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr10 : ℕ → ℕ := fun _ => 0

private def scheme16 : Scheme 10 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr16 : ℕ → ℕ := fun _ => 0

private def scheme17 : Scheme 10 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr17 : ℕ → ℕ := fun _ => 0

private def scheme18 : Scheme 10 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr18 : ℕ → ℕ := fun _ => 0

private def scheme19 : Scheme 10 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr19 : ℕ → ℕ := fun _ => 0

private def scheme21 : Scheme 10 := ⟨[2, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr21 : ℕ → ℕ := fun _ => 0

private def scheme23 : Scheme 10 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr23 : ℕ → ℕ := fun _ => 0

private def scheme24 : Scheme 10 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr24 : ℕ → ℕ := fun _ => 0

private def scheme25 : Scheme 10 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr25 : ℕ → ℕ := fun _ => 0

private def scheme26 : Scheme 10 := ⟨[3, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr26 : ℕ → ℕ := fun _ => 0

private def scheme27 : Scheme 10 := ⟨[2, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr27 : ℕ → ℕ := fun _ => 0

private def scheme28 : Scheme 10 := ⟨[1, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr28 : ℕ → ℕ := fun _ => 0

private def scheme30 : Scheme 10 := ⟨[5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr30 : ℕ → ℕ := fun _ => 0

private def scheme31 : Scheme 10 := ⟨[6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr31 : ℕ → ℕ := fun _ => 0

private def scheme33 : Scheme 10 := ⟨[5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr33 : ℕ → ℕ := fun _ => 0

private def scheme36 : Scheme 10 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr36 : ℕ → ℕ := fun _ => 0

private def scheme45 : Scheme 10 := ⟨[6, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr45 : ℕ → ℕ := fun _ => 0

private def scheme51 : Scheme 15 := ⟨[1, 2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[2], [(0, 10), (1, 11), (2, 12), (3, 13), (4, 14), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 2], [(10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[1, 2], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 1, 2], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩]⟩
private def addr51 : ℕ → ℕ := fun _ => 0

private def scheme52 : Scheme 15 := ⟨[1, 2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[2], [(0, 10), (1, 11), (2, 12), (3, 13), (4, 14), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 2], [(10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[1, 2], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 1, 2], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩]⟩
private def addr52 : ℕ → ℕ := fun _ => 0

private def scheme53 : Scheme 15 := ⟨[1, 4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[2], [(0, 10), (1, 11), (2, 12), (3, 13), (4, 14), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 2], [(10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[1, 2], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 1, 2], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩]⟩
private def addr53 : ℕ → ℕ := fun _ => 0

private def scheme54 : Scheme 15 := ⟨[1, 6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[2], [(0, 10), (1, 11), (2, 12), (3, 13), (4, 14), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 2], [(10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[1, 2], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 1, 2], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩]⟩
private def addr54 : ℕ → ℕ := fun _ => 0

private def scheme56 : Scheme 15 := ⟨[2, 5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[2], [(0, 10), (1, 11), (2, 12), (3, 13), (4, 14), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 2], [(10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[1, 2], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 1, 2], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩]⟩
private def addr56 : ℕ → ℕ := fun _ => 0

private def scheme58 : Scheme 15 := ⟨[3, 5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[2], [(0, 10), (1, 11), (2, 12), (3, 13), (4, 14), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 2], [(10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[1, 2], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 1, 2], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩]⟩
private def addr58 : ℕ → ℕ := fun _ => 0

private def scheme59 : Scheme 15 := ⟨[3, 5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[2], [(0, 10), (1, 11), (2, 12), (3, 13), (4, 14), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 2], [(10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[1, 2], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 1, 2], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩]⟩
private def addr59 : ℕ → ℕ := fun _ => 0

private def scheme62 : Scheme 15 := ⟨[2, 4, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[2], [(0, 10), (1, 11), (2, 12), (3, 13), (4, 14), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 2], [(10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[1, 2], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 1, 2], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩]⟩
private def addr62 : ℕ → ℕ := fun _ => 0

private def six62 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 28, 4, 0, 0, 24, 16, 8, 0, 16, 16], ![true, false, true, false, true, false, true, true, false, true, false, true, false, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
private def ps62 : List LocalDoubleCut.Six.Pivot := [(5, 9), (0, 6)]
private def entry62 : Sparse.Entry 15 := ⟨scheme62, [0, 1], addr62⟩
private def six59 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 28, 4, 0, 0, 24, 16, 8, 0, 16, 16], ![true, true, false, true, false, false, true, true, false, false, true, false, true, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
private def ps59 : List LocalDoubleCut.Six.Pivot := [(5, 7), (0, 6), (5, 10), (1, 4), (7, 9), (0, 11), (6, 9), (1, 9), (1, 11), (6, 11)]
private def entry59 : Sparse.Entry 15 := ⟨scheme59, [0], addr59⟩
private def six58 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 28, 4, 0, 0, 24, 16, 8, 0, 16, 16], ![true, true, false, true, false, false, true, false, true, true, false, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
private def ps58 : List LocalDoubleCut.Six.Pivot := [(5, 9), (0, 6), (1, 4), (2, 6), (6, 10), (6, 12), (1, 13), (1, 7)]
private def entry58 : Sparse.Entry 15 := ⟨scheme58, [0], addr58⟩
private def six56 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 28, 4, 0, 0, 24, 16, 8, 0, 16, 16], ![true, false, true, true, false, true, false, true, false, true, false, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
private def ps56 : List LocalDoubleCut.Six.Pivot := []
private def entry56 : Sparse.Entry 15 := ⟨scheme56, [0], addr56⟩
private def six54 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨2, ![0, 0, 1, 0, 2, 28, 4, 0, 0, 24, 16, 8, 0, 16, 16], ![false, true, true, true, true, false, false, true, true, false, false, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]]⟩
private def ps54 : List LocalDoubleCut.Six.Pivot := [(2, 5), (1, 3), (4, 5), (2, 4), (1, 5), (5, 7), (1, 2)]
private def entry54 : Sparse.Entry 15 := ⟨scheme54, [0], addr54⟩
private def six53 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨2, ![0, 0, 1, 0, 2, 28, 4, 0, 0, 24, 16, 8, 0, 16, 16], ![false, true, true, false, false, true, true, false, false, true, true, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]]⟩
private def ps53 : List LocalDoubleCut.Six.Pivot := []
private def entry53 : Sparse.Entry 15 := ⟨scheme53, [0], addr53⟩
private def six52 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨4, ![0, 0, 1, 0, 2, 28, 4, 0, 0, 24, 16, 8, 0, 16, 16], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]]⟩
private def ps52 : List LocalDoubleCut.Six.Pivot := []
private def entry52 : Sparse.Entry 15 := ⟨scheme52, [0], addr52⟩
private def six51 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨8, ![0, 0, 1, 0, 2, 28, 4, 0, 0, 24, 16, 8, 0, 16, 16], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]]⟩
private def ps51 : List LocalDoubleCut.Six.Pivot := [(5, 9), (7, 9), (1, 7), (4, 10), (5, 10), (5, 7)]
private def entry51 : Sparse.Entry 15 := ⟨scheme51, [0], addr51⟩
private def frames6 : List (LocalDoubleCut.FiveFrame.Frame 3 5) := [
  ⟨![0, 1, 9], ![[0], [1], [0, 1], [1], [0, 1], [], [0], [1, 2], [0, 1, 2], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 1, 0, 2, 28, 4, 24, 24, 0, 8, 16, 24, 8, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩, (4, 2)⟩,
  ⟨![1, 4, 10], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [1, 2], [0, 2], [0, 1, 2], [2], [0, 1, 2], [2], [1, 2], [0, 2]], ⟨![2, 0, 3, 0, 0, 28, 6, 18, 16, 10, 0, 26, 16, 2, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩, (6, 2)⟩]

private def entry6 : Sparse.Entry 5 := ⟨scheme6, [0], addr6⟩

private def frames18 : List (LocalDoubleCut.FiveFrame.Frame 2 10) := [
  ⟨![2, 9], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![1, 0, 0, 0, 3, 28, 5, 24, 25, 0, 9, 16, 25, 8, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩, (4, 1)⟩,
  ⟨![6, 9], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![4, 0, 5, 0, 6, 28, 0, 24, 28, 0, 12, 16, 28, 8, 12], ![⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩]⟩, (12, 4)⟩,
  ⟨![0, 9], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![0, 0, 1, 0, 2, 28, 4, 24, 24, 0, 8, 16, 24, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩, (5, 4)⟩]

private def entry18 : Sparse.Entry 10 := ⟨scheme18, [0], addr18⟩

private def frames19 : List (LocalDoubleCut.FiveFrame.Frame 2 10) := [
  ⟨![6, 9], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![4, 4, 1, 4, 2, 28, 0, 28, 24, 0, 12, 16, 28, 12, 8], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩]⟩, (12, 4)⟩,
  ⟨![0, 9], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 1, 0, 2, 28, 4, 24, 24, 0, 8, 16, 24, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩, (5, 4)⟩]

private def entry19 : Sparse.Entry 10 := ⟨scheme19, [0, 1], addr19⟩

private def frames31 : List (LocalDoubleCut.FiveFrame.Frame 2 10) := [
  ⟨![1, 2], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [0], [1], [], [0, 1], [], [0, 1], [0], [1]], ⟨![1, 0, 0, 0, 3, 28, 5, 0, 1, 24, 17, 8, 1, 16, 17], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩, (6, 0)⟩,
  ⟨![1, 4], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [0], [1], [], [0, 1], [], [0, 1], [0], [1]], ⟨![2, 0, 3, 0, 0, 28, 6, 0, 2, 24, 18, 8, 2, 16, 18], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩, (6, 2)⟩,
  ⟨![0, 2], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [0, 1], [1], [], [0], [], [0], [0, 1], [1]], ⟨![0, 1, 0, 1, 3, 28, 4, 1, 1, 24, 16, 8, 0, 17, 17], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩, (4, 4)⟩]

private def entry31 : Sparse.Entry 10 := ⟨scheme31, [0], addr31⟩

private def frames36 : List (LocalDoubleCut.FiveFrame.Frame 2 10) := [
  ⟨![1, 2], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [1], [0], [0, 1], [], [0, 1], [], [1], [0]], ⟨![1, 0, 0, 0, 3, 28, 5, 1, 0, 25, 16, 9, 0, 17, 16], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩, (6, 0)⟩,
  ⟨![1, 4], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [1], [0], [0, 1], [], [0, 1], [], [1], [0]], ⟨![2, 0, 3, 0, 0, 28, 6, 2, 0, 26, 16, 10, 0, 18, 16], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩, (6, 2)⟩]

private def entry36 : Sparse.Entry 10 := ⟨scheme36, [0], addr36⟩

private def frames45 : List (LocalDoubleCut.FiveFrame.Frame 2 10) := [
  ⟨![1, 2], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [0, 1], [], [1], [0], [1], [0], [0, 1], []], ⟨![1, 0, 0, 0, 3, 28, 5, 1, 0, 25, 16, 9, 0, 17, 16], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩, (4, 1)⟩,
  ⟨![6, 9], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [0], [], [1], [0, 1], [1], [0, 1], [0], []], ⟨![4, 28, 25, 28, 26, 28, 0, 4, 0, 0, 12, 16, 28, 20, 16], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩, (12, 4)⟩,
  ⟨![0, 1], ![[0], [1], [0, 1], [1], [0, 1], [], [0], [0], [], [0, 1], [1], [0, 1], [1], [0], []], ⟨![0, 0, 1, 0, 2, 28, 4, 0, 0, 24, 16, 8, 0, 16, 16], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩, (4, 3)⟩]

private def entry45 : Sparse.Entry 10 := ⟨scheme45, [0], addr45⟩

private theorem ok62 :
    LocalDoubleCut.Six.test grid5.rotate 521 six62 ps62 entry62
      (pool.extend plan 62) guard 62 = true := by
  apply LocalDoubleCut.Six.test_of_stacked
  kernel_check_true

private theorem resolved62 : Star.Resolved 5 521 (pool.extend plan 62) guard 62 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six62 ps62
    entry62 (pool.extend plan 62) guard 62 ok62

private theorem ok59 :
    LocalDoubleCut.Six.test grid5.rotate 521 six59 ps59 entry59
      (pool.extend plan 59) guard 59 = true := by
  apply LocalDoubleCut.Six.test_of_stacked
  kernel_check_true

private theorem resolved59 : Star.Resolved 5 521 (pool.extend plan 59) guard 59 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six59 ps59
    entry59 (pool.extend plan 59) guard 59 ok59

private theorem ok58 :
    LocalDoubleCut.Six.test grid5.rotate 521 six58 ps58 entry58
      (pool.extend plan 58) guard 58 = true := by
  apply LocalDoubleCut.Six.test_of_stacked
  kernel_check_true

private theorem resolved58 : Star.Resolved 5 521 (pool.extend plan 58) guard 58 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six58 ps58
    entry58 (pool.extend plan 58) guard 58 ok58

private theorem ok56 :
    LocalDoubleCut.Six.test grid5.rotate 521 six56 ps56 entry56
      (pool.extend plan 56) guard 56 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

private theorem resolved56 : Star.Resolved 5 521 (pool.extend plan 56) guard 56 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six56 ps56
    entry56 (pool.extend plan 56) guard 56 ok56

private theorem ok54 :
    LocalDoubleCut.Six.test grid5.rotate 521 six54 ps54 entry54
      (pool.extend plan 54) guard 54 = true := by
  apply LocalDoubleCut.Six.test_of_stacked
  kernel_check_true

private theorem resolved54 : Star.Resolved 5 521 (pool.extend plan 54) guard 54 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six54 ps54
    entry54 (pool.extend plan 54) guard 54 ok54

private theorem ok53 :
    LocalDoubleCut.Six.test grid5.rotate 521 six53 ps53 entry53
      (pool.extend plan 53) guard 53 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

private theorem resolved53 : Star.Resolved 5 521 (pool.extend plan 53) guard 53 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six53 ps53
    entry53 (pool.extend plan 53) guard 53 ok53

private theorem ok52 :
    LocalDoubleCut.Six.test grid5.rotate 521 six52 ps52 entry52
      (pool.extend plan 52) guard 52 = true := by
  apply LocalDoubleCut.Six.test_of_sparse
  kernel_check_true

private theorem resolved52 : Star.Resolved 5 521 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six52 ps52
    entry52 (pool.extend plan 52) guard 52 ok52

private theorem ok51 :
    LocalDoubleCut.Six.test grid5.rotate 521 six51 ps51 entry51
      (pool.extend plan 51) guard 51 = true := by
  apply LocalDoubleCut.Six.test_of_stacked
  kernel_check_true

private theorem resolved51 : Star.Resolved 5 521 (pool.extend plan 51) guard 51 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six51 ps51
    entry51 (pool.extend plan 51) guard 51 ok51

private theorem ok6 :
    LocalDoubleCut.FiveFrame.test grid5.rotate 521 frames6 entry6
      (pool.extend plan 6) guard 6 = true := by kernel_check_true

private theorem resolved6 : Star.Resolved 5 521 (pool.extend plan 6) guard 6 :=
  LocalDoubleCut.FiveFrame.resolved (rot:=grid5.rotate) layout5.rotate patterns5
    frames6 entry6 (pool.extend plan 6) guard 6 ok6

private theorem shared18 :
    (LocalDoubleCut.FiveFrame.test grid5.rotate 521 frames18 entry18
      (pool.extend plan 18) guard 18 &&
    LocalDoubleCut.FiveFrame.test grid5.rotate 521 frames19 entry19
      (pool.extend plan 19) guard 19) = true := by kernel_check_true

private theorem ok18 :
    LocalDoubleCut.FiveFrame.test grid5.rotate 521 frames18 entry18
      (pool.extend plan 18) guard 18 = true := by exact (Bool.and_eq_true_iff.mp shared18).1

private theorem resolved18 : Star.Resolved 5 521 (pool.extend plan 18) guard 18 :=
  LocalDoubleCut.FiveFrame.resolved (rot:=grid5.rotate) layout5.rotate patterns5
    frames18 entry18 (pool.extend plan 18) guard 18 ok18

private theorem ok19 :
    LocalDoubleCut.FiveFrame.test grid5.rotate 521 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by exact (Bool.and_eq_true_iff.mp shared18).2

private theorem resolved19 : Star.Resolved 5 521 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.FiveFrame.resolved (rot:=grid5.rotate) layout5.rotate patterns5
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

private theorem shared31 :
    (LocalDoubleCut.FiveFrame.test grid5.rotate 521 frames31 entry31
      (pool.extend plan 31) guard 31 &&
    LocalDoubleCut.FiveFrame.test grid5.rotate 521 frames36 entry36
      (pool.extend plan 36) guard 36) = true := by kernel_check_true

private theorem ok31 :
    LocalDoubleCut.FiveFrame.test grid5.rotate 521 frames31 entry31
      (pool.extend plan 31) guard 31 = true := by exact (Bool.and_eq_true_iff.mp shared31).1

private theorem resolved31 : Star.Resolved 5 521 (pool.extend plan 31) guard 31 :=
  LocalDoubleCut.FiveFrame.resolved (rot:=grid5.rotate) layout5.rotate patterns5
    frames31 entry31 (pool.extend plan 31) guard 31 ok31

private theorem ok36 :
    LocalDoubleCut.FiveFrame.test grid5.rotate 521 frames36 entry36
      (pool.extend plan 36) guard 36 = true := by exact (Bool.and_eq_true_iff.mp shared31).2

private theorem resolved36 : Star.Resolved 5 521 (pool.extend plan 36) guard 36 :=
  LocalDoubleCut.FiveFrame.resolved (rot:=grid5.rotate) layout5.rotate patterns5
    frames36 entry36 (pool.extend plan 36) guard 36 ok36

private theorem ok45 :
    LocalDoubleCut.FiveFrame.test grid5.rotate 521 frames45 entry45
      (pool.extend plan 45) guard 45 = true := by kernel_check_true

private theorem resolved45 : Star.Resolved 5 521 (pool.extend plan 45) guard 45 :=
  LocalDoubleCut.FiveFrame.resolved (rot:=grid5.rotate) layout5.rotate patterns5
    frames45 entry45 (pool.extend plan 45) guard 45 ok45

private def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0], addr3⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [0], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [0], addr6⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [0], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [0], addr9⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [0], addr10⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 1], addr19⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [0], addr21⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [0], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [0], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [0], addr25⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [0], addr26⟩⟩
  | 27 => ⟨10, some ⟨scheme27, [0], addr27⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [0], addr28⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [0], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [0], addr31⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [0], addr33⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [0], addr36⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [0], addr45⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [0], addr54⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [0], addr56⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [0], addr58⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [0], addr59⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [0, 1], addr62⟩⟩
  | _ => ⟨0, none⟩

private def hints : Guide := #[0x0]

private def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[2, 3, 0, 1, 2, 3, 1, 0, 2, 3], [(8, 3), (6, 8), (6, 4), (6, 3), (6, 1), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 3), (0, 2), (0, 1), (1, 0)]⟩
private theorem descent0_ok : descent0.valid 521 = true := by kernel_check_true

private def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3], [(6, 8), (6, 4), (6, 1), (2, 1), (2, 0), (1, 3), (1, 2), (1, 0), (2, 1), (0, 3), (0, 2), (0, 1), (1, 0)]⟩
private theorem descent1_ok : descent1.valid 521 = true := by kernel_check_true

private theorem finished : Star.Tail (fun p =>
    (Star.test grid5.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 5 521 (pool.extend plan p) guard p) ∨ Star.Redirect 5 521 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=2) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=3) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=4) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=5) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=6) (by decide) (Or.inl (Or.inr resolved6))
      (Star.Tail.step (a:=7) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=8) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=9) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=10) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=11) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=12) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=14) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=15) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=17) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=18) (by decide) (Or.inl (Or.inr resolved18))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inr resolved19))
      (Star.Tail.step (a:=20) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=21) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=22) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=23) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=24) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=25) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=26) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=27) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=28) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=29) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=30) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=31) (by decide) (Or.inl (Or.inr resolved31))
      (Star.Tail.step (a:=32) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=33) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=34) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=35) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=36) (by decide) (Or.inl (Or.inr resolved36))
      (Star.Tail.step (a:=37) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=38) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=39) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=40) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=41) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=42) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=43) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=44) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=45) (by decide) (Or.inl (Or.inr resolved45))
      (Star.Tail.step (a:=46) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=47) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=48) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=49) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=50) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=51) (by decide) (Or.inl (Or.inr resolved51))
      (Star.Tail.step (a:=52) (by decide) (Or.inl (Or.inr resolved52))
      (Star.Tail.step (a:=53) (by decide) (Or.inl (Or.inr resolved53))
      (Star.Tail.step (a:=54) (by decide) (Or.inl (Or.inr resolved54))
      (Star.Tail.step (a:=55) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=56) (by decide) (Or.inl (Or.inr resolved56))
      (Star.Tail.step (a:=57) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=58) (by decide) (Or.inl (Or.inr resolved58))
      (Star.Tail.step (a:=59) (by decide) (Or.inl (Or.inr resolved59))
      (Star.Tail.step (a:=60) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=61) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=62) (by decide) (Or.inl (Or.inr resolved62))
      (Star.Tail.step (a:=63) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=64) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=65) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=66) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem checked : PhysicalChartRanks.Checked (Archive.basis 5 521) :=
  Star.checked_of_descent (Archive.dims5 521 (by decide) (by decide))
    patterns5 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid5.rotate) layout5.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot5_521

namespace Levine.ChartWalshPrice.SignedPivot5_40

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨104, [
  ⟨0x30003000400000003000300000000000300030000000400030003, 0x90000000640000006400000060000000740000005800000058000000540000007400000058000000580000005400000034000000640000006400000070000000900000007c0000007c0000006000000074000000700000007000000054000000740000007000000070000000540000002c0000007c0000007c000000700000007c0000006400000050000000680000007c000000440000005c00000048000000680000005c000000440000005c0000004800000050000000640000005c0000007c0000007c00000068000000600000007c0000005c000000700000004000000060000000700000005c0000005c00000040000000680000007c0000005c0000007c0000005000000064000000680000007c0000005c000000440000004800000068000000440000005c0000005c0000004800000064000000500000005c0000007c000000680000007c000000600000007c000000700000005c00000040000000600000005c000000700000005c000000400000007c000000680000005c00000074000000640000006400000074000000900000005800000058000000340000006000000058000000580000007000000054000000640000006400000054000000740000007c0000007c000000740000009000000070000000700000002c00000060000000700000007000000070000000540000007c0000007c0000005400000074000000640000006400000074000000600000005800000058000000700000009000000058000000580000003400000054000000640000006400000054000000740000007c0000007c00000074000000600000007000000070000000700000009000000070000000700000002c000000540000007c0000007c000000540000006800000064000000500000007c00000068000000440000005c0000005c0000007c0000005c00000044000000480000005c000000500000006400000048000000600000007c000000680000007c000000600000005c000000700000005c0000007c000000700000005c000000400000005c000000680000007c000000400000006800000050000000640000007c000000680000005c000000440000005c0000007c000000440000005c000000480000005c00000064000000500000004800000060000000680000007c0000007c00000060000000700000005c0000005c0000007c0000005c00000070000000400000005c0000007c000000680000004000000060000000640000006400000090000000740000005800000058000000540000007400000058000000580000005400000070000000640000006400000034000000600000007c0000007c000000900000007400000070000000700000005400000074000000700000007000000054000000700000007c0000007c0000002c00000090000000540000005400000040000000600000005400000054000000600000006000000054000000540000006000000040000000540000005400000050000000900000006c0000006c00000040000000600000006c0000006c00000060000000600000006c0000006c00000060000000400000006c0000006c0000005000000080000000600000004c000000540000006c0000004c000000600000005800000058000000600000004c0000006c000000540000004c0000006000000040000000800000007800000064000000540000006c0000006400000078000000580000005800000078000000640000006c0000005400000064000000780000003c000000800000004c00000060000000540000006c000000600000004c00000058000000580000004c000000600000006c00000054000000600000004c00000040000000800000006400000078000000540000006c0000007800000064000000580000005800000064000000780000006c0000005400000078000000640000003c0000008000000060000000600000006800000080000000600000006000000058000000580000006000000060000000800000006800000060000000600000002c000000800000007800000078000000680000008000000078000000780000005800000058000000780000007800000080000000680000007800000078000000280000008000000060000000600000006800000058000000600000006000000080000000800000006000000060000000580000006800000060000000600000002c000000800000007800000078000000680000005800000078000000780000008000000080000000780000007800000058000000680000007800000078000000280000008000000074000000600000007c0000006c0000006000000074000000800000008000000074000000600000006c0000007c00000060000000740000002c000000800000008c000000780000007c0000006c000000780000008c00000080000000800000008c000000780000006c0000007c000000780000008c000000140000008000000060000000740000007c0000006c0000007400000060000000800000008000000060000000740000006c0000007c00000074000000600000002c00000080000000780000008c0000007c0000006c0000008c000000780000008000000080000000780000008c0000006c0000007c0000008c000000780000001400000080000000740000007400000090000000800000007400000074000000800000008000000074000000740000008000000090000000740000007400000018000000800000008c0000008c00000090000000800000008c0000008c00000080000000800000008c0000008c00000080000000900000008c0000008c00000000⟩,
  ⟨0x100010001000100010001000100010001000100010001000100010001, 0x4000000030000000300000003000000038000000280000002800000028000000380000002800000028000000280000001800000030000000300000003000000040000000380000003800000030000000380000003000000030000000280000003800000030000000300000002800000018000000380000003800000030000000380000003000000028000000300000003800000020000000280000002000000030000000280000002000000028000000200000002800000030000000280000003800000038000000300000003000000038000000280000003000000020000000300000003000000028000000280000002000000030000000380000002800000038000000280000003000000030000000380000002800000020000000200000003000000020000000280000002800000020000000300000002800000028000000380000003000000038000000300000003800000030000000280000002000000030000000280000003000000028000000200000003800000030000000280000003800000030000000300000003800000040000000280000002800000018000000300000002800000028000000300000002800000030000000300000002800000038000000380000003800000038000000400000003000000030000000180000003000000030000000300000003000000028000000380000003800000028000000380000003000000030000000380000003000000028000000280000003000000040000000280000002800000018000000280000003000000030000000280000003800000038000000380000003800000030000000300000003000000030000000400000003000000030000000180000002800000038000000380000002800000030000000300000002800000038000000300000002000000028000000280000003800000028000000200000002000000028000000280000003000000020000000300000003800000030000000380000003000000028000000300000002800000038000000300000002800000020000000280000003000000038000000200000003000000028000000300000003800000030000000280000002000000028000000380000002000000028000000200000002800000030000000280000002000000030000000300000003800000038000000300000003000000028000000280000003800000028000000300000002000000028000000380000003000000020000000300000003000000030000000400000003800000028000000280000002800000038000000280000002800000028000000300000003000000030000000180000003000000038000000380000004000000038000000300000003000000028000000380000003000000030000000280000003000000038000000380000001800000040000000280000002800000020000000300000002800000028000000300000003000000028000000280000003000000020000000280000002800000020000000400000003000000030000000200000003000000030000000300000003000000030000000300000003000000030000000200000003000000030000000200000004000000030000000280000002800000038000000280000003000000030000000300000003000000028000000380000002800000028000000300000001800000040000000380000003000000028000000380000003000000038000000300000003000000038000000300000003800000028000000300000003800000018000000400000002800000030000000280000003800000030000000280000003000000030000000280000003000000038000000280000003000000028000000180000004000000030000000380000002800000038000000380000003000000030000000300000003000000038000000380000002800000038000000300000001800000040000000300000003000000030000000400000003000000030000000300000003000000030000000300000004000000030000000300000003000000010000000400000003800000038000000300000004000000038000000380000003000000030000000380000003800000040000000300000003800000038000000100000004000000030000000300000003000000030000000300000003000000040000000400000003000000030000000300000003000000030000000300000001000000040000000380000003800000030000000300000003800000038000000400000004000000038000000380000003000000030000000380000003800000010000000400000003800000030000000380000003800000030000000380000004000000040000000380000003000000038000000380000003000000038000000100000004000000040000000380000003800000038000000380000004000000040000000400000004000000038000000380000003800000038000000400000000800000040000000300000003800000038000000380000003800000030000000400000004000000030000000380000003800000038000000380000003000000010000000400000003800000040000000380000003800000040000000380000004000000040000000380000004000000038000000380000004000000038000000080000004000000038000000380000004000000040000000380000003800000040000000400000003800000038000000400000004000000038000000380000000800000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000000⟩,
  ⟨0x10001000100010001000100010001000000000000, 0x200000001800000018000000180000001c0000001400000014000000140000001c00000014000000140000001400000010000000180000001800000018000000200000001c0000001c000000180000001c0000001800000018000000140000001c000000180000001800000014000000100000001c0000001c00000018000000200000001c000000180000001c0000001c0000001000000014000000100000001800000014000000100000001400000014000000180000001c0000001800000020000000200000001c0000001c0000001c00000014000000180000001000000018000000180000001400000014000000140000001c000000200000001800000020000000180000001c0000001c0000001c00000014000000100000001000000018000000100000001400000014000000140000001c0000001800000018000000200000001c000000200000001c0000001c0000001800000014000000100000001800000014000000180000001400000014000000200000001c00000018000000200000001c0000001c000000200000002000000014000000140000000c00000018000000140000001400000018000000180000001c0000001c00000018000000200000002000000020000000200000002000000018000000180000000c0000001800000018000000180000001800000018000000200000002000000018000000200000001c0000001c00000020000000180000001400000014000000180000002000000014000000140000000c000000180000001c0000001c0000001800000020000000200000002000000020000000180000001800000018000000180000002000000018000000180000000c000000180000002000000020000000180000001c0000001c0000001800000020000000180000001000000014000000140000001c00000014000000100000001000000018000000180000001c000000140000001c000000200000001c00000020000000180000001400000018000000140000001c000000180000001400000010000000180000001c00000020000000140000001c000000180000001c00000020000000180000001400000010000000140000001c000000100000001400000010000000180000001c00000018000000140000001c0000001c0000002000000020000000180000001800000014000000140000001c00000014000000180000001000000018000000200000001c00000014000000180000001800000018000000200000001c0000001400000014000000140000001c00000014000000140000001400000018000000180000001800000010000000180000001c0000001c000000200000001c0000001800000018000000140000001c000000180000001800000014000000180000001c0000001c00000010000000200000001400000014000000100000001c00000018000000180000001c0000001c00000018000000180000001c00000010000000140000001400000010000000200000001800000018000000100000001c0000001c0000001c0000001c0000001c0000001c0000001c0000001c000000100000001800000018000000100000002000000018000000140000001400000020000000180000001c0000001c0000001c0000001c00000018000000200000001400000014000000180000000c000000200000001c0000001800000014000000200000001c000000200000001c0000001c000000200000001c0000002000000014000000180000001c0000000c00000020000000140000001800000014000000200000001c000000180000001c0000001c000000180000001c000000200000001400000018000000140000000c00000020000000180000001c0000001400000020000000200000001c0000001c0000001c0000001c0000002000000020000000140000001c000000180000000c00000020000000180000001800000018000000240000001c0000001c0000001c0000001c0000001c0000001c0000002400000018000000180000001800000008000000200000001c0000001c000000180000002400000020000000200000001c0000001c000000200000002000000024000000180000001c0000001c00000008000000200000001800000018000000180000001c0000001c0000001c00000024000000240000001c0000001c0000001c00000018000000180000001800000008000000200000001c0000001c000000180000001c0000002000000020000000240000002400000020000000200000001c000000180000001c0000001c00000008000000200000001c000000180000001c000000200000001c000000200000002400000024000000200000001c000000200000001c000000180000001c0000000800000020000000200000001c0000001c00000020000000200000002400000024000000240000002400000020000000200000001c0000001c000000200000000400000020000000180000001c0000001c00000020000000200000001c00000024000000240000001c00000020000000200000001c0000001c0000001800000008000000200000001c000000200000001c00000020000000240000002000000024000000240000002000000024000000200000001c000000200000001c00000004000000200000001c0000001c000000200000002400000020000000200000002400000024000000200000002000000024000000200000001c0000001c0000000400000020000000200000002000000020000000240000002400000024000000240000002400000024000000240000002400000020000000200000002000000000⟩,
  ⟨0x10001000000000001000100000000000100010000000000010001, 0x200000001800000018000000180000001c0000001400000014000000140000001c00000014000000140000001400000010000000180000001800000018000000200000002000000020000000180000001c0000001c0000001c000000140000001c0000001c0000001c000000140000000c0000002000000020000000180000002000000018000000140000001c000000200000001000000014000000140000001c000000140000001000000018000000140000001400000018000000180000001c000000200000001c000000180000001c000000180000001c00000010000000180000001c0000001800000014000000100000001c00000020000000140000002000000014000000180000001c000000200000001400000010000000140000001c000000100000001400000018000000140000001800000014000000180000001c0000001c00000020000000180000001c0000001c000000180000001000000018000000180000001c0000001400000010000000200000001c000000140000001c00000018000000180000001c0000002000000014000000140000001000000018000000140000001400000018000000140000001800000018000000140000001c00000020000000200000001c000000200000001c0000001c0000000c000000180000001c0000001c00000018000000140000002000000020000000140000001c00000018000000180000001c0000001800000014000000140000001800000020000000140000001400000010000000140000001800000018000000140000001c00000020000000200000001c000000180000001c0000001c00000018000000200000001c0000001c0000000c000000140000002000000020000000140000001c0000001800000014000000200000001c000000100000001400000018000000200000001400000010000000140000001800000014000000180000001400000018000000200000001c0000001c00000018000000180000001c000000140000001c0000001c0000001800000010000000140000001c00000020000000100000001c0000001400000018000000200000001c0000001400000010000000180000002000000010000000140000001400000018000000180000001400000014000000180000001c000000200000001c000000180000001c00000018000000140000001c000000180000001c0000001000000014000000200000001c00000010000000180000001800000018000000200000001c0000001400000014000000140000001c00000014000000140000001400000018000000180000001800000010000000180000002000000020000000200000001c0000001c0000001c000000140000001c0000001c0000001c000000140000001800000020000000200000000c00000020000000140000001400000010000000180000001400000014000000180000001800000014000000140000001800000010000000140000001400000010000000200000001c0000001c00000010000000180000001c0000001c00000018000000180000001c0000001c00000018000000100000001c0000001c00000010000000200000001800000014000000140000001c0000001400000018000000180000001800000018000000140000001c0000001400000014000000180000001000000020000000200000001c000000140000001c0000001c000000200000001800000018000000200000001c0000001c000000140000001c000000200000000c000000200000001400000018000000140000001c0000001800000014000000180000001800000014000000180000001c00000014000000180000001400000010000000200000001c00000020000000140000001c000000200000001c00000018000000180000001c000000200000001c00000014000000200000001c0000000c0000002000000018000000180000001800000020000000180000001800000018000000180000001800000018000000200000001800000018000000180000000c000000200000002000000020000000180000002000000020000000200000001800000018000000200000002000000020000000180000002000000020000000080000002000000018000000180000001800000018000000180000001800000020000000200000001800000018000000180000001800000018000000180000000c00000020000000200000002000000018000000180000002000000020000000200000002000000020000000200000001800000018000000200000002000000008000000200000001c000000180000001c0000001c000000180000001c00000020000000200000001c000000180000001c0000001c000000180000001c0000000c0000002000000024000000200000001c0000001c0000002000000024000000200000002000000024000000200000001c0000001c00000020000000240000000400000020000000180000001c0000001c0000001c0000001c000000180000002000000020000000180000001c0000001c0000001c0000001c000000180000000c0000002000000020000000240000001c0000001c0000002400000020000000200000002000000020000000240000001c0000001c000000240000002000000004000000200000001c0000001c00000020000000200000001c0000001c00000020000000200000001c0000001c00000020000000200000001c0000001c0000000800000020000000240000002400000020000000200000002400000024000000200000002000000024000000240000002000000020000000240000002400000000⟩]⟩

private def pool : Star.Pool := ⟨[
  ⟨3, ⟨⟨0, 6, ![1, 1, 0, 1, 2, 2, 0, 1, 1, 1, 0, 2, 1, 1, 3]⟩, ⟨80, 0x100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000102000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001020000010000000100000001000000010000000100000001000000010000000100000001020000010000000100000001000000010000000102000001000000010000000100000001000000010000000100000001000000010000000100000001000000010200000100000001000000010000000100000001020000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001020000010000000100000001020000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010200000100000001000000010200000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001020000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010200000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001020000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010200000100000001000000010000000100000001000000010000000100000001000000010000000102000001000000010000000100000001000000010200000100000001000000010000000100000001000000010000000100000001000000010000000100000001020000010000000100000001000000010000000102000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000102000001000000010000000102000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001020000010000000100000001020000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010200000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000102000001000000010000000100000001040000010000000100000001000000010000000100000001000000010000000100000001020000010000000100000001000000010000000100000001000000010400000100000001000000010000000100000001000000010000000100000001000000010200000100000001000000010000000100000001000000010000000102000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000102000001000000010000000100000001020000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001020000010000000100000001000000010200000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010200000100000001000000010000000102000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000102000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001040000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010400000100000001000000010000000102000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000102000001000000010000000100000001020000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001020000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010400000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000104000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001040000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010400000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000106000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000000f9⟩⟩⟩]⟩

private theorem valid : fastValid 5 40 plan = true := by kernel_check_true
private theorem star_ok : pool.fast 5 40 = true := by kernel_check_true

namespace Representatives

open LocalDoubleCut.Polar.Batch

private def fill := widen 9 3 0

private def blocks := masks 9 3 [
  0x730073016300730073016300730073,
  0x16c011c002c01490129004900190015]

private def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0xf101f1003900f100f1003900f100f1, fill 0x56616e612ac1566156612ac156615661⟩,
  ⟨fill 0x12011200640012001200da019a0176, fill 0x66625e627848666266621ac222e2262a⟩,
  ⟨fill 0x1500150005201500160012001d80134, fill 0x38243824664238243830381044a4406c⟩], [
  ⟨0, 1, fill 0x30343034435230343034381004b4007c⟩,
  ⟨0, 2, fill 0x207a107a4878206a206e184a00fa033a⟩,
  ⟨1, 2, fill 0x107920790b611069106d284904790371⟩]⟩

private theorem noGraph : casesByBlock.test 5 40 3 blocks = true := by kernel_check_true

private def blockGate (a b : ℕ) := decide (a < 8) && (lane 9 a blocks == b)

private theorem blockGate_ok : Pivot.Spaces.Safe 5 40 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph

open LocalDoubleCut.Polar.Batch

private def exterior0 : PhysicalCutMasks.Exterior.Certificate :=
  ⟨0x100010001000100010001000100010001000100010001000100010001, 0x4000000030000000300000003000000038000000280000002800000028000000380000002800000028000000280000001800000030000000300000003000000040000000380000003800000030000000380000003000000030000000280000003800000030000000300000002800000018000000380000003800000030000000380000003000000028000000300000003800000020000000280000002000000030000000280000002000000028000000200000002800000030000000280000003800000038000000300000003000000038000000280000003000000020000000300000003000000028000000280000002000000030000000380000002800000038000000280000003000000030000000380000002800000020000000200000003000000020000000280000002800000020000000300000002800000028000000380000003000000038000000300000003800000030000000280000002000000030000000280000003000000028000000200000003800000030000000280000003800000030000000300000003800000040000000280000002800000018000000300000002800000028000000300000002800000030000000300000002800000038000000380000003800000038000000400000003000000030000000180000003000000030000000300000003000000028000000380000003800000028000000380000003000000030000000380000003000000028000000280000003000000040000000280000002800000018000000280000003000000030000000280000003800000038000000380000003800000030000000300000003000000030000000400000003000000030000000180000002800000038000000380000002800000030000000300000002800000038000000300000002000000028000000280000003800000028000000200000002000000028000000280000003000000020000000300000003800000030000000380000003000000028000000300000002800000038000000300000002800000020000000280000003000000038000000200000003000000028000000300000003800000030000000280000002000000028000000380000002000000028000000200000002800000030000000280000002000000030000000300000003800000038000000300000003000000028000000280000003800000028000000300000002000000028000000380000003000000020000000300000003000000030000000400000003800000028000000280000002800000038000000280000002800000028000000300000003000000030000000180000003000000038000000380000004000000038000000300000003000000028000000380000003000000030000000280000003000000038000000380000001800000040000000280000002800000020000000300000002800000028000000300000003000000028000000280000003000000020000000280000002800000020000000400000003000000030000000200000003000000030000000300000003000000030000000300000003000000030000000200000003000000030000000200000004000000030000000280000002800000038000000280000003000000030000000300000003000000028000000380000002800000028000000300000001800000040000000380000003000000028000000380000003000000038000000300000003000000038000000300000003800000028000000300000003800000018000000400000002800000030000000280000003800000030000000280000003000000030000000280000003000000038000000280000003000000028000000180000004000000030000000380000002800000038000000380000003000000030000000300000003000000038000000380000002800000038000000300000001800000040000000300000003000000030000000400000003000000030000000300000003000000030000000300000004000000030000000300000003000000010000000400000003800000038000000300000004000000038000000380000003000000030000000380000003800000040000000300000003800000038000000100000004000000030000000300000003000000030000000300000003000000040000000400000003000000030000000300000003000000030000000300000001000000040000000380000003800000030000000300000003800000038000000400000004000000038000000380000003000000030000000380000003800000010000000400000003800000030000000380000003800000030000000380000004000000040000000380000003000000038000000380000003000000038000000100000004000000040000000380000003800000038000000380000004000000040000000400000004000000038000000380000003800000038000000400000000800000040000000300000003800000038000000380000003800000030000000400000004000000030000000380000003800000038000000380000003000000010000000400000003800000040000000380000003800000040000000380000004000000040000000380000004000000038000000380000004000000038000000080000004000000038000000380000004000000040000000380000003800000040000000400000003800000038000000400000004000000038000000380000000800000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000000⟩

private def planes0 : List ℕ := [0x0, 0x0, 0x0, 0xff8699eaa55cc33cc33aa559769f10f9679f01f33cc55aa55aa33cc0ff16997666600003c3d5a5b5a5b3c3d00006666000066665a5a3c3d3c3c5a5b66670000, 0x788f7eefd882fac6b884fca6f196f7f6f916ff76d882fac6b884fca6e88feeef09906ff64bd36ff72db56ff777ef77ef7e7f7e7f7e7f3c3c7e7f5a5a66660000, 0x7ff77ff7fffffffffffffffff6fff6ffff6fff6fffffffffffffffffeffeeffe7fff7fff7ffe7ffe7ffe7ffe77ee77ee7e7e7e7e7e7e3c3c7e7e5a5a66660000, 0x800080000000000000000000080008000080008000000000000000001000100080008000800080008000800088108810818081808180c3c28180a5a49998fffe]

private theorem exterior0_ok : ChartWalshPrice.shape 5 (fastColumn 5 40) exterior0 = true :=
  by kernel_check_true

private theorem planes0_ok : Section.scoreCheck 5 exterior0 planes0 = true :=
  by kernel_check_true

private def rate0_0 : Section.Common := Section.Common.byCols 5 16 ![0x800000000000000000002000820028000800020008000200020028000, 0x800000000000000004004000800048000800000048000000000048000, 0x20040000200400000000, 0x100000100000000000000000004000100020008000800020008000200020008000, 0x100000000000000000000000000000000000000000000000000000000100000000000000000000000004002100800000000000000000000000000000000, 0x100000000000000000000000000000000000000000000000000000000100000000000000000000000000004100800000000000000000000200420040000, 0x100000100000000000000000000002100000068000800000008000000000068000, 0x100000000000000000000000000000000000000000000000000000000000000100000000000000000004000100000008000800000008000000020000000, 0x0, 0x20040000000020000000200420040000, 0x100000000000000000000000000000000000000000000000000000000000000100000000000000000000006100000068000800000000000000000060000, 0x0, 0x800000000000000000002000000028000800020008000000000020000, 0x800000000000000004000000000048000000000040000000000000000, 0x4006000020040000000020040000200420040000]

private theorem rate0_0_ok : Section.Common.valid 5 40 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns5 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 5 40 exterior0 rate0_0 = true)

private def rates0 : Section.Rates := [rate0_0]

private theorem rates0_ok : rates0.all (Section.Common.valid 5 40 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl

private def ledger0 : Section.Ledger 5 40 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

private def extendPacket0 := widen 9 1 0

private def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0x610073, 0x1200ac], 7, ![
    ⟨extendPacket0 0x16400f1, extendPacket0 0x40485661⟩,
    ⟨extendPacket0 0x1880164, extendPacket0 0x44804048⟩,
    ⟨extendPacket0 0x120012, extendPacket0 0x66626662⟩,
    ⟨extendPacket0 0xa10050, extendPacket0 0x56450024⟩,
    ⟨extendPacket0 0x6000e0, extendPacket0 0x300330⟩,
    ⟨extendPacket0 0x800188, extendPacket0 0x3004480⟩,
    ⟨extendPacket0 0x1000100, extendPacket0 0x38003800⟩], [
    ⟨16, [
      ⟨extendPacket0 0xec0012, extendPacket0 0x30004, extendPacket0 0x4c84242⟩,
      ⟨extendPacket0 0x104001d, extendPacket0 0x110023, extendPacket0 0x784209⟩,
      ⟨extendPacket0 0x9e000f, extendPacket0 0x170027, extendPacket0 0x4092004b⟩,
      ⟨extendPacket0 0x920012, extendPacket0 0x240004, extendPacket0 0x44220000⟩], [
      ⟨0, 1, extendPacket0 0x44080690⟩,
      ⟨0, 2, extendPacket0 0x3242d3⟩,
      ⟨0, 4, extendPacket0 0x4b0000⟩,
      ⟨0, 5, extendPacket0 0x224⟩,
      ⟨1, 2, extendPacket0 0x4fa004b⟩,
      ⟨1, 4, extendPacket0 0x40b90000⟩,
      ⟨1, 5, extendPacket0 0x44084443⟩,
      ⟨2, 4, extendPacket0 0x320000⟩,
      ⟨2, 5, extendPacket0 0x320037⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1200e3, extendPacket0 0x40005, extendPacket0 0x42423003⟩,
      ⟨extendPacket0 0x4d0042, extendPacket0 0xb000c, extendPacket0 0x42096006⟩,
      ⟨extendPacket0 0x5f004d, extendPacket0 0xf002b, extendPacket0 0x4b5005⟩], [
      ⟨0, 1, extendPacket0 0x44431cb5⟩,
      ⟨0, 2, extendPacket0 0x470b70bf⟩,
      ⟨0, 3, extendPacket0 0x40c0187d⟩,
      ⟨0, 5, extendPacket0 0x187d⟩,
      ⟨1, 2, extendPacket0 0x3030000⟩,
      ⟨1, 3, extendPacket0 0x37⟩,
      ⟨1, 5, extendPacket0 0x4443⟩,
      ⟨2, 3, extendPacket0 0x303287e⟩,
      ⟨3, 5, extendPacket0 0x37⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x720011, extendPacket0 0x140011, extendPacket0 0x42421441⟩,
      ⟨extendPacket0 0x2d00ec, extendPacket0 0x1b0022, extendPacket0 0x420904c8⟩,
      ⟨extendPacket0 0x3f005f, extendPacket0 0x1f002f, extendPacket0 0x4b1089⟩], [
      ⟨0, 1, extendPacket0 0x444358bd⟩,
      ⟨0, 2, extendPacket0 0x470b1cc9⟩,
      ⟨0, 3, extendPacket0 0x40c01cc9⟩,
      ⟨0, 4, extendPacket0 0x1cc9⟩,
      ⟨0, 5, extendPacket0 0x58bd⟩,
      ⟨1, 2, extendPacket0 0x303007c⟩,
      ⟨1, 3, extendPacket0 0x4b⟩,
      ⟨1, 5, extendPacket0 0x4443⟩,
      ⟨2, 3, extendPacket0 0x3030000⟩,
      ⟨2, 5, extendPacket0 0x4b4⟩,
      ⟨3, 5, extendPacket0 0x483⟩]⟩]⟩

private theorem packet0_ok : packet0.valid 5 40 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 40 ledger0.rates packet0 = true)

private def block0 : Section.Block 5 40 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩

private theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true

private def extendPacket1 := widen 9 0 0

private def packet1 : Section.Packet :=
  ⟨0, masks 9 0 [0x51, 0x22], 7, ![
    ⟨extendPacket1 0x104, extendPacket1 0x4078⟩,
    ⟨extendPacket1 0x188, extendPacket1 0x4480⟩,
    ⟨extendPacket1 0x91, extendPacket1 0x5651⟩,
    ⟨extendPacket1 0x72, extendPacket1 0x6652⟩,
    ⟨extendPacket1 0x50, extendPacket1 0x24⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x300⟩,
    ⟨extendPacket1 0x100, extendPacket1 0x3800⟩], [
    ⟨16, [
      ⟨extendPacket1 0x104, extendPacket1 0x1, extendPacket1 0x78⟩,
      ⟨extendPacket1 0x8c, extendPacket1 0x3, extendPacket1 0x4c8⟩,
      ⟨extendPacket1 0x91, extendPacket1 0x4, extendPacket1 0x4411⟩,
      ⟨extendPacket1 0x1d, extendPacket1 0x7, extendPacket1 0x40a1⟩], [
      ⟨0, 1, extendPacket1 0x446f⟩,
      ⟨0, 2, extendPacket1 0x37⟩,
      ⟨1, 2, extendPacket1 0x483⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x72, extendPacket1 0x8, extendPacket1 0x2442⟩,
      ⟨extendPacket1 0xe3, extendPacket1 0xc, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x6f, extendPacket1 0xf, extendPacket1 0x1441⟩], [
      ⟨0, 1, extendPacket1 0x4443⟩,
      ⟨0, 2, extendPacket1 0x58c1⟩,
      ⟨1, 2, extendPacket1 0x5c09⟩,
      ⟨2, 3, extendPacket1 0x2802⟩]⟩]⟩

private theorem packet1_ok : packet1.valid 5 40 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 40 ledger0.rates packet1 = true)

private def block1 : Section.Block 5 40 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩

private theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true

private def extendPacket2 := widen 9 0 0

private def packet2 : Section.Packet :=
  ⟨0, masks 9 0 [0x73], 8, ![
    ⟨extendPacket2 0xf1, extendPacket2 0x5661⟩,
    ⟨extendPacket2 0x164, extendPacket2 0x4048⟩,
    ⟨extendPacket2 0x188, extendPacket2 0x4480⟩,
    ⟨extendPacket2 0x12, extendPacket2 0x6662⟩,
    ⟨extendPacket2 0x50, extendPacket2 0x24⟩,
    ⟨extendPacket2 0x60, extendPacket2 0x30⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x300⟩,
    ⟨extendPacket2 0x100, extendPacket2 0x3800⟩], [
    ⟨16, [
      ⟨extendPacket2 0xec, extendPacket2 0x6, extendPacket2 0x4c8⟩,
      ⟨extendPacket2 0x1d, extendPacket2 0x7, extendPacket2 0x40a1⟩,
      ⟨extendPacket2 0x12, extendPacket2 0x8, extendPacket2 0x4422⟩,
      ⟨extendPacket2 0xf, extendPacket2 0xf, extendPacket2 0x4b⟩], [
      ⟨0, 1, extendPacket2 0x7c⟩,
      ⟨0, 2, extendPacket2 0x4c8⟩,
      ⟨0, 3, extendPacket2 0x443f⟩,
      ⟨1, 2, extendPacket2 0x4443⟩,
      ⟨1, 3, extendPacket2 0x4b⟩,
      ⟨2, 3, extendPacket2 0x37⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x104, extendPacket2 0x22, extendPacket2 0x78⟩,
      ⟨extendPacket2 0x7d, extendPacket2 0x27, extendPacket2 0x4209⟩,
      ⟨extendPacket2 0x72, extendPacket2 0x28, extendPacket2 0x4242⟩,
      ⟨extendPacket2 0x83, extendPacket2 0x29, extendPacket2 0x33⟩], [
      ⟨0, 1, extendPacket2 0x7cb⟩,
      ⟨0, 2, extendPacket2 0x303⟩,
      ⟨0, 3, extendPacket2 0x43c3⟩,
      ⟨0, 5, extendPacket2 0x7c⟩,
      ⟨1, 2, extendPacket2 0x4408⟩,
      ⟨1, 5, extendPacket2 0x37⟩,
      ⟨3, 5, extendPacket2 0x7c⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1e8, extendPacket2 0x24, extendPacket2 0x4b0⟩,
      ⟨extendPacket2 0x8c, extendPacket2 0x26, extendPacket2 0x78⟩,
      ⟨extendPacket2 0x3f, extendPacket2 0x3f, extendPacket2 0x1089⟩,
      ⟨extendPacket2 0x71, extendPacket2 0x41, extendPacket2 0x1441⟩], [
      ⟨0, 1, extendPacket2 0x58bd⟩,
      ⟨0, 2, extendPacket2 0x58bd⟩,
      ⟨0, 3, extendPacket2 0x1cc9⟩,
      ⟨0, 4, extendPacket2 0x1cc9⟩,
      ⟨0, 5, extendPacket2 0x1cc9⟩,
      ⟨0, 6, extendPacket2 0x1cc9⟩,
      ⟨1, 2, extendPacket2 0x40c0⟩,
      ⟨1, 3, extendPacket2 0x7c⟩,
      ⟨1, 4, extendPacket2 0x4b⟩,
      ⟨1, 5, extendPacket2 0x37⟩,
      ⟨2, 3, extendPacket2 0x4b4⟩,
      ⟨2, 4, extendPacket2 0x483⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xe3, extendPacket2 0x9, extendPacket2 0x3003⟩,
      ⟨extendPacket2 0x4d, extendPacket2 0x17, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x42, extendPacket2 0x18, extendPacket2 0x6006⟩], [
      ⟨0, 1, extendPacket2 0x1cb5⟩,
      ⟨0, 2, extendPacket2 0x187d⟩,
      ⟨0, 3, extendPacket2 0x70bf⟩,
      ⟨0, 4, extendPacket2 0x187d⟩,
      ⟨1, 2, extendPacket2 0x4443⟩,
      ⟨1, 4, extendPacket2 0x37⟩,
      ⟨2, 4, extendPacket2 0x37⟩,
      ⟨3, 4, extendPacket2 0x287e⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x5f, extendPacket2 0x1f, extendPacket2 0x1441⟩,
      ⟨extendPacket2 0x91, extendPacket2 0x21, extendPacket2 0x1441⟩], [
      ⟨0, 1, extendPacket2 0x58c1⟩,
      ⟨0, 2, extendPacket2 0x5c09⟩,
      ⟨0, 3, extendPacket2 0x1cc9⟩,
      ⟨0, 4, extendPacket2 0x1cc9⟩,
      ⟨0, 5, extendPacket2 0x1cc9⟩,
      ⟨1, 2, extendPacket2 0x4443⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x9e, extendPacket2 0x2e, extendPacket2 0x208a⟩,
      ⟨extendPacket2 0x6f, extendPacket2 0x2f, extendPacket2 0x208a⟩], [
      ⟨0, 1, extendPacket2 0x4408⟩,
      ⟨0, 2, extendPacket2 0x40c0⟩,
      ⟨0, 3, extendPacket2 0x2802⟩,
      ⟨1, 2, extendPacket2 0x4443⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2d, extendPacket2 0x37, extendPacket2 0x4224⟩,
      ⟨extendPacket2 0x22, extendPacket2 0x38, extendPacket2 0x4224⟩], [
      ⟨0, 1, extendPacket2 0x780⟩,
      ⟨0, 2, extendPacket2 0x348⟩,
      ⟨0, 3, extendPacket2 0x4388⟩,
      ⟨0, 4, extendPacket2 0x7c⟩,
      ⟨1, 2, extendPacket2 0x4443⟩,
      ⟨1, 4, extendPacket2 0x37⟩,
      ⟨2, 4, extendPacket2 0x37⟩,
      ⟨3, 4, extendPacket2 0x7c⟩]⟩]⟩

private theorem packet2_ok : packet2.valid 5 40 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 40 ledger0.rates packet2 = true)

private def block2 : Section.Block 5 40 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩

private theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true

private def packets : List (Section.Scores.Priced 5 40) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩, ⟨block2, ⟨paid2⟩⟩]

private def signedGate := Section.Scores.guard packets

private theorem signedGate_ok : Pivot.Spaces.Safe 5 40 signedGate :=
  Section.Scores.safe patterns5 packets

private def route := Pivot.Spaces.alternate blockGate signedGate

private theorem route_ok : Pivot.Spaces.Safe 5 40 route :=
  Pivot.Spaces.Safe.alternate blockGate_ok signedGate_ok

private def tickets : Array (Pivot.Ticket 5 40) := #[]

private def prices := Pivot.Spaces.alternate route (Pivot.paidMask tickets)

private def guard := prices

private theorem guard_ok : Pivot.Spaces.Safe 5 40 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns5 tickets)

end Representatives

open GraphCutSpan.Fixed

private def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0], [(6, 5), (5, 6), (6, 5), (1, 0), (0, 1), (1, 0)]⟩,
  ⟨[2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(6, 5), (5, 6), (6, 5), (1, 3), (1, 2), (0, 3), (0, 2)]⟩,
  ⟨[0, 2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[0, 1, 0, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3, 0, 1], [(8, 7), (8, 3), (6, 5), (5, 6), (6, 5), (2, 3), (2, 0), (1, 3), (1, 2), (1, 0), (2, 1), (0, 2)]⟩,
  ⟨[1, 0, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3, 0, 1], [(8, 7), (8, 3), (2, 3), (2, 1), (1, 3), (1, 2), (1, 0), (2, 1), (0, 3)]⟩,
  ⟨[3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(8, 7), (8, 6), (8, 5), (8, 1), (8, 0), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2)]⟩,
  ⟨[1, 3, 1, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3, 1], [(8, 6), (8, 5), (8, 2), (3, 0), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 2), (1, 0), (2, 1), (0, 3)]⟩]

private theorem verified : symmetries.all (Symmetry.Action.valid 40) = true :=
  by kernel_check_true

private def guard := Symmetry.guard symmetries Representatives.guard

private theorem guard_ok : Pivot.Spaces.Safe 5 40 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

private def scheme1 : Scheme 5 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr1 : ℕ → ℕ := fun _ => 0

private def scheme3 : Scheme 5 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr3 : ℕ → ℕ := fun j => match j with
      | 7 => 65552
      | _ => 0

private def scheme5 : Scheme 5 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr5 : ℕ → ℕ := fun _ => 0

private def scheme9 : Scheme 5 := ⟨[9], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr9 : ℕ → ℕ := fun _ => 0

private def scheme12 : Scheme 5 := ⟨[12], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr12 : ℕ → ℕ := fun _ => 0

private def scheme16 : Scheme 10 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr16 : ℕ → ℕ := fun j => readGuide #[0x80120000801100008010000000300000003300008013] (j % 6)

private def scheme17 : Scheme 10 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr17 : ℕ → ℕ := fun _ => 0

private def scheme19 : Scheme 10 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr19 : ℕ → ℕ := fun j => match j with
      | 199 => 1
      | _ => 0

private def scheme23 : Scheme 10 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr23 : ℕ → ℕ := fun _ => 0

private def scheme25 : Scheme 10 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr25 : ℕ → ℕ := fun j => readGuide #[0x6100000080000000810000004000000020000000000000000000000000000000410000002100000060] (j % 11)

private def scheme29 : Scheme 10 := ⟨[4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr29 : ℕ → ℕ := fun _ => 0

private def scheme30 : Scheme 10 := ⟨[5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr30 : ℕ → ℕ := fun _ => 0

private def scheme37 : Scheme 10 := ⟨[1, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr37 : ℕ → ℕ := fun _ => 0

private def scheme48 : Scheme 10 := ⟨[3, 12], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩]⟩
private def addr48 : ℕ → ℕ := fun j => readGuide #[0x14000000a100000000000000000000000000000000000000100000000000000000000000a70000000000000000000000e0000000a00000001500000000000000c000000000000000000000000000000011000000a6] (j % 26)

private def scheme51 : Scheme 15 := ⟨[1, 2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[2], [(0, 10), (1, 11), (2, 12), (3, 13), (4, 14), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 2], [(10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[1, 2], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 1, 2], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩]⟩
private def addr51 : ℕ → ℕ := fun _ => 0

private def scheme52 : Scheme 15 := ⟨[1, 2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[2], [(0, 10), (1, 11), (2, 12), (3, 13), (4, 14), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 2], [(10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[1, 2], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 1, 2], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩]⟩
private def addr52 : ℕ → ℕ := fun _ => 0

private def scheme53 : Scheme 15 := ⟨[1, 4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[2], [(0, 10), (1, 11), (2, 12), (3, 13), (4, 14), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 2], [(10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[1, 2], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 1, 2], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩]⟩
private def addr53 : ℕ → ℕ := fun _ => 0

private def scheme59 : Scheme 15 := ⟨[3, 5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[2], [(0, 10), (1, 11), (2, 12), (3, 13), (4, 14), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 2], [(10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[1, 2], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 1, 2], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩]⟩
private def addr59 : ℕ → ℕ := fun _ => 0

private def scheme60 : Scheme 15 := ⟨[3, 4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[0, 1], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4)]⟩,
  ⟨[2], [(0, 10), (1, 11), (2, 12), (3, 13), (4, 14), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 2], [(10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[1, 2], [(0, 5), (1, 6), (2, 7), (3, 8), (4, 9), (5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩,
  ⟨[0, 1, 2], [(5, 0), (6, 1), (7, 2), (8, 3), (9, 4), (10, 0), (11, 1), (12, 2), (13, 3), (14, 4)]⟩]⟩
private def addr60 : ℕ → ℕ := fun _ => 0

private def six60 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 4, 0, 0, 8, 8, 0, 16, 16, 16, 0], ![true, true, false, false, true, true, false, false, true, true, false, false, true, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
private def ps60 : List LocalDoubleCut.Six.Pivot := [(4, 5), (0, 4), (5, 7), (5, 13), (4, 8), (0, 9), (0, 5)]
private def entry60 : Sparse.Entry 15 := ⟨scheme60, [0, 1, 2], addr60⟩
private def six59 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨1, ![0, 0, 1, 0, 2, 4, 0, 0, 8, 8, 0, 16, 16, 16, 0], ![true, true, false, true, false, false, true, true, false, false, true, false, true, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]]⟩
private def ps59 : List LocalDoubleCut.Six.Pivot := [(0, 4), (2, 3), (7, 12), (0, 5), (0, 14), (3, 13), (2, 7), (12, 14), (0, 13), (0, 8), (0, 9), (0, 2)]
private def entry59 : Sparse.Entry 15 := ⟨scheme59, [0, 1, 4], addr59⟩
private def six53 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨2, ![0, 0, 1, 0, 2, 4, 0, 0, 8, 8, 0, 16, 16, 16, 0], ![false, true, true, false, false, true, true, false, false, true, true, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]]⟩
private def ps53 : List LocalDoubleCut.Six.Pivot := [(4, 5), (10, 13), (5, 7), (5, 6), (2, 3), (13, 14), (9, 13), (1, 4), (0, 5), (5, 14), (5, 9), (1, 14)]
private def entry53 : Sparse.Entry 15 := ⟨scheme53, [0, 1], addr53⟩
private def six52 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨4, ![0, 0, 1, 0, 2, 4, 0, 0, 8, 8, 0, 16, 16, 16, 0], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]]⟩
private def ps52 : List LocalDoubleCut.Six.Pivot := [(4, 5), (4, 8), (4, 11), (3, 5), (5, 9), (4, 10), (5, 12), (12, 14), (5, 6)]
private def entry52 : Sparse.Entry 15 := ⟨scheme52, [0], addr52⟩
private def six51 : LocalDoubleCut.OneExtra.Table 5 15 := ⟨8, ![0, 0, 1, 0, 2, 4, 0, 0, 8, 8, 0, 16, 16, 16, 0], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]]⟩
private def ps51 : List LocalDoubleCut.Six.Pivot := [(4, 8), (5, 9), (3, 7), (6, 10), (8, 11), (4, 11), (2, 11), (11, 14), (5, 14), (2, 14)]
private def entry51 : Sparse.Entry 15 := ⟨scheme51, [0], addr51⟩
private def frames3 : List (LocalDoubleCut.FiveFrame.Frame 3 5) := [
  ⟨![0, 4, 8], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0, 2], [2], [2], [0, 2], [1, 2], [0, 1, 2], [0, 1, 2], [1, 2]], ⟨![0, 0, 1, 2, 0, 6, 2, 8, 0, 0, 8, 26, 26, 26, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩, (2, 4)⟩]

private def entry3 : Sparse.Entry 5 := ⟨scheme3, [3], addr3⟩

private def frames16 : List (LocalDoubleCut.FiveFrame.Frame 2 10) := [
  ⟨![4, 8], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 1, 2, 0, 6, 2, 8, 0, 0, 8, 26, 26, 26, 10], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩, (2, 4)⟩,
  ⟨![3, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 1, 0, 2, 4, 0, 0, 8, 8, 0, 16, 16, 16, 0], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩, (2, 2)⟩,
  ⟨![4, 8], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 1, 2, 0, 6, 2, 8, 0, 0, 8, 26, 26, 26, 10], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩, (0, 4)⟩,
  ⟨![3, 11], ![[], [], [], [0], [0], [0], [0], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1], [1], [1]], ⟨![0, 0, 1, 0, 2, 4, 0, 16, 24, 24, 16, 0, 0, 0, 16], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩, (0, 3)⟩]

private def entry16 : Sparse.Entry 10 := ⟨scheme16, [0, 3], addr16⟩

private def frames19 : List (LocalDoubleCut.FiveFrame.Frame 2 10) := [
  ⟨![0, 11], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 1, 0, 2, 4, 0, 16, 24, 24, 16, 0, 0, 0, 16], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩, (4, 3)⟩,
  ⟨![0, 8], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 1, 0, 2, 4, 0, 8, 0, 0, 8, 24, 24, 24, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩, (11, 3)⟩,
  ⟨![0, 13], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 1, 0, 2, 4, 0, 16, 24, 24, 16, 0, 0, 0, 16], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩, (2, 2)⟩,
  ⟨![0, 14], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 1, 0, 2, 4, 0, 0, 8, 8, 0, 16, 16, 16, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩, (4, 4)⟩]

private def entry19 : Sparse.Entry 10 := ⟨scheme19, [3, 0], addr19⟩

private def frames25 : List (LocalDoubleCut.FiveFrame.Frame 2 10) := [
  ⟨![0, 4], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 1, 2, 0, 6, 2, 0, 8, 8, 0, 18, 18, 18, 2], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩, (5, 4)⟩,
  ⟨![0, 11], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 1, 16, 18, 20, 16, 0, 8, 8, 0, 0, 0, 0, 16], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩, (2, 2)⟩,
  ⟨![0, 4], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 1, 2, 0, 6, 2, 0, 8, 8, 0, 18, 18, 18, 2], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩, (8, 3)⟩]

private def entry25 : Sparse.Entry 10 := ⟨scheme25, [3, 0], addr25⟩

private def frames48 : List (LocalDoubleCut.FiveFrame.Frame 2 10) := [
  ⟨![0, 4], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [], [0], [0], []], ⟨![0, 0, 1, 2, 0, 6, 2, 2, 10, 10, 2, 16, 16, 16, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩, (2, 4)⟩,
  ⟨![0, 5], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [], [0], [0], []], ⟨![0, 0, 1, 4, 6, 0, 4, 4, 12, 12, 4, 16, 16, 16, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩, (8, 3)⟩,
  ⟨![0, 3], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1], [], [0], [0], []], ⟨![0, 0, 1, 0, 2, 4, 0, 0, 8, 8, 0, 16, 16, 16, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩, (2, 2)⟩,
  ⟨![3, 8], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [0], [1], [1], [0], [], [0, 1], [0, 1], []], ⟨![8, 8, 1, 0, 10, 12, 0, 0, 0, 0, 0, 16, 24, 24, 0], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩, (12, 4)⟩,
  ⟨![4, 7], ![[0, 1], [0, 1], [], [1], [0], [0], [1], [1], [0], [0], [1], [], [0, 1], [0, 1], []], ⟨![2, 2, 1, 0, 0, 6, 0, 0, 10, 10, 0, 16, 18, 18, 0], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩, (12, 4)⟩,
  ⟨![0, 4], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [], [0], [0], []], ⟨![0, 0, 1, 2, 0, 6, 2, 2, 10, 10, 2, 16, 16, 16, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩, (7, 4)⟩]

private def entry48 : Sparse.Entry 10 := ⟨scheme48, [3, 1, 2], addr48⟩

private theorem ok60 :
    LocalDoubleCut.Six.test grid5.rotate 40 six60 ps60 entry60
      (pool.extend plan 60) guard 60 = true := by
  apply LocalDoubleCut.Six.test_of_stacked
  kernel_check_true

private theorem resolved60 : Star.Resolved 5 40 (pool.extend plan 60) guard 60 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six60 ps60
    entry60 (pool.extend plan 60) guard 60 ok60

private theorem ok59 :
    LocalDoubleCut.Six.test grid5.rotate 40 six59 ps59 entry59
      (pool.extend plan 59) guard 59 = true := by
  apply LocalDoubleCut.Six.test_of_stacked
  kernel_check_true

private theorem resolved59 : Star.Resolved 5 40 (pool.extend plan 59) guard 59 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six59 ps59
    entry59 (pool.extend plan 59) guard 59 ok59

private theorem ok53 :
    LocalDoubleCut.Six.test grid5.rotate 40 six53 ps53 entry53
      (pool.extend plan 53) guard 53 = true := by
  apply LocalDoubleCut.Six.test_of_stacked
  kernel_check_true

private theorem resolved53 : Star.Resolved 5 40 (pool.extend plan 53) guard 53 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six53 ps53
    entry53 (pool.extend plan 53) guard 53 ok53

private theorem ok52 :
    LocalDoubleCut.Six.test grid5.rotate 40 six52 ps52 entry52
      (pool.extend plan 52) guard 52 = true := by
  apply LocalDoubleCut.Six.test_of_stacked
  kernel_check_true

private theorem resolved52 : Star.Resolved 5 40 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six52 ps52
    entry52 (pool.extend plan 52) guard 52 ok52

private theorem ok51 :
    LocalDoubleCut.Six.test grid5.rotate 40 six51 ps51 entry51
      (pool.extend plan 51) guard 51 = true := by
  apply LocalDoubleCut.Six.test_of_stacked
  kernel_check_true

private theorem resolved51 : Star.Resolved 5 40 (pool.extend plan 51) guard 51 :=
  LocalDoubleCut.Six.resolved (rot:=grid5.rotate) layout5.rotate patterns5 six51 ps51
    entry51 (pool.extend plan 51) guard 51 ok51

private theorem ok3 :
    LocalDoubleCut.FiveFrame.test grid5.rotate 40 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by kernel_check_true

private theorem resolved3 : Star.Resolved 5 40 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.FiveFrame.resolved (rot:=grid5.rotate) layout5.rotate patterns5
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

private theorem shared16 :
    (LocalDoubleCut.FiveFrame.test grid5.rotate 40 frames16 entry16
      (pool.extend plan 16) guard 16 &&
    (LocalDoubleCut.FiveFrame.test grid5.rotate 40 frames19 entry19
      (pool.extend plan 19) guard 19 &&
    LocalDoubleCut.FiveFrame.test grid5.rotate 40 frames25 entry25
      (pool.extend plan 25) guard 25)) = true := by kernel_check_true

private theorem ok16 :
    LocalDoubleCut.FiveFrame.test grid5.rotate 40 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by exact (Bool.and_eq_true_iff.mp shared16).1

private theorem resolved16 : Star.Resolved 5 40 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.FiveFrame.resolved (rot:=grid5.rotate) layout5.rotate patterns5
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

private theorem ok19 :
    LocalDoubleCut.FiveFrame.test grid5.rotate 40 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared16).2).1

private theorem resolved19 : Star.Resolved 5 40 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.FiveFrame.resolved (rot:=grid5.rotate) layout5.rotate patterns5
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

private theorem ok25 :
    LocalDoubleCut.FiveFrame.test grid5.rotate 40 frames25 entry25
      (pool.extend plan 25) guard 25 = true := by exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared16).2).2

private theorem resolved25 : Star.Resolved 5 40 (pool.extend plan 25) guard 25 :=
  LocalDoubleCut.FiveFrame.resolved (rot:=grid5.rotate) layout5.rotate patterns5
    frames25 entry25 (pool.extend plan 25) guard 25 ok25

private theorem ok48 :
    LocalDoubleCut.FiveFrame.test grid5.rotate 40 frames48 entry48
      (pool.extend plan 48) guard 48 = true := by kernel_check_true

private theorem resolved48 : Star.Resolved 5 40 (pool.extend plan 48) guard 48 :=
  LocalDoubleCut.FiveFrame.resolved (rot:=grid5.rotate) layout5.rotate patterns5
    frames48 entry48 (pool.extend plan 48) guard 48 ok48

private def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [3], addr1⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [3], addr3⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [3], addr5⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [3], addr9⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [3], addr12⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 3], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [3], addr17⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [3, 0], addr19⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [3], addr23⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [3, 0], addr25⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [3], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [3], addr30⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [3], addr37⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [3, 1, 2], addr48⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0, 1], addr53⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [0, 1, 4], addr59⟩⟩
  | 60 => ⟨15, some ⟨scheme60, [0, 1, 2], addr60⟩⟩
  | _ => ⟨0, none⟩

private def hints : Guide := #[0x3]

private def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0], [(6, 5), (5, 6), (6, 5), (1, 0), (0, 1), (1, 0)]⟩
private theorem descent0_ok : descent0.valid 40 = true := by kernel_check_true

private def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(6, 5), (5, 6), (6, 5), (1, 3), (1, 2), (0, 3), (0, 2)]⟩
private theorem descent1_ok : descent1.valid 40 = true := by kernel_check_true

private def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1, 3, 1, 0, 2, 3, 0, 1, 0, 2, 1, 3, 1, 3], [(8, 6), (8, 5), (8, 2), (3, 2), (3, 1), (3, 0), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 2), (1, 0), (2, 1), (0, 2), (0, 1), (1, 0)]⟩
private theorem descent2_ok : descent2.valid 40 = true := by kernel_check_true

private def descent3 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1, 0, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3, 0, 1, 0], [(8, 7), (8, 3), (6, 5), (5, 6), (6, 5), (2, 1), (2, 0), (1, 3), (1, 2), (1, 0), (2, 1), (0, 3), (0, 1), (1, 0)]⟩
private theorem descent3_ok : descent3.valid 40 = true := by kernel_check_true

private theorem finished : Star.Tail (fun p =>
    (Star.test grid5.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 5 40 (pool.extend plan p) guard p) ∨ Star.Redirect 5 40 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=2) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=3) (by decide) (Or.inl (Or.inr resolved3))
      (Star.Tail.step (a:=4) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=5) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=6) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=7) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=8) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=9) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=10) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=11) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=12) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=14) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=15) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inr resolved16))
      (Star.Tail.step (a:=17) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=18) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inr resolved19))
      (Star.Tail.step (a:=20) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=21) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=22) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=23) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=24) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=25) (by decide) (Or.inl (Or.inr resolved25))
      (Star.Tail.step (a:=26) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=27) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=28) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=29) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=30) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=31) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=32) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=33) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=34) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=35) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=36) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=37) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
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
      (Star.Tail.step (a:=57) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=58) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=59) (by decide) (Or.inl (Or.inr resolved59))
      (Star.Tail.step (a:=60) (by decide) (Or.inl (Or.inr resolved60))
      (Star.Tail.step (a:=61) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=62) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=63) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=64) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=65) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=66) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem checked : PhysicalChartRanks.Checked (Archive.basis 5 40) :=
  Star.checked_of_descent (Archive.dims5 40 (by decide) (by decide))
    patterns5 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid5.rotate) layout5.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot5_40

namespace Levine.ChartWalshPrice.StarBatch5_521
open MiddleRankIndex
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def index : Verified 5 := Verified.ofList [
  Verified.single (r := 5) (k := 521) SignedPivot5_521.checked,
  Verified.single (r := 5) (k := 40) SignedPivot5_40.checked]

end Levine.ChartWalshPrice.StarBatch5_521
