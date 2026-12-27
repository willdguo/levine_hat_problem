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

namespace Levine.ChartWalshPrice.SignedPivot4_1758

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨48, [
  ⟨0x10000000100000001000000010000000100000001000000010000, 0x14000000180000001400000020000000180000001400000010000000140000001400000018000000140000000c00000018000000140000001000000014000000140000001c000000180000002000000018000000180000001400000014000000140000001c000000180000000c0000001800000018000000140000001400000018000000140000001400000020000000140000001800000010000000140000001800000014000000140000000c0000001400000018000000100000001400000018000000180000001800000020000000140000001c00000014000000140000001800000018000000180000000c000000140000001c00000014000000140000001c0000001c00000018000000180000001800000020000000140000001c0000001c0000001c00000018000000180000001800000008000000140000001c000000180000001c000000180000001400000014000000200000001400000018000000180000001c0000001800000014000000140000000c00000014000000180000001c0000001c000000140000001c000000180000002000000018000000180000001c0000001c000000140000001c00000018000000080000001800000018000000180000001c000000140000001800000014000000200000001800000014000000180000001c0000001400000018000000140000000c000000180000001400000014000000200000001000000014000000140000001000000010000000140000001400000010000000100000001400000014000000100000001000000014000000100000002000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001c000000200000001400000018000000140000001800000014000000180000001c000000080000001400000018000000140000001800000014000000180000001800000020000000140000001400000010000000180000001400000014000000180000000c0000001400000014000000100000001800000014000000140000001800000018000000180000001800000018000000180000001000000020000000180000001800000018000000180000001800000018000000100000000c000000180000001c0000001c00000018000000180000001c0000001400000020000000180000001c0000001c00000018000000180000001c00000014000000080000001c0000001c00000018000000200000001c0000001c00000018000000200000001c0000001c00000018000000200000001c0000001c00000018000000040000001c000000200000001c000000200000001c000000200000001c000000200000001c000000200000001c000000200000001c000000200000001c00000000⟩,
  ⟨0x100010001000100010001000100010001000100010001000100010001, 0x30000000300000003000000040000000380000002800000028000000280000003000000030000000300000001800000038000000280000002800000028000000300000003800000038000000400000003800000030000000300000002800000030000000380000003800000018000000380000003000000030000000280000003800000028000000300000004000000030000000300000002800000028000000380000002800000030000000180000003000000030000000280000002800000038000000300000003800000040000000300000003800000030000000280000003800000030000000380000001800000030000000380000003000000028000000400000003800000038000000300000003800000040000000300000003800000040000000380000003800000030000000380000001000000030000000380000003800000038000000380000002800000030000000400000003000000030000000380000003800000038000000280000003000000018000000300000003000000040000000380000003000000038000000380000004000000038000000300000004000000038000000300000003800000038000000100000003800000030000000380000003800000030000000300000003000000040000000380000002800000038000000380000003000000030000000300000001800000038000000280000003000000040000000280000002800000030000000200000002800000028000000300000002000000028000000280000003000000020000000280000002800000028000000400000002800000020000000280000002000000028000000200000002800000020000000280000002000000028000000200000002800000020000000400000004000000030000000300000003000000030000000300000003000000040000000100000003000000030000000300000003000000030000000300000003800000040000000300000002800000028000000300000003000000028000000380000001800000030000000280000002800000030000000300000002800000038000000300000003800000030000000380000003000000028000000400000003800000030000000380000003000000038000000300000002800000018000000380000003800000040000000300000003800000038000000300000004000000038000000380000004000000030000000380000003800000030000000100000004000000038000000380000004000000040000000380000003800000040000000400000003800000038000000400000004000000038000000380000000800000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000000⟩,
  ⟨0x100050001000500010001000100010001000100010001000100050001, 0x50000000500000005000000070000000600000005000000040000000500000005000000060000000500000003000000060000000400000004000000040000000500000006000000060000000700000006000000060000000500000005000000050000000700000006000000030000000600000005000000050000000400000006000000040000000500000007000000050000000600000004000000050000000600000005000000050000000300000005000000050000000400000004000000060000000500000006000000070000000500000007000000050000000500000006000000060000000600000003000000050000000600000005000000040000000700000007000000060000000600000006000000070000000500000006000000070000000600000006000000050000000600000002000000050000000700000006000000070000000600000005000000050000000700000005000000050000000600000006000000060000000400000005000000030000000500000006000000070000000700000005000000070000000600000007000000060000000500000007000000060000000500000006000000060000000200000006000000060000000600000007000000050000000600000005000000070000000600000004000000060000000600000005000000050000000500000003000000060000000500000005800000080000000480000005000000058000000400000004800000050000000580000004000000048000000500000005800000030000000480000005000000048000000800000004800000040000000480000004000000048000000400000004800000040000000480000004000000048000000400000004800000040000000700000007000000050000000500000005000000060000000500000006000000070000000200000005000000060000000500000005000000050000000500000006000000070000000500000004000000040000000600000005000000050000000600000003000000050000000500000004000000050000000500000004000000060000000600000006000000060000000600000005000000040000000700000006000000050000000600000005000000060000000600000004000000030000000600000007000000070000000600000006000000060000000500000007000000060000000600000007000000050000000600000007000000050000000200000007000000070000000600000008000000070000000600000006000000070000000700000006000000060000000700000007000000070000000600000001000000070000000800000007000000080000000700000007000000070000000700000007000000070000000700000007000000070000000800000007000000000⟩]⟩

private def pool : Star.Pool := ⟨[
  ]⟩

private theorem valid : fastValid 4 1758 plan = true := by kernel_check_true
private theorem star_ok : pool.fast 4 1758 = true := by kernel_check_true

namespace Representatives

open LocalDoubleCut.Polar.Batch

private def fill := widen 8 0 0

private def blocks := masks 8 0 [
  ]

private def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x31, fill 0x5501⟩,
  ⟨fill 0x72, fill 0x7802⟩,
  ⟨fill 0xa4, fill 0x1e08⟩], [
  ⟨0, 1, fill 0x1ca8⟩,
  ⟨0, 2, fill 0x58f2⟩,
  ⟨1, 2, fill 0x5481⟩]⟩

private theorem noGraph : casesByBlock.test 4 1758 0 blocks = true := by kernel_check_true

private def guard (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

private theorem guard_ok : Pivot.Spaces.Safe 4 1758 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph

end Representatives

open GraphCutSpan.Fixed

private def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩]

private theorem verified : symmetries.all (Symmetry.Action.valid 1758) = true :=
  by kernel_check_true

private def guard := Symmetry.guard symmetries Representatives.guard

private theorem guard_ok : Pivot.Spaces.Safe 4 1758 guard :=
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

private def scheme4 : Scheme 4 := ⟨[4], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr4 : ℕ → ℕ := fun _ => 0

private def scheme5 : Scheme 4 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr5 : ℕ → ℕ := fun _ => 0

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

private def scheme17 : Scheme 8 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr17 : ℕ → ℕ := fun _ => 0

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

private def scheme21 : Scheme 8 := ⟨[2, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr21 : ℕ → ℕ := fun _ => 0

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

private def five57 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 6, 12, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![true, true, false, false, true, true, false, true, false, false, true, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry57 : Sparse.Entry 12 := ⟨scheme57, [0], addr57⟩
private def five56 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 6, 12, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![true, false, true, true, false, true, false, true, false, true, false, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry56 : Sparse.Entry 12 := ⟨scheme56, [0], addr56⟩
private def five55 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 6, 12, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![true, false, true, false, true, false, true, false, true, false, true, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry55 : Sparse.Entry 12 := ⟨scheme55, [0], addr55⟩
private def five53 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 1, 0, 6, 12, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![false, true, true, false, false, true, true, false, false, true, true, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry53 : Sparse.Entry 12 := ⟨scheme53, [0], addr53⟩
private def five52 : LocalDoubleCut.Five.Table 12 := ⟨4, ![0, 0, 1, 0, 6, 12, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry52 : Sparse.Entry 12 := ⟨scheme52, [0], addr52⟩
private def five51 : LocalDoubleCut.Five.Table 12 := ⟨8, ![0, 0, 1, 0, 6, 12, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry51 : Sparse.Entry 12 := ⟨scheme51, [0], addr51⟩
private def frames30 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 9], ![[0], [0, 1], [1], [0], [], [1], [0, 1], [0], [], [1], [0, 1], [], [0], [0, 1], [1]], ⟨![0, 12, 13, 0, 6, 0, 14, 0, 0, 0, 0, 4, 4, 4, 4], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 7], ![[1], [0], [0, 1], [1], [], [0, 1], [0], [1], [], [0, 1], [0], [], [1], [0], [0, 1]], ⟨![0, 0, 1, 0, 6, 12, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry30 : Sparse.Entry 8 := ⟨scheme30, [0], addr30⟩

private def frames29 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![5, 8], ![[1], [0], [0, 1], [], [1], [0], [0, 1], [], [1], [0], [0, 1], [], [1], [0], [0, 1]], ⟨![0, 12, 13, 0, 6, 0, 14, 0, 0, 0, 0, 4, 4, 4, 4], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 4], ![[1], [0], [0, 1], [], [1], [0], [0, 1], [], [1], [0], [0, 1], [], [1], [0], [0, 1]], ⟨![6, 0, 7, 0, 0, 12, 4, 0, 6, 12, 10, 4, 2, 8, 14], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry29 : Sparse.Entry 8 := ⟨scheme29, [0], addr29⟩

private def frames25 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 7], ![[1], [1], [], [0], [0, 1], [0, 1], [0], [1], [], [], [1], [0, 1], [0], [0], [0, 1]], ⟨![0, 0, 1, 0, 6, 12, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 3], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [0], [], [], [0], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 1, 0, 6, 12, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry25 : Sparse.Entry 8 := ⟨scheme25, [0], addr25⟩

private def frames24 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 8], ![[1], [], [1], [0], [0, 1], [0], [0, 1], [], [1], [], [1], [0], [0, 1], [0], [0, 1]], ⟨![0, 0, 1, 0, 6, 12, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 11], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [], [0], [], [0], [1], [0, 1], [1], [0, 1]], ⟨![1, 0, 0, 4, 3, 8, 7, 0, 1, 12, 13, 0, 1, 12, 13], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry24 : Sparse.Entry 8 := ⟨scheme24, [0], addr24⟩

private def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 3], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 1, 0, 6, 12, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 4], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 1, 0, 6, 0, 11, 5, 0, 0, 13, 13, 2, 2, 15, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry23 : Sparse.Entry 8 := ⟨scheme23, [1], addr23⟩

private def frames21 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 7], ![[0], [], [0], [0], [], [0], [], [1], [0, 1], [1], [0, 1], [0, 1], [1], [0, 1], [1]], ⟨![0, 0, 1, 0, 6, 12, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 7], ![[0], [], [0], [0], [], [0], [], [1], [0, 1], [1], [0, 1], [0, 1], [1], [0, 1], [1]], ⟨![1, 0, 0, 1, 6, 13, 2, 0, 1, 12, 13, 5, 4, 9, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry21 : Sparse.Entry 8 := ⟨scheme21, [0], addr21⟩

private def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 1, 0, 6, 12, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 1, 0, 6, 12, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry19 : Sparse.Entry 8 := ⟨scheme19, [0], addr19⟩

private def frames18 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![6, 0, 7, 0, 0, 12, 4, 0, 6, 12, 10, 4, 2, 8, 14], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![6, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![2, 0, 3, 0, 4, 12, 0, 0, 2, 12, 14, 4, 6, 8, 10], ![⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩]

private def entry18 : Sparse.Entry 8 := ⟨scheme18, [0], addr18⟩

private def frames17 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![5, 7], ![[], [0], [0], [], [], [0], [0], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1]], ⟨![0, 12, 13, 0, 6, 0, 14, 0, 0, 0, 0, 4, 4, 4, 4], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 7], ![[], [0], [0], [], [], [0], [0], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 1, 0, 6, 12, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 7], ![[], [0], [0], [], [], [0], [0], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1]], ⟨![0, 1, 0, 0, 6, 13, 3, 0, 0, 13, 13, 4, 4, 9, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry17 : Sparse.Entry 8 := ⟨scheme17, [2], addr17⟩

private def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 1, 0, 6, 12, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 1, 6, 0, 10, 4, 0, 0, 12, 12, 2, 2, 14, 14], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry16 : Sparse.Entry 8 := ⟨scheme16, [0, 1], addr16⟩

private def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 2, 3], ![[0, 1], [0], [1], [2], [0, 1, 2], [0, 2], [1, 2], [], [0, 1], [0], [1], [2], [0, 1, 2], [0, 2], [1, 2]], ⟨![1, 0, 0, 0, 7, 12, 3, 0, 1, 12, 13, 4, 5, 8, 9], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry8 : Sparse.Entry 4 := ⟨scheme8, [], addr8⟩

private def frames5 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 2, 7], ![[0, 1], [0], [1], [0, 1], [], [1], [0], [2], [0, 1, 2], [0, 2], [1, 2], [0, 1, 2], [2], [1, 2], [0, 2]], ⟨![1, 0, 0, 1, 6, 13, 2, 0, 1, 12, 13, 5, 4, 9, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![3, 6, 7], ![[0], [1], [0, 1], [0], [], [0, 1], [1], [2], [0, 2], [1, 2], [0, 1, 2], [0, 2], [2], [0, 1, 2], [1, 2]], ⟨![0, 2, 3, 0, 6, 14, 0, 0, 0, 14, 14, 4, 4, 10, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry5 : Sparse.Entry 4 := ⟨scheme5, [0], addr5⟩

private def frames4 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 5, 7], ![[0, 1], [1], [0], [], [0, 1], [1], [0], [2], [0, 1, 2], [1, 2], [0, 2], [2], [0, 1, 2], [1, 2], [0, 2]], ⟨![13, 12, 0, 0, 11, 0, 3, 0, 13, 0, 13, 4, 9, 4, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 4, 7], ![[1], [0], [0, 1], [], [1], [0], [0, 1], [2], [1, 2], [0, 2], [0, 1, 2], [2], [1, 2], [0, 2], [0, 1, 2]], ⟨![6, 0, 7, 0, 0, 12, 4, 0, 6, 12, 10, 4, 2, 8, 14], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry4 : Sparse.Entry 4 := ⟨scheme4, [0], addr4⟩

private def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 3, 7], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [2], [0, 2], [0, 2], [2], [1, 2], [0, 1, 2], [0, 1, 2], [1, 2]], ⟨![0, 0, 1, 0, 6, 12, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 4, 7], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [2], [0, 2], [0, 2], [2], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 1, 6, 0, 10, 4, 0, 0, 12, 12, 2, 2, 14, 14], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![3, 4, 7], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [2], [0, 1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [1, 2], [0, 2]], ⟨![6, 6, 1, 0, 0, 10, 2, 0, 6, 10, 12, 4, 2, 14, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry3 : Sparse.Entry 4 := ⟨scheme3, [0], addr3⟩

private def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 3, 7], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], ⟨![1, 0, 0, 0, 7, 12, 3, 0, 1, 12, 13, 4, 5, 8, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 4, 7], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [2], [0, 2], [2], [0, 2], [0, 1, 2], [1, 2], [0, 1, 2], [1, 2]], ⟨![1, 0, 0, 7, 0, 11, 4, 0, 1, 12, 13, 3, 2, 15, 14], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![3, 4, 7], ![[0, 1], [], [0, 1], [0], [1], [0], [1], [2], [0, 1, 2], [2], [0, 1, 2], [0, 2], [1, 2], [0, 2], [1, 2]], ⟨![6, 0, 7, 0, 0, 12, 4, 0, 6, 12, 10, 4, 2, 8, 14], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry2 : Sparse.Entry 4 := ⟨scheme2, [0], addr2⟩

private def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 3, 7], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 0, 1, 0, 6, 12, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4, 7], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 1, 0, 6, 0, 11, 5, 0, 0, 13, 13, 2, 2, 15, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry1 : Sparse.Entry 4 := ⟨scheme1, [1], addr1⟩

private theorem shared57 :
    (LocalDoubleCut.Five.sparseTest grid4.rotate 1758 five57 entry57 (pool.extend plan 57) guard 57 &&
    (LocalDoubleCut.Five.sparseTest grid4.rotate 1758 five56 entry56 (pool.extend plan 56) guard 56 &&
    LocalDoubleCut.Five.sparseTest grid4.rotate 1758 five55 entry55 (pool.extend plan 55) guard 55)) = true := by kernel_check_true

private theorem ok57 :
    LocalDoubleCut.Five.test grid4.rotate 1758 five57 entry57 (pool.extend plan 57) guard 57 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp shared57).1

private theorem resolved57 : Star.Resolved 4 1758 (pool.extend plan 57) guard 57 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five57
    entry57 (pool.extend plan 57) guard 57 ok57

private theorem ok56 :
    LocalDoubleCut.Five.test grid4.rotate 1758 five56 entry56 (pool.extend plan 56) guard 56 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared57).2).1

private theorem resolved56 : Star.Resolved 4 1758 (pool.extend plan 56) guard 56 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five56
    entry56 (pool.extend plan 56) guard 56 ok56

private theorem ok55 :
    LocalDoubleCut.Five.test grid4.rotate 1758 five55 entry55 (pool.extend plan 55) guard 55 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared57).2).2

private theorem resolved55 : Star.Resolved 4 1758 (pool.extend plan 55) guard 55 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five55
    entry55 (pool.extend plan 55) guard 55 ok55

private theorem shared53 :
    (LocalDoubleCut.Five.sparseTest grid4.rotate 1758 five53 entry53 (pool.extend plan 53) guard 53 &&
    (LocalDoubleCut.Five.sparseTest grid4.rotate 1758 five52 entry52 (pool.extend plan 52) guard 52 &&
    LocalDoubleCut.Five.sparseTest grid4.rotate 1758 five51 entry51 (pool.extend plan 51) guard 51)) = true := by kernel_check_true

private theorem ok53 :
    LocalDoubleCut.Five.test grid4.rotate 1758 five53 entry53 (pool.extend plan 53) guard 53 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp shared53).1

private theorem resolved53 : Star.Resolved 4 1758 (pool.extend plan 53) guard 53 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five53
    entry53 (pool.extend plan 53) guard 53 ok53

private theorem ok52 :
    LocalDoubleCut.Five.test grid4.rotate 1758 five52 entry52 (pool.extend plan 52) guard 52 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared53).2).1

private theorem resolved52 : Star.Resolved 4 1758 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five52
    entry52 (pool.extend plan 52) guard 52 ok52

private theorem ok51 :
    LocalDoubleCut.Five.test grid4.rotate 1758 five51 entry51 (pool.extend plan 51) guard 51 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared53).2).2

private theorem resolved51 : Star.Resolved 4 1758 (pool.extend plan 51) guard 51 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five51
    entry51 (pool.extend plan 51) guard 51 ok51

private theorem shared30 :
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1758 frames30 entry30
      (pool.extend plan 30) guard 30 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1758 frames29 entry29
      (pool.extend plan 29) guard 29) = true := by kernel_check_true

private theorem ok30 :
    LocalDoubleCut.Contraction.test grid4.rotate 1758 frames30 entry30
      (pool.extend plan 30) guard 30 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared30).1

private theorem resolved30 : Star.Resolved 4 1758 (pool.extend plan 30) guard 30 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames30 entry30 (pool.extend plan 30) guard 30 ok30

private theorem ok29 :
    LocalDoubleCut.Contraction.test grid4.rotate 1758 frames29 entry29
      (pool.extend plan 29) guard 29 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared30).2

private theorem resolved29 : Star.Resolved 4 1758 (pool.extend plan 29) guard 29 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames29 entry29 (pool.extend plan 29) guard 29 ok29

private theorem shared25 :
    (((LocalDoubleCut.Contraction.stackedTest grid4.rotate 1758 frames25 entry25
      (pool.extend plan 25) guard 25 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1758 frames24 entry24
      (pool.extend plan 24) guard 24) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1758 frames23 entry23
      (pool.extend plan 23) guard 23 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1758 frames21 entry21
      (pool.extend plan 21) guard 21)) &&
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 1758 frames19 entry19
      (pool.extend plan 19) guard 19 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1758 frames18 entry18
      (pool.extend plan 18) guard 18) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1758 frames17 entry17
      (pool.extend plan 17) guard 17 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1758 frames16 entry16
      (pool.extend plan 16) guard 16))) = true := by kernel_check_true

private theorem ok25 :
    LocalDoubleCut.Contraction.test grid4.rotate 1758 frames25 entry25
      (pool.extend plan 25) guard 25 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).1).1

private theorem resolved25 : Star.Resolved 4 1758 (pool.extend plan 25) guard 25 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames25 entry25 (pool.extend plan 25) guard 25 ok25

private theorem ok24 :
    LocalDoubleCut.Contraction.test grid4.rotate 1758 frames24 entry24
      (pool.extend plan 24) guard 24 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).1).2

private theorem resolved24 : Star.Resolved 4 1758 (pool.extend plan 24) guard 24 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames24 entry24 (pool.extend plan 24) guard 24 ok24

private theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 1758 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).2).1

private theorem resolved23 : Star.Resolved 4 1758 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

private theorem ok21 :
    LocalDoubleCut.Contraction.test grid4.rotate 1758 frames21 entry21
      (pool.extend plan 21) guard 21 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).2).2

private theorem resolved21 : Star.Resolved 4 1758 (pool.extend plan 21) guard 21 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames21 entry21 (pool.extend plan 21) guard 21 ok21

private theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 1758 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).1).1

private theorem resolved19 : Star.Resolved 4 1758 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

private theorem ok18 :
    LocalDoubleCut.Contraction.test grid4.rotate 1758 frames18 entry18
      (pool.extend plan 18) guard 18 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).1).2

private theorem resolved18 : Star.Resolved 4 1758 (pool.extend plan 18) guard 18 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames18 entry18 (pool.extend plan 18) guard 18 ok18

private theorem ok17 :
    LocalDoubleCut.Contraction.test grid4.rotate 1758 frames17 entry17
      (pool.extend plan 17) guard 17 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).2).1

private theorem resolved17 : Star.Resolved 4 1758 (pool.extend plan 17) guard 17 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames17 entry17 (pool.extend plan 17) guard 17 ok17

private theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 1758 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).2).2

private theorem resolved16 : Star.Resolved 4 1758 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

private theorem shared8 :
    ((LocalDoubleCut.Contraction.sparseTest grid4.rotate 1758 frames8 entry8
      (pool.extend plan 8) guard 8 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1758 frames5 entry5
      (pool.extend plan 5) guard 5 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1758 frames4 entry4
      (pool.extend plan 4) guard 4)) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1758 frames3 entry3
      (pool.extend plan 3) guard 3 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1758 frames2 entry2
      (pool.extend plan 2) guard 2 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1758 frames1 entry1
      (pool.extend plan 1) guard 1))) = true := by kernel_check_true

private theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 1758 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).1).1

private theorem resolved8 : Star.Resolved 4 1758 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

private theorem ok5 :
    LocalDoubleCut.Contraction.test grid4.rotate 1758 frames5 entry5
      (pool.extend plan 5) guard 5 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).1).2).1

private theorem resolved5 : Star.Resolved 4 1758 (pool.extend plan 5) guard 5 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames5 entry5 (pool.extend plan 5) guard 5 ok5

private theorem ok4 :
    LocalDoubleCut.Contraction.test grid4.rotate 1758 frames4 entry4
      (pool.extend plan 4) guard 4 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).1).2).2

private theorem resolved4 : Star.Resolved 4 1758 (pool.extend plan 4) guard 4 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames4 entry4 (pool.extend plan 4) guard 4 ok4

private theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 1758 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).2).1

private theorem resolved3 : Star.Resolved 4 1758 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

private theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 1758 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).2).2).1

private theorem resolved2 : Star.Resolved 4 1758 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2

private theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 1758 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).2).2).2

private theorem resolved1 : Star.Resolved 4 1758 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

private def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [1], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0], addr3⟩⟩
  | 4 => ⟨4, some ⟨scheme4, [0], addr4⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [0], addr5⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [], addr8⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 1], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [2], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0], addr19⟩⟩
  | 21 => ⟨8, some ⟨scheme21, [0], addr21⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [1], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0], addr25⟩⟩
  | 29 => ⟨8, some ⟨scheme29, [0], addr29⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0], addr30⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0], addr53⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0], addr56⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0], addr57⟩⟩
  | _ => ⟨0, none⟩

private def hints : Guide := #[0x10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

private def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 1, 3, 1, 2], [(0, 3)]⟩
private theorem descent0_ok : descent0.valid 1758 = true := by kernel_check_true

private def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 1, 3, 1, 0, 2], [(7, 3), (6, 3), (1, 3)]⟩
private theorem descent1_ok : descent1.valid 1758 = true := by kernel_check_true

private def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(7, 5), (7, 3), (7, 2), (6, 3), (6, 2), (1, 3), (1, 2)]⟩
private theorem descent2_ok : descent2.valid 1758 = true := by kernel_check_true

private def descent3 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 0, 2, 1, 3, 1, 0, 2, 3, 1, 0], [(7, 5), (7, 3), (7, 2), (6, 2), (2, 3), (1, 2)]⟩
private theorem descent3_ok : descent3.valid 1758 = true := by kernel_check_true

private theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 1758 (pool.extend plan p) guard p) ∨ Star.Redirect 4 1758 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inr resolved1))
      (Star.Tail.step (a:=2) (by decide) (Or.inl (Or.inr resolved2))
      (Star.Tail.step (a:=3) (by decide) (Or.inl (Or.inr resolved3))
      (Star.Tail.step (a:=4) (by decide) (Or.inl (Or.inr resolved4))
      (Star.Tail.step (a:=5) (by decide) (Or.inl (Or.inr resolved5))
      (Star.Tail.step (a:=6) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=7) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=8) (by decide) (Or.inl (Or.inr resolved8))
      (Star.Tail.step (a:=9) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=10) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=11) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=12) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=14) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=15) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inr resolved16))
      (Star.Tail.step (a:=17) (by decide) (Or.inl (Or.inr resolved17))
      (Star.Tail.step (a:=18) (by decide) (Or.inl (Or.inr resolved18))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inr resolved19))
      (Star.Tail.step (a:=20) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=21) (by decide) (Or.inl (Or.inr resolved21))
      (Star.Tail.step (a:=22) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=23) (by decide) (Or.inl (Or.inr resolved23))
      (Star.Tail.step (a:=24) (by decide) (Or.inl (Or.inr resolved24))
      (Star.Tail.step (a:=25) (by decide) (Or.inl (Or.inr resolved25))
      (Star.Tail.step (a:=26) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=27) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=28) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=29) (by decide) (Or.inl (Or.inr resolved29))
      (Star.Tail.step (a:=30) (by decide) (Or.inl (Or.inr resolved30))
      (Star.Tail.step (a:=31) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=32) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=33) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=34) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=35) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=36) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=37) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=38) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=39) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=40) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=41) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=42) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=43) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=44) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=45) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=46) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=47) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=48) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=49) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=50) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=51) (by decide) (Or.inl (Or.inr resolved51))
      (Star.Tail.step (a:=52) (by decide) (Or.inl (Or.inr resolved52))
      (Star.Tail.step (a:=53) (by decide) (Or.inl (Or.inr resolved53))
      (Star.Tail.step (a:=54) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=55) (by decide) (Or.inl (Or.inr resolved55))
      (Star.Tail.step (a:=56) (by decide) (Or.inl (Or.inr resolved56))
      (Star.Tail.step (a:=57) (by decide) (Or.inl (Or.inr resolved57))
      (Star.Tail.step (a:=58) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=59) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=60) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=61) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=62) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=63) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=64) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=65) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=66) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 1758) :=
  Star.checked_of_descent (Archive.dims4 1758 (by decide) (by decide))
    patterns4 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid4.rotate) layout4.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot4_1758

namespace Levine.ChartWalshPrice.SignedPivot4_1753

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨48, [
  ⟨0x100010000000000000000000100010001000100000000000000000001, 0x1c0000001c00000018000000180000001c0000001400000020000000180000001c0000001c00000018000000180000001c000000140000000800000018000000180000001c000000180000001400000018000000140000002000000014000000180000001c000000180000001400000018000000140000000c00000014000000200000001800000018000000180000001800000018000000200000001800000020000000180000001800000018000000180000001800000008000000180000001c000000180000001800000014000000140000001800000020000000140000001c00000018000000180000001400000014000000180000000c0000001400000020000000180000001400000014000000180000001000000014000000140000000c00000018000000140000001400000018000000100000001400000014000000200000001c0000001800000014000000180000001400000018000000140000000c0000001c00000018000000140000001800000014000000180000001400000020000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000200000001400000014000000100000001000000014000000140000001000000010000000140000001400000010000000100000001400000014000000100000001c000000200000001800000014000000180000001400000014000000180000001c0000000c0000001800000014000000180000001400000014000000180000001800000020000000180000001000000014000000140000001400000014000000180000000c0000001800000010000000140000001400000014000000140000001c000000200000001400000018000000180000001400000018000000140000001c0000000c000000140000001800000018000000140000001800000014000000180000002000000014000000140000001400000014000000180000001000000018000000100000001400000014000000140000001400000018000000100000001c000000180000001800000014000000180000001400000014000000200000001c0000001800000018000000140000001800000014000000140000000c0000001c0000001c0000001c00000014000000180000001800000018000000200000001c0000001c0000001c0000001400000018000000180000001800000008000000200000001c000000180000001c0000001c000000180000001c00000020000000200000001c000000180000001c0000001c000000180000001c0000000400000020000000200000001c0000001c0000001c0000001c000000200000002000000020000000200000001c0000001c0000001c0000001c0000002000000000⟩,
  ⟨0x100010001000100010001000100010001000100010001000100010001, 0x38000000380000003800000038000000400000003000000040000000300000003800000038000000380000003800000040000000300000001000000030000000300000003800000038000000300000003800000030000000400000002800000030000000380000003800000030000000380000003000000018000000280000004000000030000000380000003800000038000000380000004000000030000000400000003000000038000000380000003800000038000000100000003000000038000000300000003800000030000000300000003800000040000000280000003800000030000000380000003000000030000000380000001800000028000000400000003000000030000000300000003800000028000000280000002800000018000000300000003000000030000000380000002800000028000000280000004000000038000000380000003000000038000000300000003000000028000000180000003800000038000000300000003800000030000000300000002800000040000000200000002800000028000000280000002800000020000000200000002000000020000000280000002800000028000000280000002000000020000000400000002800000030000000280000002800000030000000280000002000000020000000280000003000000028000000280000003000000028000000200000003800000040000000380000003000000038000000300000002800000030000000380000001800000038000000300000003800000030000000280000003000000030000000400000003800000028000000300000003000000028000000280000003000000018000000380000002800000030000000300000002800000028000000380000004000000030000000380000003800000030000000300000002800000038000000180000003000000038000000380000003000000030000000280000003000000040000000300000003000000030000000300000003000000020000000300000002000000030000000300000003000000030000000300000002000000038000000300000003800000030000000380000003000000028000000400000003800000030000000380000003000000038000000300000002800000018000000380000003800000040000000300000003800000038000000300000004000000038000000380000004000000030000000380000003800000030000000100000004000000038000000380000004000000040000000380000003800000040000000400000003800000038000000400000004000000038000000380000000800000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000000⟩,
  ⟨0x30001000200000001000300000000000300010000000200010003, 0x4c00000046000000480000004a000000540000003600000050000000420000004c00000046000000400000004a000000540000003e0000001a000000420000003c00000048000000480000003a000000440000003600000052000000320000003c00000048000000400000003a000000440000003e0000002a000000320000005c0000003c0000004e0000004a0000004a0000004600000050000000480000005c0000003c000000460000004a0000004a0000004e00000014000000480000004c0000003c0000004e0000003a0000003a0000004600000050000000380000004c0000003c000000460000003a0000003a0000004e000000240000003800000050000000420000003a0000003c0000004e00000030000000380000003200000024000000420000003a000000440000004600000030000000380000003200000050000000520000004a0000003c0000004e0000004000000048000000320000001e000000520000004a00000044000000460000004000000048000000320000005c00000028000000380000003400000038000000380000002800000034000000340000002800000038000000380000003400000038000000280000003400000050000000380000004000000030000000340000004000000038000000280000002800000038000000400000003400000030000000400000003800000028000000520000005000000046000000400000004a000000440000003200000048000000520000001e0000004e000000400000004a0000003c0000003200000048000000420000005000000046000000300000003a00000044000000320000003800000042000000240000004e000000300000003a0000003c00000032000000380000004c00000050000000360000004a0000004a0000003e0000003c000000380000004c000000240000003e0000004a0000004a000000360000003c000000380000003c0000005c0000003e00000042000000420000004200000048000000280000003c000000340000004200000042000000420000003e0000004800000028000000480000003c000000440000003e000000400000003a0000003200000052000000480000003c0000004400000036000000480000003a000000320000002a000000460000004c000000540000003e000000400000004a0000004200000050000000460000004c0000005400000036000000480000004a000000420000001a000000500000004c000000440000005800000050000000440000004c00000050000000500000004c000000440000005000000058000000440000004c00000010000000500000005c000000540000005800000050000000540000005c00000050000000500000005c000000540000005000000058000000540000005c00000000⟩]⟩

private def pool : Star.Pool := ⟨[
  ]⟩

private theorem valid : fastValid 4 1753 plan = true := by kernel_check_true
private theorem star_ok : pool.fast 4 1753 = true := by kernel_check_true

namespace Representatives

open LocalDoubleCut.Polar.Batch

private def fill := widen 8 0 0

private def blocks := masks 8 0 [
  ]

private def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x31, fill 0x5501⟩,
  ⟨fill 0xb2, fill 0x2d22⟩,
  ⟨fill 0x48, fill 0x6180⟩], [
  ⟨0, 1, fill 0x6180⟩,
  ⟨0, 2, fill 0x270a⟩,
  ⟨1, 2, fill 0x4759⟩]⟩

private theorem noGraph : casesByBlock.test 4 1753 0 blocks = true := by kernel_check_true

private def guard (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

private theorem guard_ok : Pivot.Spaces.Safe 4 1753 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph

end Representatives

open GraphCutSpan.Fixed

private def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩]

private theorem verified : symmetries.all (Symmetry.Action.valid 1753) = true :=
  by kernel_check_true

private def guard := Symmetry.guard symmetries Representatives.guard

private theorem guard_ok : Pivot.Spaces.Safe 4 1753 guard :=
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

private def scheme5 : Scheme 4 := ⟨[5], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr5 : ℕ → ℕ := fun _ => 0

private def scheme6 : Scheme 4 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr6 : ℕ → ℕ := fun _ => 0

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

private def scheme17 : Scheme 8 := ⟨[1, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr17 : ℕ → ℕ := fun _ => 0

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

private def scheme30 : Scheme 8 := ⟨[5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr30 : ℕ → ℕ := fun _ => 0

private def scheme31 : Scheme 8 := ⟨[6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr31 : ℕ → ℕ := fun _ => 0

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

private def five58 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 10, 0, 2, 0, 8, 12, 4, 12, 4, 0, 8], ![true, true, false, true, false, false, true, false, true, true, false, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry58 : Sparse.Entry 12 := ⟨scheme58, [0], addr58⟩
private def five55 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 10, 0, 2, 0, 8, 12, 4, 12, 4, 0, 8], ![true, false, true, false, true, false, true, false, true, false, true, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry55 : Sparse.Entry 12 := ⟨scheme55, [0], addr55⟩
private def five54 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 1, 0, 10, 0, 2, 0, 8, 12, 4, 12, 4, 0, 8], ![false, true, true, true, true, false, false, true, true, false, false, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry54 : Sparse.Entry 12 := ⟨scheme54, [0], addr54⟩
private def five53 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 1, 0, 10, 0, 2, 0, 8, 12, 4, 12, 4, 0, 8], ![false, true, true, false, false, true, true, false, false, true, true, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry53 : Sparse.Entry 12 := ⟨scheme53, [0], addr53⟩
private def five52 : LocalDoubleCut.Five.Table 12 := ⟨4, ![0, 0, 1, 0, 10, 0, 2, 0, 8, 12, 4, 12, 4, 0, 8], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry52 : Sparse.Entry 12 := ⟨scheme52, [0], addr52⟩
private def five51 : LocalDoubleCut.Five.Table 12 := ⟨8, ![0, 0, 1, 0, 10, 0, 2, 0, 8, 12, 4, 12, 4, 0, 8], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry51 : Sparse.Entry 12 := ⟨scheme51, [0], addr51⟩
private def frames31 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 4], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [0, 1], [1], [], [0], [], [0], [0, 1], [1]], ⟨![0, 10, 11, 10, 0, 0, 2, 10, 2, 12, 4, 12, 4, 10, 2], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![1, 2], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [0], [1], [], [0, 1], [], [0, 1], [0], [1]], ⟨![1, 0, 0, 0, 11, 0, 3, 0, 9, 12, 5, 12, 5, 0, 9], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry31 : Sparse.Entry 8 := ⟨scheme31, [1], addr31⟩

private def frames30 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 6], ![[0], [1], [0, 1], [0], [], [0, 1], [1], [0], [], [0, 1], [1], [], [0], [1], [0, 1]], ⟨![0, 2, 3, 0, 10, 2, 0, 0, 8, 14, 6, 12, 4, 2, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![1, 2], ![[0, 1], [0], [1], [0, 1], [], [1], [0], [0, 1], [], [1], [0], [], [0, 1], [0], [1]], ⟨![1, 0, 0, 1, 10, 1, 2, 1, 8, 13, 4, 12, 5, 0, 9], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry30 : Sparse.Entry 8 := ⟨scheme30, [0], addr30⟩

private def frames25 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 6], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [0], [], [], [0], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 1, 2, 8, 2, 0, 0, 8, 12, 4, 14, 6, 2, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![1, 11], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 1, 12, 6, 12, 14, 0, 8, 12, 4, 0, 8, 12, 4], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry25 : Sparse.Entry 8 := ⟨scheme25, [0], addr25⟩

private def frames24 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 6], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [], [0], [], [0], [0, 1], [1], [0, 1], [1]], ⟨![0, 0, 1, 2, 8, 2, 0, 0, 8, 12, 4, 14, 6, 2, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 3], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [], [0], [], [0], [1], [0, 1], [1], [0, 1]], ⟨![1, 0, 0, 0, 11, 0, 3, 0, 9, 12, 5, 12, 5, 0, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry24 : Sparse.Entry 8 := ⟨scheme24, [0], addr24⟩

private def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 11], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 1, 12, 6, 12, 14, 0, 8, 12, 4, 0, 8, 12, 4], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 11], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 1, 0, 12, 6, 13, 15, 0, 8, 13, 5, 0, 8, 13, 5], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry23 : Sparse.Entry 8 := ⟨scheme23, [0], addr23⟩

private def frames22 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 7], ![[], [0], [0], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1]], ⟨![0, 0, 1, 0, 10, 0, 2, 0, 8, 12, 4, 12, 4, 0, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 7], ![[], [0], [0], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1]], ⟨![0, 1, 0, 1, 11, 0, 2, 0, 8, 13, 5, 13, 5, 0, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry22 : Sparse.Entry 8 := ⟨scheme22, [2, 0], addr22⟩

private def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 1, 0, 10, 0, 2, 0, 8, 12, 4, 12, 4, 0, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 1, 0, 10, 0, 2, 0, 8, 12, 4, 12, 4, 0, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![6, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![2, 2, 1, 2, 10, 0, 0, 0, 10, 14, 4, 14, 4, 0, 10], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩]

private def entry19 : Sparse.Entry 8 := ⟨scheme19, [2], addr19⟩

private def frames18 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![0, 0, 1, 0, 10, 0, 2, 0, 8, 12, 4, 12, 4, 0, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![1, 0, 0, 0, 11, 0, 3, 0, 9, 12, 5, 12, 5, 0, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![10, 0, 11, 0, 0, 0, 8, 0, 2, 12, 14, 12, 14, 0, 2], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry18 : Sparse.Entry 8 := ⟨scheme18, [0, 1], addr18⟩

private def frames17 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 7], ![[], [0], [0], [], [], [0], [0], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 1, 0, 10, 0, 2, 0, 8, 12, 4, 12, 4, 0, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 7], ![[], [0], [0], [], [], [0], [0], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1]], ⟨![0, 1, 0, 0, 10, 1, 3, 0, 8, 13, 5, 12, 4, 1, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry17 : Sparse.Entry 8 := ⟨scheme17, [0], addr17⟩

private def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 1, 0, 10, 0, 2, 0, 8, 12, 4, 12, 4, 0, 8], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 1, 10, 0, 10, 8, 0, 8, 12, 4, 6, 14, 10, 2], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry16 : Sparse.Entry 8 := ⟨scheme16, [0], addr16⟩

private def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 1, 4], ![[0], [1], [0, 1], [0, 2], [2], [0, 1, 2], [1, 2], [], [0], [1], [0, 1], [0, 2], [2], [0, 1, 2], [1, 2]], ⟨![0, 0, 1, 10, 0, 10, 8, 0, 8, 12, 4, 6, 14, 10, 2], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry8 : Sparse.Entry 4 := ⟨scheme8, [], addr8⟩

private def frames6 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 1, 7], ![[0], [1], [0, 1], [1], [0, 1], [], [0], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2], [2], [0, 2]], ⟨![0, 0, 1, 0, 10, 0, 2, 0, 8, 12, 4, 12, 4, 0, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 6, 7], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [2], [1, 2], [0, 1, 2], [0, 2], [0, 1, 2], [0, 2], [2], [1, 2]], ⟨![2, 3, 0, 3, 11, 0, 0, 0, 10, 15, 5, 15, 5, 0, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry6 : Sparse.Entry 4 := ⟨scheme6, [1], addr6⟩

private def frames5 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 1, 7], ![[0], [1], [0, 1], [0], [], [0, 1], [1], [2], [0, 2], [1, 2], [0, 1, 2], [0, 2], [2], [0, 1, 2], [1, 2]], ⟨![0, 0, 1, 0, 10, 0, 2, 0, 8, 12, 4, 12, 4, 0, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 6, 7], ![[0, 1], [1], [0], [0, 1], [], [0], [1], [2], [0, 1, 2], [1, 2], [0, 2], [0, 1, 2], [2], [0, 2], [1, 2]], ⟨![3, 2, 0, 3, 10, 1, 0, 0, 11, 14, 5, 15, 4, 1, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry5 : Sparse.Entry 4 := ⟨scheme5, [0], addr5⟩

private def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 3, 7], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [2], [0, 2], [0, 2], [2], [1, 2], [0, 1, 2], [0, 1, 2], [1, 2]], ⟨![0, 0, 1, 0, 10, 0, 2, 0, 8, 12, 4, 12, 4, 0, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 4, 7], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [2], [0, 2], [0, 2], [2], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 1, 10, 0, 10, 8, 0, 8, 12, 4, 6, 14, 10, 2], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 4, 7], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [2], [0, 2], [0, 2], [2], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 1, 10, 0, 10, 8, 0, 8, 12, 4, 6, 14, 10, 2], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry3 : Sparse.Entry 4 := ⟨scheme3, [0], addr3⟩

private def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 3, 7], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 1, 0, 10, 0, 2, 0, 8, 12, 4, 12, 4, 0, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 3, 7], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], ⟨![1, 0, 0, 0, 11, 0, 3, 0, 9, 12, 5, 12, 5, 0, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry2 : Sparse.Entry 4 := ⟨scheme2, [0], addr2⟩

private def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 4, 7], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 0, 1, 10, 0, 10, 8, 0, 8, 12, 4, 6, 14, 10, 2], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 6, 7], ![[], [0], [0], [0, 1], [0, 1], [1], [1], [2], [2], [0, 2], [0, 2], [0, 1, 2], [0, 1, 2], [1, 2], [1, 2]], ⟨![0, 1, 0, 3, 9, 2, 0, 0, 8, 13, 5, 15, 7, 2, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry1 : Sparse.Entry 4 := ⟨scheme1, [0], addr1⟩

private theorem shared58 :
    (LocalDoubleCut.Five.sparseTest grid4.rotate 1753 five58 entry58 (pool.extend plan 58) guard 58 &&
    LocalDoubleCut.Five.sparseTest grid4.rotate 1753 five55 entry55 (pool.extend plan 55) guard 55) = true := by kernel_check_true

private theorem ok58 :
    LocalDoubleCut.Five.test grid4.rotate 1753 five58 entry58 (pool.extend plan 58) guard 58 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp shared58).1

private theorem resolved58 : Star.Resolved 4 1753 (pool.extend plan 58) guard 58 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five58
    entry58 (pool.extend plan 58) guard 58 ok58

private theorem ok55 :
    LocalDoubleCut.Five.test grid4.rotate 1753 five55 entry55 (pool.extend plan 55) guard 55 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp shared58).2

private theorem resolved55 : Star.Resolved 4 1753 (pool.extend plan 55) guard 55 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five55
    entry55 (pool.extend plan 55) guard 55 ok55

private theorem shared54 :
    ((LocalDoubleCut.Five.sparseTest grid4.rotate 1753 five54 entry54 (pool.extend plan 54) guard 54 &&
    LocalDoubleCut.Five.sparseTest grid4.rotate 1753 five53 entry53 (pool.extend plan 53) guard 53) &&
    (LocalDoubleCut.Five.sparseTest grid4.rotate 1753 five52 entry52 (pool.extend plan 52) guard 52 &&
    LocalDoubleCut.Five.sparseTest grid4.rotate 1753 five51 entry51 (pool.extend plan 51) guard 51)) = true := by kernel_check_true

private theorem ok54 :
    LocalDoubleCut.Five.test grid4.rotate 1753 five54 entry54 (pool.extend plan 54) guard 54 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).1).1

private theorem resolved54 : Star.Resolved 4 1753 (pool.extend plan 54) guard 54 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five54
    entry54 (pool.extend plan 54) guard 54 ok54

private theorem ok53 :
    LocalDoubleCut.Five.test grid4.rotate 1753 five53 entry53 (pool.extend plan 53) guard 53 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).1).2

private theorem resolved53 : Star.Resolved 4 1753 (pool.extend plan 53) guard 53 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five53
    entry53 (pool.extend plan 53) guard 53 ok53

private theorem ok52 :
    LocalDoubleCut.Five.test grid4.rotate 1753 five52 entry52 (pool.extend plan 52) guard 52 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).1

private theorem resolved52 : Star.Resolved 4 1753 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five52
    entry52 (pool.extend plan 52) guard 52 ok52

private theorem ok51 :
    LocalDoubleCut.Five.test grid4.rotate 1753 five51 entry51 (pool.extend plan 51) guard 51 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).2

private theorem resolved51 : Star.Resolved 4 1753 (pool.extend plan 51) guard 51 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five51
    entry51 (pool.extend plan 51) guard 51 ok51

private theorem shared31 :
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1753 frames31 entry31
      (pool.extend plan 31) guard 31 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1753 frames30 entry30
      (pool.extend plan 30) guard 30) = true := by kernel_check_true

private theorem ok31 :
    LocalDoubleCut.Contraction.test grid4.rotate 1753 frames31 entry31
      (pool.extend plan 31) guard 31 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared31).1

private theorem resolved31 : Star.Resolved 4 1753 (pool.extend plan 31) guard 31 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames31 entry31 (pool.extend plan 31) guard 31 ok31

private theorem ok30 :
    LocalDoubleCut.Contraction.test grid4.rotate 1753 frames30 entry30
      (pool.extend plan 30) guard 30 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared31).2

private theorem resolved30 : Star.Resolved 4 1753 (pool.extend plan 30) guard 30 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames30 entry30 (pool.extend plan 30) guard 30 ok30

private theorem shared25 :
    (((LocalDoubleCut.Contraction.stackedTest grid4.rotate 1753 frames25 entry25
      (pool.extend plan 25) guard 25 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1753 frames24 entry24
      (pool.extend plan 24) guard 24) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1753 frames23 entry23
      (pool.extend plan 23) guard 23 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1753 frames22 entry22
      (pool.extend plan 22) guard 22)) &&
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 1753 frames19 entry19
      (pool.extend plan 19) guard 19 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1753 frames18 entry18
      (pool.extend plan 18) guard 18) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1753 frames17 entry17
      (pool.extend plan 17) guard 17 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1753 frames16 entry16
      (pool.extend plan 16) guard 16))) = true := by kernel_check_true

private theorem ok25 :
    LocalDoubleCut.Contraction.test grid4.rotate 1753 frames25 entry25
      (pool.extend plan 25) guard 25 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).1).1

private theorem resolved25 : Star.Resolved 4 1753 (pool.extend plan 25) guard 25 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames25 entry25 (pool.extend plan 25) guard 25 ok25

private theorem ok24 :
    LocalDoubleCut.Contraction.test grid4.rotate 1753 frames24 entry24
      (pool.extend plan 24) guard 24 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).1).2

private theorem resolved24 : Star.Resolved 4 1753 (pool.extend plan 24) guard 24 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames24 entry24 (pool.extend plan 24) guard 24 ok24

private theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 1753 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).2).1

private theorem resolved23 : Star.Resolved 4 1753 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

private theorem ok22 :
    LocalDoubleCut.Contraction.test grid4.rotate 1753 frames22 entry22
      (pool.extend plan 22) guard 22 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).2).2

private theorem resolved22 : Star.Resolved 4 1753 (pool.extend plan 22) guard 22 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames22 entry22 (pool.extend plan 22) guard 22 ok22

private theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 1753 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).1).1

private theorem resolved19 : Star.Resolved 4 1753 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

private theorem ok18 :
    LocalDoubleCut.Contraction.test grid4.rotate 1753 frames18 entry18
      (pool.extend plan 18) guard 18 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).1).2

private theorem resolved18 : Star.Resolved 4 1753 (pool.extend plan 18) guard 18 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames18 entry18 (pool.extend plan 18) guard 18 ok18

private theorem ok17 :
    LocalDoubleCut.Contraction.test grid4.rotate 1753 frames17 entry17
      (pool.extend plan 17) guard 17 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).2).1

private theorem resolved17 : Star.Resolved 4 1753 (pool.extend plan 17) guard 17 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames17 entry17 (pool.extend plan 17) guard 17 ok17

private theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 1753 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).2).2

private theorem resolved16 : Star.Resolved 4 1753 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

private theorem shared8 :
    ((LocalDoubleCut.Contraction.sparseTest grid4.rotate 1753 frames8 entry8
      (pool.extend plan 8) guard 8 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1753 frames6 entry6
      (pool.extend plan 6) guard 6 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1753 frames5 entry5
      (pool.extend plan 5) guard 5)) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1753 frames3 entry3
      (pool.extend plan 3) guard 3 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1753 frames2 entry2
      (pool.extend plan 2) guard 2 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1753 frames1 entry1
      (pool.extend plan 1) guard 1))) = true := by kernel_check_true

private theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 1753 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).1).1

private theorem resolved8 : Star.Resolved 4 1753 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

private theorem ok6 :
    LocalDoubleCut.Contraction.test grid4.rotate 1753 frames6 entry6
      (pool.extend plan 6) guard 6 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).1).2).1

private theorem resolved6 : Star.Resolved 4 1753 (pool.extend plan 6) guard 6 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames6 entry6 (pool.extend plan 6) guard 6 ok6

private theorem ok5 :
    LocalDoubleCut.Contraction.test grid4.rotate 1753 frames5 entry5
      (pool.extend plan 5) guard 5 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).1).2).2

private theorem resolved5 : Star.Resolved 4 1753 (pool.extend plan 5) guard 5 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames5 entry5 (pool.extend plan 5) guard 5 ok5

private theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 1753 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).2).1

private theorem resolved3 : Star.Resolved 4 1753 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

private theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 1753 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).2).2).1

private theorem resolved2 : Star.Resolved 4 1753 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2

private theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 1753 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).2).2).2

private theorem resolved1 : Star.Resolved 4 1753 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

private def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [0], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0], addr3⟩⟩
  | 5 => ⟨4, some ⟨scheme5, [0], addr5⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [1], addr6⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [], addr8⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [0], addr17⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0, 1], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [2], addr19⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [2, 0], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0], addr25⟩⟩
  | 30 => ⟨8, some ⟨scheme30, [0], addr30⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [1], addr31⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 53 => ⟨12, some ⟨scheme53, [0], addr53⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0], addr55⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0], addr58⟩⟩
  | _ => ⟨0, none⟩

private def hints : Guide := #[0x10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

private def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 1, 3, 1, 2], [(7, 3), (0, 3)]⟩
private theorem descent0_ok : descent0.valid 1753 = true := by kernel_check_true

private def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 3, 0, 1, 3, 1, 0, 2, 3], [(6, 3), (1, 3), (0, 3)]⟩
private theorem descent1_ok : descent1.valid 1753 = true := by kernel_check_true

private def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 3, 0, 1, 0, 2, 1, 3, 1, 2, 3, 0], [(7, 3), (6, 3), (5, 7), (5, 6), (5, 4), (5, 0), (2, 3), (2, 1), (1, 2), (1, 0), (2, 1)]⟩
private theorem descent2_ok : descent2.valid 1753 = true := by kernel_check_true

private def descent3 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 1, 3, 1, 0, 2, 3, 0, 1, 0, 3, 0], [(7, 3), (5, 7), (5, 6), (5, 4), (5, 3), (5, 0), (2, 1), (1, 3), (1, 2), (1, 0), (2, 1), (0, 3)]⟩
private theorem descent3_ok : descent3.valid 1753 = true := by kernel_check_true

private theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 1753 (pool.extend plan p) guard p) ∨ Star.Redirect 4 1753 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inr resolved1))
      (Star.Tail.step (a:=2) (by decide) (Or.inl (Or.inr resolved2))
      (Star.Tail.step (a:=3) (by decide) (Or.inl (Or.inr resolved3))
      (Star.Tail.step (a:=4) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=5) (by decide) (Or.inl (Or.inr resolved5))
      (Star.Tail.step (a:=6) (by decide) (Or.inl (Or.inr resolved6))
      (Star.Tail.step (a:=7) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=8) (by decide) (Or.inl (Or.inr resolved8))
      (Star.Tail.step (a:=9) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=10) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=11) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=12) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=14) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=15) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inr resolved16))
      (Star.Tail.step (a:=17) (by decide) (Or.inl (Or.inr resolved17))
      (Star.Tail.step (a:=18) (by decide) (Or.inl (Or.inr resolved18))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inr resolved19))
      (Star.Tail.step (a:=20) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=21) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=22) (by decide) (Or.inl (Or.inr resolved22))
      (Star.Tail.step (a:=23) (by decide) (Or.inl (Or.inr resolved23))
      (Star.Tail.step (a:=24) (by decide) (Or.inl (Or.inr resolved24))
      (Star.Tail.step (a:=25) (by decide) (Or.inl (Or.inr resolved25))
      (Star.Tail.step (a:=26) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=27) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=28) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=29) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=30) (by decide) (Or.inl (Or.inr resolved30))
      (Star.Tail.step (a:=31) (by decide) (Or.inl (Or.inr resolved31))
      (Star.Tail.step (a:=32) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=33) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=34) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=35) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=36) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=37) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=38) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=39) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=40) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=41) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=42) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=43) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=44) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=45) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=46) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=47) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=48) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=49) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=50) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=51) (by decide) (Or.inl (Or.inr resolved51))
      (Star.Tail.step (a:=52) (by decide) (Or.inl (Or.inr resolved52))
      (Star.Tail.step (a:=53) (by decide) (Or.inl (Or.inr resolved53))
      (Star.Tail.step (a:=54) (by decide) (Or.inl (Or.inr resolved54))
      (Star.Tail.step (a:=55) (by decide) (Or.inl (Or.inr resolved55))
      (Star.Tail.step (a:=56) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=57) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=58) (by decide) (Or.inl (Or.inr resolved58))
      (Star.Tail.step (a:=59) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=60) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=61) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=62) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=63) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=64) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=65) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=66) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 1753) :=
  Star.checked_of_descent (Archive.dims4 1753 (by decide) (by decide))
    patterns4 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid4.rotate) layout4.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot4_1753

namespace Levine.ChartWalshPrice.SignedPivot4_30

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨50, [
  ⟨0x100010001000100010001000100010001000100010001000100010001, 0x40000000300000003800000028000000380000002800000018000000300000003000000030000000280000002800000028000000280000003000000030000000380000003000000038000000200000003000000028000000200000002800000028000000300000002800000020000000200000002800000030000000280000003800000030000000300000002800000038000000200000002000000028000000280000003000000020000000280000002800000020000000300000002800000030000000300000003000000020000000300000002000000020000000200000002000000030000000200000002000000020000000200000003000000020000000400000002800000030000000280000003000000028000000200000002800000030000000280000002000000028000000200000002800000030000000280000004000000030000000380000002800000030000000300000002800000028000000300000003000000028000000280000001800000030000000380000002800000040000000300000003000000030000000380000002800000028000000280000003000000030000000180000003000000028000000280000003800000028000000380000003000000030000000280000003000000028000000280000002000000028000000300000002000000028000000200000002800000038000000200000003800000030000000380000003000000038000000300000002800000040000000380000003000000038000000300000003800000030000000280000001800000038000000380000004000000030000000380000003800000030000000400000003800000038000000400000003000000038000000380000003000000010000000380000003800000038000000380000004000000030000000300000004000000038000000380000003800000038000000400000003000000030000000100000003800000040000000400000003800000040000000380000003800000040000000380000004000000040000000380000004000000038000000380000000800000040000000300000003800000038000000380000003800000030000000400000004000000030000000380000003800000038000000380000003000000010000000400000003800000040000000380000003800000040000000380000004000000040000000380000004000000038000000380000004000000038000000080000004000000038000000380000004000000040000000380000003800000040000000400000003800000038000000400000004000000038000000380000000800000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000000⟩,
  ⟨0x30001000200000001000300000000000300010000000200010003, 0x5c0000003a00000048000000360000004c0000003a0000001e00000046000000460000003c0000003a0000003800000036000000340000003a000000480000004e0000004000000052000000280000003e000000400000002e000000360000003600000042000000400000002a000000280000003e000000400000003a0000004c000000420000003c0000003e000000540000002a0000002e0000003600000036000000420000002a000000400000003e0000002600000042000000380000003e00000048000000420000002e00000046000000300000003600000028000000280000004a00000030000000320000002e0000002e000000480000002a0000005c000000300000004200000036000000420000003a000000280000003c000000460000003200000030000000380000002c000000380000003a0000003e000000580000004000000052000000320000003e0000004a00000038000000340000003e0000004200000040000000340000001e000000480000004a0000003a000000540000003c0000003a00000046000000520000003200000038000000340000003e0000004200000020000000480000003c00000030000000460000003600000048000000480000004200000038000000460000003a0000004000000026000000320000004a000000300000003c0000002e00000038000000520000002a000000480000003c000000440000003e000000400000003a0000003200000052000000480000003c0000004400000036000000480000003a000000320000002a000000460000004c000000540000003e000000400000004a0000004200000050000000460000004c0000005400000036000000480000004a000000420000001a000000460000004c000000440000004e000000500000003a0000004200000050000000460000004c0000004400000046000000580000003a000000420000001a000000460000005c000000540000004e000000500000004a0000005200000050000000460000005c0000005400000046000000580000004a000000520000000a000000500000003c000000440000004800000040000000440000003c00000050000000500000003c000000440000004000000048000000440000003c00000020000000500000004c000000540000004800000040000000540000004c00000050000000500000004c000000540000004000000048000000540000004c00000010000000500000004c000000440000005800000050000000440000004c00000050000000500000004c000000440000005000000058000000440000004c00000010000000500000005c000000540000005800000050000000540000005c00000050000000500000005c000000540000005000000058000000540000005c00000000⟩,
  ⟨0x100000000000100000001000100000001000000000001000000010001, 0x200000001c000000200000001400000020000000140000000c0000001c000000180000001c00000018000000140000001800000014000000180000001c0000001c0000001c00000020000000100000001c000000140000001000000018000000140000001c0000001800000010000000140000001400000018000000180000001c0000001c0000001c0000001400000020000000100000001000000018000000140000001c000000140000001400000018000000100000001800000018000000180000001c0000001c000000100000001c000000100000001000000014000000100000001c00000014000000100000001400000010000000180000001400000024000000140000001800000018000000180000001800000014000000140000001c00000014000000100000001800000010000000180000001c0000001400000024000000180000001c00000018000000180000001c00000018000000140000001c0000001800000014000000180000000c0000001c00000020000000140000002400000018000000180000001c0000001c0000001800000018000000140000001c000000180000000c0000001c00000014000000180000002000000014000000200000001800000018000000180000001800000018000000180000001000000018000000180000001000000018000000100000001800000020000000100000001c000000180000001c000000180000001c0000001800000014000000200000001c000000180000001c000000180000001c0000001800000014000000100000001c0000001c00000020000000180000001c0000001c00000018000000200000001c0000001c00000020000000180000001c0000001c000000180000000c0000001c0000001c0000001c0000001c000000200000001800000018000000200000001c0000001c0000001c0000001c0000002000000018000000180000000c0000001c00000020000000200000001c000000200000001c0000001c000000200000001c00000020000000200000001c000000200000001c0000001c0000000800000024000000180000001c000000200000001c000000200000001c0000002000000024000000180000001c000000200000001c000000200000001c00000008000000240000001c00000020000000200000001c000000240000002000000020000000240000001c00000020000000200000001c000000240000002000000004000000240000001c0000001c0000002400000020000000200000002000000020000000240000001c0000001c000000240000002000000020000000200000000400000024000000200000002000000024000000200000002400000024000000200000002400000020000000200000002400000020000000240000002400000000⟩,
  ⟨0x40000000600030001000900010000000000000006000300010009, 0xac0000007c000000b0000000680000009c0000007400000044000000a00000008c0000007c00000080000000680000006c0000007400000080000000a0000000a400000084000000bc0000005800000088000000840000005c000000880000007c000000840000008c000000580000005800000084000000840000008800000094000000980000008c00000084000000bc000000580000006c000000780000006c000000980000005c000000840000008c00000058000000940000007800000080000000a0000000940000006c000000a40000005c000000700000006000000054000000a0000000640000006c000000740000005c0000009800000060000000c400000068000000980000007c000000880000008c00000064000000800000009c00000068000000600000007c0000004c0000008c0000008c00000080000000c400000080000000b00000007400000088000000a40000007c000000800000009c00000080000000780000007400000038000000a4000000a400000080000000b00000008c00000088000000a4000000ac000000700000008c00000070000000880000008c0000003c000000a40000007400000070000000b4000000700000009c0000008c000000880000008c000000940000007c0000009000000058000000740000008c000000540000008c000000600000007c000000b8000000580000008c0000007c000000980000007c000000900000007800000070000000b80000008c0000006c000000980000007c000000900000007800000070000000600000008c00000094000000ac0000007c000000900000009000000088000000b00000008c00000084000000ac0000007c000000900000009000000088000000480000008c000000a400000094000000a4000000b80000007800000098000000b00000008c0000009400000094000000a4000000b80000007800000098000000380000008c000000bc000000ac000000a4000000b800000090000000b0000000b00000008c000000ac000000ac000000a4000000b800000090000000b000000020000000ac0000007c000000940000009c000000900000009800000090000000b0000000ac0000006c000000940000009c00000090000000980000009000000040000000ac00000094000000ac0000009c00000090000000b0000000a8000000b0000000ac00000084000000ac0000009c00000090000000b0000000a800000028000000ac000000a400000094000000c4000000b800000098000000b8000000b0000000ac0000009400000094000000c4000000b800000098000000b800000018000000ac000000bc000000ac000000c4000000b8000000b0000000d0000000b0000000ac000000ac000000ac000000c4000000b8000000b0000000d000000000⟩,
  ⟨0x1000100000001000100000000000100010000000000000001, 0x2000000014000000180000001400000018000000100000000c0000001800000014000000140000001400000014000000140000001000000014000000180000001c000000180000001c0000000e000000140000001400000012000000140000001000000018000000160000000e0000000e0000001400000018000000140000001e0000001800000016000000160000001c0000000e000000100000001600000014000000180000001000000016000000160000000e0000001600000016000000180000001a0000001a00000010000000180000001200000012000000100000000e0000001a000000120000001000000010000000120000001a000000100000002000000012000000140000001400000014000000120000001000000014000000140000001200000010000000140000001000000012000000140000001400000020000000180000001a0000001200000014000000180000001600000012000000140000001800000016000000120000000a000000180000001a00000012000000200000001400000014000000180000001800000010000000140000001400000014000000140000000c00000018000000140000001000000018000000140000001c0000001800000018000000140000001400000014000000160000000e000000100000001800000012000000140000000e000000140000001c0000000e00000018000000120000001a000000180000001800000016000000120000001c00000018000000160000001a000000140000001800000012000000120000000e00000018000000180000002000000018000000180000001c000000180000001c000000180000001c00000020000000140000001800000018000000180000000800000018000000160000001a0000001c0000001c00000016000000160000001c000000180000001a0000001a000000180000001c00000012000000160000000a000000180000001c000000200000001c0000001c0000001c0000001c0000001c000000180000002000000020000000180000001c000000180000001c000000040000001c000000120000001a0000001c000000180000001a000000160000001c0000001c000000160000001a000000180000001800000016000000160000000a0000001c00000018000000200000001c00000018000000200000001c0000001c0000001c0000001c0000002000000018000000180000001c0000001c000000040000001c000000160000001a000000200000001c0000001a0000001a0000001c0000001c0000001a0000001a0000001c0000001c000000160000001a000000060000001c0000001c00000020000000200000001c00000020000000200000001c0000001c00000020000000200000001c0000001c0000001c0000002000000000⟩]⟩

private def pool : Star.Pool := ⟨[
  ]⟩

private theorem valid : fastValid 4 30 plan = true := by kernel_check_true
private theorem star_ok : pool.fast 4 30 = true := by kernel_check_true

namespace Representatives

open LocalDoubleCut.Polar.Batch

private def fill := widen 8 0 0

private def blocks := masks 8 0 [
  ]

private def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x71, fill 0x5501⟩,
  ⟨fill 0xd2, fill 0x4d02⟩,
  ⟨fill 0xe4, fill 0x5308⟩,
  ⟨fill 0x8, fill 0x7f80⟩], [
  ⟨0, 1, fill 0x1980⟩,
  ⟨0, 2, fill 0x780⟩,
  ⟨0, 3, fill 0xa0a⟩,
  ⟨1, 2, fill 0x15a1⟩]⟩

private theorem noGraph : casesByBlock.test 4 30 0 blocks = true := by kernel_check_true

private def guard (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

private theorem guard_ok : Pivot.Spaces.Safe 4 30 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph

end Representatives

open GraphCutSpan.Fixed

private def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩]

private theorem verified : symmetries.all (Symmetry.Action.valid 30) = true :=
  by kernel_check_true

private def guard := Symmetry.guard symmetries Representatives.guard

private theorem guard_ok : Pivot.Spaces.Safe 4 30 guard :=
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

private def scheme8 : Scheme 4 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr8 : ℕ → ℕ := fun _ => 0

private def scheme14 : Scheme 4 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
private def addr14 : ℕ → ℕ := fun _ => 0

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

private def scheme25 : Scheme 8 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr25 : ℕ → ℕ := fun _ => 0

private def scheme38 : Scheme 8 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr38 : ℕ → ℕ := fun _ => 0

private def scheme39 : Scheme 8 := ⟨[7, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr39 : ℕ → ℕ := fun _ => 0

private def scheme50 : Scheme 8 := ⟨[1, 14], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr50 : ℕ → ℕ := fun _ => 0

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

private def scheme63 : Scheme 12 := ⟨[1, 6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩]⟩
private def addr63 : ℕ → ℕ := fun _ => 0

private def five63 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 1, 0, 2, 8, 4, 0, 8, 8, 0, 8, 0, 8, 0], ![false, true, true, true, true, false, false, false, false, true, true, true, true, false, false], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], [(4, 4), (12, 4)]⟩
private def entry63 : Sparse.Entry 12 := ⟨scheme63, [0], addr63⟩
private def five56 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 2, 8, 4, 0, 8, 8, 0, 8, 0, 8, 0], ![true, false, true, true, false, true, false, true, false, true, false, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(2, 4)]⟩
private def entry56 : Sparse.Entry 12 := ⟨scheme56, [0, 3, 2], addr56⟩
private def five55 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 2, 8, 4, 0, 8, 8, 0, 8, 0, 8, 0], ![true, false, true, false, true, false, true, false, true, false, true, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(12, 4), (6, 4)]⟩
private def entry55 : Sparse.Entry 12 := ⟨scheme55, [0], addr55⟩
private def five52 : LocalDoubleCut.Five.Table 12 := ⟨4, ![0, 0, 1, 0, 2, 8, 4, 0, 8, 8, 0, 8, 0, 8, 0], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], [(6, 4), (4, 4)]⟩
private def entry52 : Sparse.Entry 12 := ⟨scheme52, [0], addr52⟩
private def five51 : LocalDoubleCut.Five.Table 12 := ⟨8, ![0, 0, 1, 0, 2, 8, 4, 0, 8, 8, 0, 8, 0, 8, 0], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]], [(12, 4), (10, 4), (6, 2)]⟩
private def entry51 : Sparse.Entry 12 := ⟨scheme51, [0, 1, 2], addr51⟩
private def frames50 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![7, 9], ![[], [0, 1], [0, 1], [1], [1], [0], [0], [0], [0], [1], [1], [0, 1], [0, 1], [], []], ⟨![0, 8, 9, 8, 10, 8, 4, 0, 8, 0, 8, 0, 8, 8, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 4], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1], [0], [0], [], []], ⟨![0, 1, 0, 2, 0, 11, 7, 3, 11, 10, 2, 9, 1, 8, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 5], ![[], [0], [0], [0, 1], [0, 1], [1], [1], [1], [1], [0, 1], [0, 1], [0], [0], [], []], ⟨![0, 1, 0, 9, 11, 0, 12, 8, 0, 1, 9, 9, 1, 8, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry50 : Sparse.Entry 8 := ⟨scheme50, [0], addr50⟩

private def frames39 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 9], ![[0], [0, 1], [1], [1], [0, 1], [0], [], [0], [], [1], [0, 1], [0, 1], [1], [], [0]], ⟨![0, 8, 9, 8, 10, 8, 4, 0, 8, 0, 8, 0, 8, 8, 0], ![⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 2], ![[0], [0, 1], [1], [1], [0, 1], [0], [], [0], [], [1], [0, 1], [0, 1], [1], [], [0]], ⟨![0, 1, 0, 1, 3, 8, 4, 0, 8, 9, 1, 9, 1, 8, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [1], [0, 1], [0, 1], [1], [0], [], [0], [], [0, 1], [1], [1], [0, 1], [], [0]], ⟨![0, 2, 3, 2, 0, 8, 4, 0, 8, 10, 2, 10, 2, 8, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry39 : Sparse.Entry 8 := ⟨scheme39, [2], addr39⟩

private def frames38 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 9], ![[0], [1], [0, 1], [1], [0, 1], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [], [0]], ⟨![0, 8, 9, 8, 10, 8, 4, 0, 8, 0, 8, 0, 8, 8, 0], ![⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 6], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [], [1], [0, 1], [0], [0, 1], [0], [], [1]], ⟨![4, 5, 0, 5, 3, 8, 0, 0, 12, 13, 1, 13, 1, 8, 4], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 8], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [], [1], [0, 1], [0], [0, 1], [0], [], [1]], ⟨![8, 9, 0, 9, 3, 8, 12, 0, 0, 1, 1, 1, 1, 8, 8], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry38 : Sparse.Entry 8 := ⟨scheme38, [0], addr38⟩

private def frames25 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 11], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 1, 8, 10, 0, 12, 0, 8, 8, 0, 0, 8, 0, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 1, 2, 0, 10, 6, 0, 8, 8, 0, 10, 2, 10, 2], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 6], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [0], [], [], [0], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 1, 4, 6, 12, 0, 0, 8, 8, 0, 12, 4, 12, 4], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![1, 4], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 1, 2, 0, 10, 6, 0, 8, 8, 0, 10, 2, 10, 2], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry25 : Sparse.Entry 8 := ⟨scheme25, [1], addr25⟩

private def frames24 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 11], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [], [0], [], [0], [1], [0, 1], [1], [0, 1]], ⟨![0, 0, 1, 8, 10, 0, 12, 0, 8, 8, 0, 0, 8, 0, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [], [0], [], [0], [0, 1], [1], [0, 1], [1]], ⟨![1, 0, 0, 3, 0, 11, 6, 0, 9, 8, 1, 11, 2, 11, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 6], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [], [0], [], [0], [0, 1], [1], [0, 1], [1]], ⟨![1, 0, 0, 5, 6, 13, 0, 0, 9, 8, 1, 13, 4, 13, 4], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry24 : Sparse.Entry 8 := ⟨scheme24, [0], addr24⟩

private def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![9, 11], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 8, 9, 8, 10, 8, 4, 0, 8, 0, 8, 0, 8, 8, 0], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 4], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 1, 0, 2, 0, 11, 7, 0, 8, 9, 1, 10, 2, 11, 3], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 6], ![[], [0], [0], [0, 1], [0, 1], [1], [1], [], [], [0], [0], [0, 1], [0, 1], [1], [1]], ⟨![0, 1, 0, 5, 7, 12, 0, 0, 8, 9, 1, 13, 5, 12, 4], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry23 : Sparse.Entry 8 := ⟨scheme23, [0], addr23⟩

private def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 1, 0, 2, 8, 4, 0, 8, 8, 0, 8, 0, 8, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![6, 9], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![4, 4, 1, 4, 2, 8, 0, 12, 0, 0, 12, 0, 12, 4, 8], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry19 : Sparse.Entry 8 := ⟨scheme19, [1, 0, 3], addr19⟩

private def frames18 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![0, 0, 1, 0, 2, 8, 4, 0, 8, 8, 0, 8, 0, 8, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![1, 0, 0, 0, 3, 8, 5, 0, 9, 8, 1, 8, 1, 8, 1], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 9], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![1, 0, 0, 0, 3, 8, 5, 8, 1, 0, 9, 0, 9, 0, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry18 : Sparse.Entry 8 := ⟨scheme18, [0], addr18⟩

private def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![7, 11], ![[], [], [], [0, 1], [0, 1], [0, 1], [0, 1], [0], [0], [0], [0], [1], [1], [1], [1]], ⟨![0, 0, 1, 8, 10, 0, 12, 0, 8, 8, 0, 0, 8, 0, 8], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 1, 2, 0, 10, 6, 0, 8, 8, 0, 10, 2, 10, 2], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry16 : Sparse.Entry 8 := ⟨scheme16, [0, 4], addr16⟩

private def frames14 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 4], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2], [0, 2], [2], [0, 1], [1], [], [0]], ⟨![0, 1, 0, 2, 0, 11, 7, 3, 11, 10, 2, 9, 1, 8, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry14 : Sparse.Entry 4 := ⟨scheme14, [], addr14⟩

private def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 4], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [], [0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2]], ⟨![0, 1, 0, 2, 0, 11, 7, 0, 8, 9, 1, 10, 2, 11, 3], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry8 : Sparse.Entry 4 := ⟨scheme8, [], addr8⟩

private def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 4, 7], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [2], [0, 2], [0, 2], [2], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 1, 2, 0, 10, 6, 0, 8, 8, 0, 10, 2, 10, 2], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 6, 7], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [2], [0, 2], [0, 2], [2], [1, 2], [0, 1, 2], [0, 1, 2], [1, 2]], ⟨![0, 0, 1, 4, 6, 12, 0, 0, 8, 8, 0, 12, 4, 12, 4], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

private def entry3 : Sparse.Entry 4 := ⟨scheme3, [1], addr3⟩

private def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 4, 7], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [2], [0, 2], [2], [0, 2], [0, 1, 2], [1, 2], [0, 1, 2], [1, 2]], ⟨![0, 0, 1, 2, 0, 10, 6, 0, 8, 8, 0, 10, 2, 10, 2], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 6, 7], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [2], [0, 2], [2], [0, 2], [0, 1, 2], [1, 2], [0, 1, 2], [1, 2]], ⟨![1, 0, 0, 5, 6, 13, 0, 0, 9, 8, 1, 13, 4, 13, 4], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry2 : Sparse.Entry 4 := ⟨scheme2, [0], addr2⟩

private def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 7, 11], ![[], [0], [0], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2]], ⟨![0, 1, 0, 8, 10, 1, 13, 0, 8, 9, 1, 0, 8, 1, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![4, 6, 7], ![[], [0, 1], [0, 1], [0], [0], [1], [1], [2], [2], [0, 1, 2], [0, 1, 2], [0, 2], [0, 2], [1, 2], [1, 2]], ⟨![0, 6, 7, 2, 0, 12, 0, 0, 8, 14, 6, 10, 2, 12, 4], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry1 : Sparse.Entry 4 := ⟨scheme1, [4], addr1⟩

private theorem ok63 :
    LocalDoubleCut.Five.test grid4.rotate 30 five63 entry63 (pool.extend plan 63) guard 63 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    kernel_check_true

private theorem resolved63 : Star.Resolved 4 30 (pool.extend plan 63) guard 63 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five63
    entry63 (pool.extend plan 63) guard 63 ok63

private theorem shared56 :
    (LocalDoubleCut.Five.sparseTest grid4.rotate 30 five56 entry56 (pool.extend plan 56) guard 56 &&
    LocalDoubleCut.Five.stackedTest grid4.rotate 30 five55 entry55 (pool.extend plan 55) guard 55) = true := by kernel_check_true

private theorem ok56 :
    LocalDoubleCut.Five.test grid4.rotate 30 five56 entry56 (pool.extend plan 56) guard 56 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp shared56).1

private theorem resolved56 : Star.Resolved 4 30 (pool.extend plan 56) guard 56 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five56
    entry56 (pool.extend plan 56) guard 56 ok56

private theorem ok55 :
    LocalDoubleCut.Five.test grid4.rotate 30 five55 entry55 (pool.extend plan 55) guard 55 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp shared56).2

private theorem resolved55 : Star.Resolved 4 30 (pool.extend plan 55) guard 55 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five55
    entry55 (pool.extend plan 55) guard 55 ok55

private theorem shared52 :
    (LocalDoubleCut.Five.stackedTest grid4.rotate 30 five52 entry52 (pool.extend plan 52) guard 52 &&
    LocalDoubleCut.Five.stackedTest grid4.rotate 30 five51 entry51 (pool.extend plan 51) guard 51) = true := by kernel_check_true

private theorem ok52 :
    LocalDoubleCut.Five.test grid4.rotate 30 five52 entry52 (pool.extend plan 52) guard 52 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp shared52).1

private theorem resolved52 : Star.Resolved 4 30 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five52
    entry52 (pool.extend plan 52) guard 52 ok52

private theorem ok51 :
    LocalDoubleCut.Five.test grid4.rotate 30 five51 entry51 (pool.extend plan 51) guard 51 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp shared52).2

private theorem resolved51 : Star.Resolved 4 30 (pool.extend plan 51) guard 51 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five51
    entry51 (pool.extend plan 51) guard 51 ok51

private theorem ok50 :
    LocalDoubleCut.Contraction.test grid4.rotate 30 frames50 entry50
      (pool.extend plan 50) guard 50 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  kernel_check_true

private theorem resolved50 : Star.Resolved 4 30 (pool.extend plan 50) guard 50 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames50 entry50 (pool.extend plan 50) guard 50 ok50

private theorem shared39 :
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 30 frames39 entry39
      (pool.extend plan 39) guard 39 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 30 frames38 entry38
      (pool.extend plan 38) guard 38) = true := by kernel_check_true

private theorem ok39 :
    LocalDoubleCut.Contraction.test grid4.rotate 30 frames39 entry39
      (pool.extend plan 39) guard 39 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared39).1

private theorem resolved39 : Star.Resolved 4 30 (pool.extend plan 39) guard 39 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames39 entry39 (pool.extend plan 39) guard 39 ok39

private theorem ok38 :
    LocalDoubleCut.Contraction.test grid4.rotate 30 frames38 entry38
      (pool.extend plan 38) guard 38 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared39).2

private theorem resolved38 : Star.Resolved 4 30 (pool.extend plan 38) guard 38 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames38 entry38 (pool.extend plan 38) guard 38 ok38

private theorem shared25 :
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 30 frames25 entry25
      (pool.extend plan 25) guard 25 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 30 frames24 entry24
      (pool.extend plan 24) guard 24 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 30 frames23 entry23
      (pool.extend plan 23) guard 23)) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 30 frames19 entry19
      (pool.extend plan 19) guard 19 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 30 frames18 entry18
      (pool.extend plan 18) guard 18 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 30 frames16 entry16
      (pool.extend plan 16) guard 16))) = true := by kernel_check_true

private theorem ok25 :
    LocalDoubleCut.Contraction.test grid4.rotate 30 frames25 entry25
      (pool.extend plan 25) guard 25 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).1

private theorem resolved25 : Star.Resolved 4 30 (pool.extend plan 25) guard 25 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames25 entry25 (pool.extend plan 25) guard 25 ok25

private theorem ok24 :
    LocalDoubleCut.Contraction.test grid4.rotate 30 frames24 entry24
      (pool.extend plan 24) guard 24 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).2).1

private theorem resolved24 : Star.Resolved 4 30 (pool.extend plan 24) guard 24 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames24 entry24 (pool.extend plan 24) guard 24 ok24

private theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 30 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).2).2

private theorem resolved23 : Star.Resolved 4 30 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

private theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 30 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).1

private theorem resolved19 : Star.Resolved 4 30 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

private theorem ok18 :
    LocalDoubleCut.Contraction.test grid4.rotate 30 frames18 entry18
      (pool.extend plan 18) guard 18 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).2).1

private theorem resolved18 : Star.Resolved 4 30 (pool.extend plan 18) guard 18 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames18 entry18 (pool.extend plan 18) guard 18 ok18

private theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 30 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).2).2

private theorem resolved16 : Star.Resolved 4 30 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

private theorem shared14 :
    ((LocalDoubleCut.Contraction.sparseTest grid4.rotate 30 frames14 entry14
      (pool.extend plan 14) guard 14 &&
    LocalDoubleCut.Contraction.sparseTest grid4.rotate 30 frames8 entry8
      (pool.extend plan 8) guard 8) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 30 frames3 entry3
      (pool.extend plan 3) guard 3 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 30 frames2 entry2
      (pool.extend plan 2) guard 2 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 30 frames1 entry1
      (pool.extend plan 1) guard 1))) = true := by kernel_check_true

private theorem ok14 :
    LocalDoubleCut.Contraction.test grid4.rotate 30 frames14 entry14
      (pool.extend plan 14) guard 14 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).1).1

private theorem resolved14 : Star.Resolved 4 30 (pool.extend plan 14) guard 14 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames14 entry14 (pool.extend plan 14) guard 14 ok14

private theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 30 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).1).2

private theorem resolved8 : Star.Resolved 4 30 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

private theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 30 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).2).1

private theorem resolved3 : Star.Resolved 4 30 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

private theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 30 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).2).2).1

private theorem resolved2 : Star.Resolved 4 30 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2

private theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 30 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared14).2).2).2

private theorem resolved1 : Star.Resolved 4 30 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

private def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [4], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [1], addr3⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [], addr8⟩⟩
  | 14 => ⟨4, some ⟨scheme14, [], addr14⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0, 4], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [1, 0, 3], addr19⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [1], addr25⟩⟩
  | 38 => ⟨8, some ⟨scheme38, [0], addr38⟩⟩
  | 39 => ⟨8, some ⟨scheme39, [2], addr39⟩⟩
  | 50 => ⟨8, some ⟨scheme50, [0], addr50⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 1, 2], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0], addr55⟩⟩
  | 56 => ⟨12, some ⟨scheme56, [0, 3, 2], addr56⟩⟩
  | 63 => ⟨12, some ⟨scheme63, [0], addr63⟩⟩
  | _ => ⟨0, none⟩

private def hints : Guide := #[0x10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

private def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1], [(5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩
private theorem descent0_ok : descent0.valid 30 = true := by kernel_check_true

private def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 1, 3, 1, 2], [(7, 3), (0, 3)]⟩
private theorem descent1_ok : descent1.valid 30 = true := by kernel_check_true

private def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 0, 1, 0], [(7, 6), (7, 5), (7, 3), (7, 2), (6, 5), (6, 4), (5, 6), (6, 5), (4, 5), (5, 4), (2, 3), (2, 1), (1, 3), (1, 2)]⟩
private theorem descent2_ok : descent2.valid 30 = true := by kernel_check_true

private def descent3 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 0, 2, 3, 1, 2, 3, 0, 1, 0, 3, 1, 2], [(7, 6), (7, 4), (7, 1), (6, 5), (6, 4), (5, 6), (5, 4), (6, 5), (4, 6), (6, 4), (2, 3), (1, 2), (2, 1), (0, 3)]⟩
private theorem descent3_ok : descent3.valid 30 = true := by kernel_check_true

private theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 30 (pool.extend plan p) guard p) ∨ Star.Redirect 4 30 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inr resolved1))
      (Star.Tail.step (a:=2) (by decide) (Or.inl (Or.inr resolved2))
      (Star.Tail.step (a:=3) (by decide) (Or.inl (Or.inr resolved3))
      (Star.Tail.step (a:=4) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=5) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=6) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=7) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=8) (by decide) (Or.inl (Or.inr resolved8))
      (Star.Tail.step (a:=9) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=10) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=11) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=12) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=14) (by decide) (Or.inl (Or.inr resolved14))
      (Star.Tail.step (a:=15) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inr resolved16))
      (Star.Tail.step (a:=17) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=18) (by decide) (Or.inl (Or.inr resolved18))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inr resolved19))
      (Star.Tail.step (a:=20) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=21) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=22) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=23) (by decide) (Or.inl (Or.inr resolved23))
      (Star.Tail.step (a:=24) (by decide) (Or.inl (Or.inr resolved24))
      (Star.Tail.step (a:=25) (by decide) (Or.inl (Or.inr resolved25))
      (Star.Tail.step (a:=26) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=27) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=28) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=29) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=30) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=31) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=32) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=33) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=34) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=35) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=36) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=37) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=38) (by decide) (Or.inl (Or.inr resolved38))
      (Star.Tail.step (a:=39) (by decide) (Or.inl (Or.inr resolved39))
      (Star.Tail.step (a:=40) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=41) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=42) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=43) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=44) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=45) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=46) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=47) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=48) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=49) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=50) (by decide) (Or.inl (Or.inr resolved50))
      (Star.Tail.step (a:=51) (by decide) (Or.inl (Or.inr resolved51))
      (Star.Tail.step (a:=52) (by decide) (Or.inl (Or.inr resolved52))
      (Star.Tail.step (a:=53) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=54) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=55) (by decide) (Or.inl (Or.inr resolved55))
      (Star.Tail.step (a:=56) (by decide) (Or.inl (Or.inr resolved56))
      (Star.Tail.step (a:=57) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=58) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=59) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=60) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=61) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=62) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=63) (by decide) (Or.inl (Or.inr resolved63))
      (Star.Tail.step (a:=64) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=65) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=66) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 30) :=
  Star.checked_of_descent (Archive.dims4 30 (by decide) (by decide))
    patterns4 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid4.rotate) layout4.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot4_30

namespace Levine.ChartWalshPrice.SignedPivot4_6

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨48, [
  ⟨0x130018001b00050000001d00000000001500180001001300040003, 0x3200000020400000200000001940000020c000001800000018c00000210000001f8000001cc00000200000001e8000001d4000001b4000001c8000002040000030c0000027c0000027800000130000001fc000001fc0000020800000200000001c8000002080000027c000001b4000001900000023000000244000001fc0000032000000280000002000000021000000288000001280000020800000210000001f800000248000001d000000260000002500000019800000228000001d0000002a4000002cc0000023c000001ac00000250000001a400000228000001a00000017c000002480000020c000001f8000001d4000001dc0000025c0000018000000314000001fc00000264000001fc00000270000001e80000013000000208000001e8000001900000026800000250000001fc000002040000019c00000204000002a400000250000002a4000001980000023c0000020c000001ac000001a00000016c000001cc0000027c000001e4000001b800000244000001e000000194000002b8000002500000022800000214000002b800000190000001ac000001a800000190000001e0000001f80000026000000250000001c8000001e00000018800000288000002cc000002a400000214000002b80000020c00000228000001a00000015800000248000002740000026000000234000002440000025c00000168000002c0000002140000023c00000248000001f0000001dc0000023c000002c0000002c00000021c0000023c000001e000000228000001ec000001d4000000f8000002c000000290000002b800000248000001f000000258000002b8000002c0000002c000000298000002b8000001e0000002280000026800000250000000e4000002c0000002900000023c000002c40000026c000001dc000002b8000002c0000002c0000002980000023c0000025c000002a4000001ec00000250000000e4000002c00000030c000002b8000002c40000026c0000025800000334000002c0000002c000000314000002b80000025c000002a400000268000002cc00000068000002c000000214000002a4000002b000000258000002440000023c000002c0000002c00000021c000002a4000002480000029000000254000001d4000000f8000002c00000029000000320000002b000000258000002c0000002b8000002c0000002c000000298000003200000024800000290000002d0000002500000007c000002c000000290000002a40000032c000002d400000244000002b8000002c0000002c000000298000002a4000002c40000030c00000254000002500000007c000002c00000030c000003200000032c000002d4000002c000000334000002c0000002c00000031400000320000002c40000030c000002d0000002cc00000000⟩,
  ⟨0x10009000600060009000100000000000500030000000000030005, 0xd4000000900000009400000070000000a0000000640000005c000000a400000090000000880000007c00000088000000880000007c0000008800000090000000c0000000b0000000b8000000540000009000000088000000800000009000000084000000ac0000008c0000006c0000006c0000008c000000ac00000084000000cc000000a40000009000000088000000b800000054000000740000009c00000090000000a00000006c0000008c0000008c0000006c000000a000000090000000a8000000b0000000a80000006c0000009c0000007800000080000000780000006c000000ac000000780000006c0000006c00000078000000ac0000006c000000d400000090000000b800000094000000c40000008800000040000000a40000008400000080000000a0000000ac000000ac000000a00000008000000084000000b000000094000000cc00000078000000a80000009c0000006400000080000000600000008c000000a00000008800000088000000a00000008c00000060000000bc00000090000000a800000094000000c400000078000000580000008c0000006c0000008000000088000000ac000000ac00000088000000800000006c000000a8000000ac000000cc00000090000000c00000009c0000007c0000007800000060000000a40000009c00000090000000900000009c000000a400000060000000c0000000880000009c0000009c0000009c0000009c00000088000000c0000000c000000098000000840000008400000084000000840000009800000048000000c0000000ac000000c00000009c0000009c000000c0000000ac000000c0000000c0000000bc000000a80000008400000084000000a8000000bc0000003c000000c0000000a00000009c000000b4000000b40000009c000000a0000000c0000000c0000000b0000000840000009c0000009c00000084000000b000000048000000c0000000c4000000c0000000b4000000b4000000c0000000c4000000c0000000c0000000d4000000a80000009c0000009c000000a8000000d400000024000000c000000088000000c0000000c0000000c0000000c000000088000000c0000000c000000098000000a8000000a8000000a8000000a8000000980000003c000000c0000000ac000000e4000000c0000000c0000000e4000000ac000000c0000000c0000000bc000000cc000000a8000000a8000000cc000000bc00000018000000c0000000a0000000c0000000d8000000d8000000c0000000a0000000c0000000c0000000b0000000a8000000c0000000c0000000a8000000b000000024000000c0000000c4000000e4000000d8000000d8000000e4000000c4000000c0000000c0000000d4000000cc000000c0000000c0000000cc000000d400000000⟩,
  ⟨0x10001000000000001000100000000000100010000000000010001, 0x240000001800000018000000140000001c00000010000000100000001c00000018000000140000001400000018000000180000001400000014000000180000002000000020000000200000000c00000018000000180000001800000018000000140000001c0000001c00000014000000140000001c0000001c00000014000000240000001c0000001800000018000000200000000c000000140000001c0000001800000018000000140000001c0000001c0000001400000018000000180000001c000000200000001c0000001000000018000000140000001800000014000000100000001c000000180000001400000014000000180000001c0000001000000024000000180000001c0000001800000020000000140000000c0000001c0000001800000014000000180000001c0000001c0000001800000014000000180000001c0000001c00000020000000100000001800000018000000140000001400000010000000180000001c00000014000000140000001c000000180000001000000020000000180000001800000018000000200000001000000010000000180000001400000014000000140000001c0000001c0000001400000014000000140000001c0000002000000020000000140000001c000000180000001800000014000000100000001c0000001c00000018000000180000001c0000001c000000100000002000000018000000180000001800000018000000180000001800000020000000200000001800000018000000180000001800000018000000180000000c00000020000000200000002000000018000000180000002000000020000000200000002000000020000000200000001800000018000000200000002000000008000000200000001c000000180000001c0000001c000000180000001c00000020000000200000001c000000180000001c0000001c000000180000001c0000000c0000002000000024000000200000001c0000001c0000002000000024000000200000002000000024000000200000001c0000001c00000020000000240000000400000020000000180000001c0000001c0000001c0000001c000000180000002000000020000000180000001c0000001c0000001c0000001c000000180000000c0000002000000020000000240000001c0000001c0000002400000020000000200000002000000020000000240000001c0000001c000000240000002000000004000000200000001c0000001c00000020000000200000001c0000001c00000020000000200000001c0000001c00000020000000200000001c0000001c0000000800000020000000240000002400000020000000200000002400000024000000200000002000000024000000240000002000000020000000240000002400000000⟩,
  ⟨0x10000000100010000000100000000000100000001000100000001, 0x24000000180000001c000000100000001800000014000000100000001c0000001800000014000000180000001400000014000000180000001400000018000000240000001c000000200000000c0000001800000018000000140000001c00000018000000180000001c00000014000000140000001c000000180000001800000020000000200000001800000018000000200000000c0000001800000018000000140000001c000000140000001c0000001c000000140000001c000000140000001c0000002000000018000000140000001c000000100000001800000014000000100000001c000000140000001800000018000000140000001c00000010000000240000001800000020000000140000001c000000180000000c0000001c00000018000000140000001c00000018000000180000001c0000001400000018000000200000001800000020000000100000001800000018000000100000001800000014000000140000001c00000014000000140000001c00000014000000140000001c0000001c0000001800000018000000200000001000000014000000140000001000000018000000140000001c0000001c0000001400000018000000100000001c000000200000001c0000001800000020000000140000001800000014000000100000001c000000180000001c0000001c000000180000001c000000100000002000000018000000180000001800000018000000180000001800000020000000200000001800000018000000180000001800000018000000180000000c000000200000001c0000001c00000018000000180000001c0000001c00000020000000200000001c0000001c00000018000000180000001c0000001c0000000c0000002000000020000000180000002000000020000000180000002000000020000000200000002000000018000000200000002000000018000000200000000800000020000000240000001c00000020000000200000001c000000240000002000000020000000240000001c00000020000000200000001c000000240000000400000020000000180000001c0000001c0000001c0000001c000000180000002000000020000000180000001c0000001c0000001c0000001c000000180000000c000000200000001c000000200000001c0000001c000000200000001c00000020000000200000001c000000200000001c0000001c000000200000001c0000000800000020000000200000001c00000024000000240000001c000000200000002000000020000000200000001c00000024000000240000001c000000200000000400000020000000240000002000000024000000240000002000000024000000200000002000000024000000200000002400000024000000200000002400000000⟩,
  ⟨0x1000100010001000000000000000000010001000100010000, 0x240000001c00000018000000100000001800000010000000140000001c000000180000001800000014000000140000001400000014000000180000001800000024000000200000001c0000000c0000001800000014000000180000001c000000180000001c000000180000001400000014000000180000001c00000018000000240000002000000018000000140000001c0000000c000000180000001c000000180000001c000000140000001800000018000000140000001c000000180000002000000020000000180000001000000018000000100000001800000018000000140000001c000000140000001400000014000000140000001c000000140000002000000018000000200000001800000020000000180000000c0000001800000014000000140000001c0000001c0000001c0000001c00000014000000140000001c0000001800000020000000140000001c00000018000000100000001400000010000000140000001c00000018000000180000001c00000014000000100000001c000000180000001c00000018000000200000001400000010000000140000001000000014000000180000001c0000001c0000001800000014000000100000001c0000001c00000020000000180000002000000018000000140000001400000010000000180000001c0000001c0000001c0000001c00000018000000100000002000000018000000180000001800000018000000180000001800000020000000200000001800000018000000180000001800000018000000180000000c000000200000001c0000001c00000018000000180000001c0000001c00000020000000200000001c0000001c00000018000000180000001c0000001c0000000c000000200000001c000000180000001c0000001c000000180000001c00000020000000200000001c000000180000001c0000001c000000180000001c0000000c00000020000000200000001c0000001c0000001c0000001c000000200000002000000020000000200000001c0000001c0000001c0000001c000000200000000800000020000000180000002000000020000000200000002000000018000000200000002000000018000000200000002000000020000000200000001800000008000000200000001c000000240000002000000020000000240000001c00000020000000200000001c000000240000002000000020000000240000001c00000004000000200000001c000000200000002400000024000000200000001c00000020000000200000001c000000200000002400000024000000200000001c0000000400000020000000200000002400000024000000240000002400000020000000200000002000000020000000240000002400000024000000240000002000000000⟩,
  ⟨0x100010001000100010001000100010000000000000000000000000000, 0x20000000180000001800000010000000180000001000000010000000180000001400000014000000140000001400000014000000140000001400000014000000200000001c0000001c00000010000000180000001400000014000000180000001400000018000000180000001400000014000000180000001800000014000000200000001c00000018000000140000001c000000100000001400000018000000140000001800000014000000180000001800000014000000180000001400000020000000200000001c000000140000001c000000140000001800000018000000100000001800000014000000140000001400000014000000180000001000000020000000180000001c000000140000001c0000001400000010000000180000001400000014000000180000001800000018000000180000001400000014000000200000001c00000020000000140000001c0000001800000014000000180000001000000014000000180000001400000014000000180000001400000010000000200000001c0000001c0000001800000020000000140000001400000018000000100000001400000014000000180000001800000014000000140000001000000020000000200000002000000018000000200000001800000018000000180000001000000018000000180000001800000018000000180000001800000010000000240000001c0000001c0000001c0000001c0000001c0000001c0000002400000020000000180000001800000018000000180000001800000018000000080000002400000020000000200000001c0000001c000000200000002000000024000000200000001c0000001c00000018000000180000001c0000001c0000000800000024000000200000001c00000020000000200000001c0000002000000024000000200000001c000000180000001c0000001c000000180000001c00000008000000240000002400000020000000200000002000000020000000240000002400000020000000200000001c0000001c0000001c0000001c0000002000000004000000240000001c000000200000002000000020000000200000001c0000002400000020000000180000001c0000001c0000001c0000001c00000018000000080000002400000020000000240000002000000020000000240000002000000024000000200000001c000000200000001c0000001c000000200000001c000000040000002400000020000000200000002400000024000000200000002000000024000000200000001c0000001c00000020000000200000001c0000001c0000000400000024000000240000002400000024000000240000002400000024000000240000002000000020000000200000002000000020000000200000002000000000⟩]⟩

private def pool : Star.Pool := ⟨[
  ]⟩

private theorem valid : fastValid 4 6 plan = true := by kernel_check_true
private theorem star_ok : pool.fast 4 6 = true := by kernel_check_true

namespace Representatives

open LocalDoubleCut.Polar.Batch

private def fill := widen 8 0 0

private def blocks := masks 8 0 [
  ]

private def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0xb1, fill 0x5e01⟩,
  ⟨fill 0xd2, fill 0x6d02⟩,
  ⟨fill 0xe4, fill 0x7308⟩], [
  ⟨0, 1, fill 0x4388⟩,
  ⟨0, 2, fill 0x45c2⟩,
  ⟨1, 2, fill 0x46c1⟩]⟩

private theorem noGraph : casesByBlock.test 4 6 0 blocks = true := by kernel_check_true

private def guard (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

private theorem guard_ok : Pivot.Spaces.Safe 4 6 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph

end Representatives

open GraphCutSpan.Fixed

private def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩]

private theorem verified : symmetries.all (Symmetry.Action.valid 6) = true :=
  by kernel_check_true

private def guard := Symmetry.guard symmetries Representatives.guard

private theorem guard_ok : Pivot.Spaces.Safe 4 6 guard :=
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

private def scheme36 : Scheme 8 := ⟨[6, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr36 : ℕ → ℕ := fun _ => 0

private def scheme44 : Scheme 8 := ⟨[7, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩]⟩
private def addr44 : ℕ → ℕ := fun _ => 0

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

private def five60 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 2, 4, 8, 0, 8, 8, 0, 8, 0, 0, 0], ![true, true, false, false, true, true, false, false, true, true, false, false, true, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(5, 4), (4, 4), (2, 0)]⟩
private def entry60 : Sparse.Entry 12 := ⟨scheme60, [2], addr60⟩
private def five58 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 2, 4, 8, 0, 8, 8, 0, 8, 0, 0, 0], ![true, true, false, true, false, false, true, false, true, true, false, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(9, 4), (7, 3)]⟩
private def entry58 : Sparse.Entry 12 := ⟨scheme58, [0, 1, 3, 2, 4], addr58⟩
private def five54 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 1, 0, 2, 4, 8, 0, 8, 8, 0, 8, 0, 0, 0], ![false, true, true, true, true, false, false, true, true, false, false, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], [(7, 4)]⟩
private def entry54 : Sparse.Entry 12 := ⟨scheme54, [1], addr54⟩
private def five52 : LocalDoubleCut.Five.Table 12 := ⟨4, ![0, 0, 1, 0, 2, 4, 8, 0, 8, 8, 0, 8, 0, 0, 0], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], [(5, 4), (4, 4), (2, 0)]⟩
private def entry52 : Sparse.Entry 12 := ⟨scheme52, [2], addr52⟩
private def five51 : LocalDoubleCut.Five.Table 12 := ⟨8, ![0, 0, 1, 0, 2, 4, 8, 0, 8, 8, 0, 8, 0, 0, 0], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]], [(7, 4), (11, 4)]⟩
private def entry51 : Sparse.Entry 12 := ⟨scheme51, [0, 1, 2, 3], addr51⟩
private def frames44 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 9], ![[0], [1], [0, 1], [0, 1], [1], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0], []], ⟨![0, 8, 9, 8, 10, 4, 8, 0, 8, 0, 8, 0, 8, 0, 0], ![⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 4], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [], [0, 1], [1], [0], [0], [1], [0, 1], []], ⟨![3, 2, 0, 1, 0, 7, 8, 0, 11, 10, 1, 9, 2, 3, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 5], ![[1], [0, 1], [0], [0], [0, 1], [1], [], [], [1], [0, 1], [0], [0], [0, 1], [1], []], ⟨![4, 5, 0, 1, 7, 0, 8, 0, 12, 13, 1, 9, 5, 4, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 5], ![[1], [0], [0, 1], [0, 1], [0], [1], [], [], [1], [0], [0, 1], [0, 1], [0], [1], []], ⟨![4, 2, 7, 6, 0, 0, 8, 0, 12, 10, 6, 14, 2, 4, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry44 : Sparse.Entry 8 := ⟨scheme44, [2], addr44⟩

private def frames36 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 7], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [1], [0, 1], [0], [], [0], [], [1], [0, 1]], ⟨![0, 0, 1, 0, 2, 4, 8, 0, 8, 8, 0, 8, 0, 0, 0], ![⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 2], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [1], [0, 1], [0], [], [0], [], [1], [0, 1]], ⟨![0, 1, 0, 1, 3, 4, 8, 1, 9, 8, 0, 8, 0, 1, 1], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [1], [0, 1], [0], [], [0], [], [1], [0, 1]], ⟨![0, 2, 3, 2, 0, 4, 8, 2, 10, 8, 0, 8, 0, 2, 2], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry36 : Sparse.Entry 8 := ⟨scheme36, [4], addr36⟩

private def frames32 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 7], ![[0, 1], [0], [1], [1], [0], [0, 1], [], [1], [0], [0, 1], [], [], [0, 1], [0], [1]], ⟨![2, 2, 1, 0, 0, 6, 8, 0, 10, 10, 0, 8, 2, 2, 0], ![⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 5], ![[1], [0, 1], [0], [0], [0, 1], [1], [], [0], [0, 1], [1], [], [], [1], [0, 1], [0]], ⟨![4, 5, 0, 1, 7, 0, 8, 1, 13, 12, 0, 8, 4, 5, 1], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry32 : Sparse.Entry 8 := ⟨scheme32, [2], addr32⟩

private def frames27 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 7], ![[1], [], [1], [0, 1], [0], [0, 1], [0], [1], [], [1], [], [0], [0, 1], [0], [0, 1]], ⟨![0, 0, 1, 2, 0, 6, 10, 0, 8, 8, 0, 10, 2, 2, 2], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 5], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [0], [], [0], [], [0, 1], [1], [0, 1], [1]], ⟨![1, 0, 0, 4, 7, 0, 13, 1, 8, 9, 0, 13, 4, 5, 4], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry27 : Sparse.Entry 8 := ⟨scheme27, [2], addr27⟩

private def frames26 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 11], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [], [0], [0], [], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 1, 8, 10, 12, 0, 0, 8, 8, 0, 0, 8, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [], [0], [0], [], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 1, 2, 0, 6, 10, 0, 8, 8, 0, 10, 2, 2, 2], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 5], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [], [0], [0], [], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 1, 4, 6, 0, 12, 0, 8, 8, 0, 12, 4, 4, 4], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry26 : Sparse.Entry 8 := ⟨scheme26, [2, 5], addr26⟩

private def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 11], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 1, 8, 10, 12, 0, 0, 8, 8, 0, 0, 8, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 1, 0, 2, 0, 7, 11, 0, 8, 9, 1, 10, 2, 3, 3], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 5], ![[], [0], [0], [0, 1], [0, 1], [1], [1], [], [], [0], [0], [0, 1], [0, 1], [1], [1]], ⟨![0, 1, 0, 5, 7, 0, 12, 0, 8, 9, 1, 13, 5, 4, 4], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 5], ![[], [0, 1], [0, 1], [0], [0], [1], [1], [], [], [0, 1], [0, 1], [0], [0], [1], [1]], ⟨![0, 6, 7, 2, 0, 0, 12, 0, 8, 14, 6, 10, 2, 4, 4], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry23 : Sparse.Entry 8 := ⟨scheme23, [2], addr23⟩

private def frames20 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 7], ![[0], [0], [], [], [0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1]], ⟨![2, 2, 1, 0, 0, 6, 8, 0, 10, 10, 0, 8, 2, 2, 0], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![5, 7], ![[0], [0], [], [], [0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1]], ⟨![4, 4, 1, 0, 6, 0, 8, 0, 12, 12, 0, 8, 4, 4, 0], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry20 : Sparse.Entry 8 := ⟨scheme20, [2], addr20⟩

private def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 1, 0, 2, 4, 8, 0, 8, 8, 0, 8, 0, 0, 0], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry19 : Sparse.Entry 8 := ⟨scheme19, [2, 3, 4], addr19⟩

private def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 1, 2, 0, 6, 10, 0, 8, 8, 0, 10, 2, 2, 2], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![5, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 1, 4, 6, 0, 12, 0, 8, 8, 0, 12, 4, 4, 4], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry16 : Sparse.Entry 8 := ⟨scheme16, [2], addr16⟩

private def frames11 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 4], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [1], [0, 1], [0], [], [0, 1, 2], [1, 2], [2], [0, 2]], ⟨![0, 1, 0, 2, 0, 7, 11, 1, 9, 8, 0, 11, 3, 2, 2], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 5, 7], ![[0], [0, 2], [2], [0, 1, 2], [1, 2], [1], [0, 1], [2], [0, 2], [0], [], [0, 1], [1], [1, 2], [0, 1, 2]], ⟨![0, 0, 1, 4, 6, 0, 12, 0, 8, 8, 0, 12, 4, 4, 4], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

private def entry11 : Sparse.Entry 4 := ⟨scheme11, [2], addr11⟩

private def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 11], ![[0], [0, 1], [1], [2], [0, 2], [0, 1, 2], [1, 2], [], [0], [0, 1], [1], [2], [0, 2], [0, 1, 2], [1, 2]], ⟨![0, 1, 0, 8, 10, 13, 1, 0, 8, 9, 1, 0, 8, 9, 9], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 4, 5], ![[0], [0, 1, 2], [1, 2], [0, 1], [1], [2], [0, 2], [], [0], [0, 1, 2], [1, 2], [0, 1], [1], [2], [0, 2]], ⟨![0, 6, 7, 2, 0, 0, 12, 0, 8, 14, 6, 10, 2, 4, 4], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry8 : Sparse.Entry 4 := ⟨scheme8, [5], addr8⟩

private def frames7 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 7], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [2], [0, 1, 2], [1, 2], [0, 2], [0, 2], [1, 2], [0, 1, 2], [2]], ⟨![3, 2, 0, 1, 0, 7, 8, 0, 11, 10, 1, 9, 2, 3, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry7 : Sparse.Entry 4 := ⟨scheme7, [], addr7⟩

private def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 4, 7], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [2], [0, 2], [0, 2], [2], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 1, 2, 0, 6, 10, 0, 8, 8, 0, 10, 2, 2, 2], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 5, 7], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [2], [0, 2], [0, 2], [2], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 1, 4, 6, 0, 12, 0, 8, 8, 0, 12, 4, 4, 4], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

private def entry3 : Sparse.Entry 4 := ⟨scheme3, [2], addr3⟩

private def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 7], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 1, 0, 2, 0, 7, 11, 0, 8, 9, 1, 10, 2, 3, 3], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry1 : Sparse.Entry 4 := ⟨scheme1, [], addr1⟩

private theorem ok60 :
    LocalDoubleCut.Five.test grid4.rotate 6 five60 entry60 (pool.extend plan 60) guard 60 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    kernel_check_true

private theorem resolved60 : Star.Resolved 4 6 (pool.extend plan 60) guard 60 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five60
    entry60 (pool.extend plan 60) guard 60 ok60

private theorem ok58 :
    LocalDoubleCut.Five.test grid4.rotate 6 five58 entry58 (pool.extend plan 58) guard 58 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    kernel_check_true

private theorem resolved58 : Star.Resolved 4 6 (pool.extend plan 58) guard 58 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five58
    entry58 (pool.extend plan 58) guard 58 ok58

private theorem shared54 :
    (LocalDoubleCut.Five.sparseTest grid4.rotate 6 five54 entry54 (pool.extend plan 54) guard 54 &&
    (LocalDoubleCut.Five.stackedTest grid4.rotate 6 five52 entry52 (pool.extend plan 52) guard 52 &&
    LocalDoubleCut.Five.stackedTest grid4.rotate 6 five51 entry51 (pool.extend plan 51) guard 51)) = true := by kernel_check_true

private theorem ok54 :
    LocalDoubleCut.Five.test grid4.rotate 6 five54 entry54 (pool.extend plan 54) guard 54 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp shared54).1

private theorem resolved54 : Star.Resolved 4 6 (pool.extend plan 54) guard 54 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five54
    entry54 (pool.extend plan 54) guard 54 ok54

private theorem ok52 :
    LocalDoubleCut.Five.test grid4.rotate 6 five52 entry52 (pool.extend plan 52) guard 52 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).1

private theorem resolved52 : Star.Resolved 4 6 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five52
    entry52 (pool.extend plan 52) guard 52 ok52

private theorem ok51 :
    LocalDoubleCut.Five.test grid4.rotate 6 five51 entry51 (pool.extend plan 51) guard 51 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).2

private theorem resolved51 : Star.Resolved 4 6 (pool.extend plan 51) guard 51 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five51
    entry51 (pool.extend plan 51) guard 51 ok51

private theorem ok44 :
    LocalDoubleCut.Contraction.test grid4.rotate 6 frames44 entry44
      (pool.extend plan 44) guard 44 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  kernel_check_true

private theorem resolved44 : Star.Resolved 4 6 (pool.extend plan 44) guard 44 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames44 entry44 (pool.extend plan 44) guard 44 ok44

private theorem shared36 :
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 6 frames36 entry36
      (pool.extend plan 36) guard 36 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 6 frames32 entry32
      (pool.extend plan 32) guard 32) = true := by kernel_check_true

private theorem ok36 :
    LocalDoubleCut.Contraction.test grid4.rotate 6 frames36 entry36
      (pool.extend plan 36) guard 36 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared36).1

private theorem resolved36 : Star.Resolved 4 6 (pool.extend plan 36) guard 36 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames36 entry36 (pool.extend plan 36) guard 36 ok36

private theorem ok32 :
    LocalDoubleCut.Contraction.test grid4.rotate 6 frames32 entry32
      (pool.extend plan 32) guard 32 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared36).2

private theorem resolved32 : Star.Resolved 4 6 (pool.extend plan 32) guard 32 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames32 entry32 (pool.extend plan 32) guard 32 ok32

private theorem shared27 :
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 6 frames27 entry27
      (pool.extend plan 27) guard 27 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 6 frames26 entry26
      (pool.extend plan 26) guard 26 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 6 frames23 entry23
      (pool.extend plan 23) guard 23)) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 6 frames20 entry20
      (pool.extend plan 20) guard 20 &&
    (LocalDoubleCut.Contraction.sparseTest grid4.rotate 6 frames19 entry19
      (pool.extend plan 19) guard 19 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 6 frames16 entry16
      (pool.extend plan 16) guard 16))) = true := by kernel_check_true

private theorem ok27 :
    LocalDoubleCut.Contraction.test grid4.rotate 6 frames27 entry27
      (pool.extend plan 27) guard 27 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).1

private theorem resolved27 : Star.Resolved 4 6 (pool.extend plan 27) guard 27 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames27 entry27 (pool.extend plan 27) guard 27 ok27

private theorem ok26 :
    LocalDoubleCut.Contraction.test grid4.rotate 6 frames26 entry26
      (pool.extend plan 26) guard 26 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).2).1

private theorem resolved26 : Star.Resolved 4 6 (pool.extend plan 26) guard 26 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames26 entry26 (pool.extend plan 26) guard 26 ok26

private theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 6 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).2).2

private theorem resolved23 : Star.Resolved 4 6 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

private theorem ok20 :
    LocalDoubleCut.Contraction.test grid4.rotate 6 frames20 entry20
      (pool.extend plan 20) guard 20 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).1

private theorem resolved20 : Star.Resolved 4 6 (pool.extend plan 20) guard 20 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames20 entry20 (pool.extend plan 20) guard 20 ok20

private theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 6 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).2).1

private theorem resolved19 : Star.Resolved 4 6 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

private theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 6 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).2).2

private theorem resolved16 : Star.Resolved 4 6 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

private theorem shared11 :
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 6 frames11 entry11
      (pool.extend plan 11) guard 11 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 6 frames8 entry8
      (pool.extend plan 8) guard 8) &&
    (LocalDoubleCut.Contraction.sparseTest grid4.rotate 6 frames7 entry7
      (pool.extend plan 7) guard 7 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 6 frames3 entry3
      (pool.extend plan 3) guard 3 &&
    LocalDoubleCut.Contraction.sparseTest grid4.rotate 6 frames1 entry1
      (pool.extend plan 1) guard 1))) = true := by kernel_check_true

private theorem ok11 :
    LocalDoubleCut.Contraction.test grid4.rotate 6 frames11 entry11
      (pool.extend plan 11) guard 11 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared11).1).1

private theorem resolved11 : Star.Resolved 4 6 (pool.extend plan 11) guard 11 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames11 entry11 (pool.extend plan 11) guard 11 ok11

private theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 6 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared11).1).2

private theorem resolved8 : Star.Resolved 4 6 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

private theorem ok7 :
    LocalDoubleCut.Contraction.test grid4.rotate 6 frames7 entry7
      (pool.extend plan 7) guard 7 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared11).2).1

private theorem resolved7 : Star.Resolved 4 6 (pool.extend plan 7) guard 7 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames7 entry7 (pool.extend plan 7) guard 7 ok7

private theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 6 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared11).2).2).1

private theorem resolved3 : Star.Resolved 4 6 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

private theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 6 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared11).2).2).2

private theorem resolved1 : Star.Resolved 4 6 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

private def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [2], addr3⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [5], addr8⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [2], addr11⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [2], addr16⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [2, 3, 4], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [2], addr20⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [2], addr23⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [2, 5], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [2], addr27⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [2], addr32⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [4], addr36⟩⟩
  | 44 => ⟨8, some ⟨scheme44, [2], addr44⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0, 1, 2, 3], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [2], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [1], addr54⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 1, 3, 2, 4], addr58⟩⟩
  | 60 => ⟨12, some ⟨scheme60, [2], addr60⟩⟩
  | _ => ⟨0, none⟩

private def hints : Guide := #[0x10000004601000045020000440400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004308]

private def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0], [(6, 5), (5, 6), (6, 5), (1, 0), (0, 1), (1, 0)]⟩
private theorem descent0_ok : descent0.valid 6 = true := by kernel_check_true

private def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1], [(5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩
private theorem descent1_ok : descent1.valid 6 = true := by kernel_check_true

private def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1], [(6, 5), (6, 4), (5, 6), (6, 5), (4, 5), (5, 4), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 2), (2, 0)]⟩
private theorem descent2_ok : descent2.valid 6 = true := by kernel_check_true

private def descent3 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 1, 0, 3, 1, 2, 3, 1, 3, 0, 1, 2], [(7, 2), (7, 1), (7, 0), (6, 5), (6, 4), (5, 6), (5, 4), (6, 5), (4, 6), (6, 4), (3, 2), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2), (2, 1), (0, 1), (1, 0)]⟩
private theorem descent3_ok : descent3.valid 6 = true := by kernel_check_true

private theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 6 (pool.extend plan p) guard p) ∨ Star.Redirect 4 6 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inr resolved1))
      (Star.Tail.step (a:=2) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=3) (by decide) (Or.inl (Or.inr resolved3))
      (Star.Tail.step (a:=4) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=5) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=6) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=7) (by decide) (Or.inl (Or.inr resolved7))
      (Star.Tail.step (a:=8) (by decide) (Or.inl (Or.inr resolved8))
      (Star.Tail.step (a:=9) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=10) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=11) (by decide) (Or.inl (Or.inr resolved11))
      (Star.Tail.step (a:=12) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=14) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=15) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inr resolved16))
      (Star.Tail.step (a:=17) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=18) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inr resolved19))
      (Star.Tail.step (a:=20) (by decide) (Or.inl (Or.inr resolved20))
      (Star.Tail.step (a:=21) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=22) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=23) (by decide) (Or.inl (Or.inr resolved23))
      (Star.Tail.step (a:=24) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=25) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=26) (by decide) (Or.inl (Or.inr resolved26))
      (Star.Tail.step (a:=27) (by decide) (Or.inl (Or.inr resolved27))
      (Star.Tail.step (a:=28) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=29) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=30) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=31) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=32) (by decide) (Or.inl (Or.inr resolved32))
      (Star.Tail.step (a:=33) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=34) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=35) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=36) (by decide) (Or.inl (Or.inr resolved36))
      (Star.Tail.step (a:=37) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=38) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=39) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=40) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=41) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=42) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=43) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=44) (by decide) (Or.inl (Or.inr resolved44))
      (Star.Tail.step (a:=45) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=46) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=47) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=48) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=49) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=50) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=51) (by decide) (Or.inl (Or.inr resolved51))
      (Star.Tail.step (a:=52) (by decide) (Or.inl (Or.inr resolved52))
      (Star.Tail.step (a:=53) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=54) (by decide) (Or.inl (Or.inr resolved54))
      (Star.Tail.step (a:=55) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=56) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=57) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=58) (by decide) (Or.inl (Or.inr resolved58))
      (Star.Tail.step (a:=59) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=60) (by decide) (Or.inl (Or.inr resolved60))
      (Star.Tail.step (a:=61) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=62) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=63) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=64) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=65) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=66) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 6) :=
  Star.checked_of_descent (Archive.dims4 6 (by decide) (by decide))
    patterns4 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid4.rotate) layout4.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot4_6

namespace Levine.ChartWalshPrice.StarBatch4_1758
open MiddleRankIndex
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def index : Verified 4 := Verified.ofList [
  Verified.single (r := 4) (k := 1758) SignedPivot4_1758.checked,
  Verified.single (r := 4) (k := 1753) SignedPivot4_1753.checked,
  Verified.single (r := 4) (k := 30) SignedPivot4_30.checked,
  Verified.single (r := 4) (k := 6) SignedPivot4_6.checked]

end Levine.ChartWalshPrice.StarBatch4_1758
