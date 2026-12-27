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

namespace Levine.ChartWalshPrice.SignedPivot4_1963

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨48, [
  ⟨0x10005000700050007000700000000000100050007000500070007, 0xd4000000fc000000fc0000008000000086000000b0000000ba000000e2000000d4000000bc000000bc00000080000000c6000000b0000000ba000000a2000000d4000000fc000000c6000000b0000000bc00000080000000ba000000e2000000d4000000bc00000086000000b0000000fc00000080000000ba000000a2000000d2000000c0000000fc000000b8000000bc000000b800000082000000da000000d20000007e000000bc000000b8000000fc000000b8000000820000009a000000b60000010400000114000000d2000000d4000000d2000000d2000000c0000000b6000000c4000000d4000000d200000114000000d2000000d20000004a000000fc000000ca000000ca000000b20000008a000000b2000000ba000000d8000000fc0000008a0000008a000000b2000000ca000000b2000000ba00000098000000e000000104000000e4000000cc000000a4000000cc000000fc000000c0000000e0000000c4000000a4000000cc000000e4000000cc000000fc00000070000000e0000000dc00000114000000d4000000ac000000fc000000d4000000c0000000e00000009c000000d4000000d4000000ec000000fc000000d400000068000000e0000000dc000000ec000000fc000000d4000000d4000000d4000000c0000000e00000009c000000ac000000fc00000114000000d4000000d400000068000000d6000000b4000000bc0000009a000000bc0000009a000000a200000102000000d6000000b4000000bc0000009a000000bc0000009a000000a200000082000000d600000104000000e4000000c2000000e4000000c2000000f200000100000000d600000104000000e4000000c2000000e4000000c2000000f20000005a000000d6000000dc00000114000000ca000000ec000000f2000000ca00000100000000d6000000dc00000114000000ca000000ec000000f2000000ca00000052000000d6000000dc000000ec000000f200000114000000ca000000ca00000100000000d6000000dc000000ec000000f200000114000000ca000000ca0000005200000100000000dc000000e4000000c4000000bc000000ec000000f40000010000000100000000dc000000e4000000c4000000bc000000ec000000f40000005800000100000000dc000000bc000000ec000000e4000000c4000000f40000010000000100000000dc000000bc000000ec000000e4000000c4000000f40000005800000100000000b4000000ec000000f4000000ec000000f4000000cc0000010000000100000000b4000000ec000000f4000000ec000000f4000000cc000000500000010000000104000001140000011c000001140000011c0000011c000001000000010000000104000001140000011c000001140000011c0000011c00000000⟩,
  ⟨0x100010001000100000000000100010001000000010001, 0x1e000000240000002400000012000000120000001a0000001a0000001e0000001e0000001a0000001a000000120000001c0000001a0000001a000000180000001e000000240000001c0000001a0000001a000000120000001a0000001e0000001e0000001a000000120000001a00000024000000120000001a000000180000001e0000001c000000240000001a0000001a0000001a000000120000001e0000001e000000120000001a0000001a000000240000001a00000012000000180000001800000024000000240000001c0000001c0000001c0000001c00000018000000180000001c0000001c0000001c000000240000001c0000001c0000000c000000240000001e0000001e0000001a000000120000001a0000001a0000001c0000002400000012000000120000001a0000001e0000001a0000001a000000180000001e000000240000001e0000001c000000160000001c00000022000000180000001e0000001c000000160000001c0000001e0000001c00000022000000120000001e0000001e000000240000001c00000016000000220000001c000000180000001e000000160000001c0000001c0000001e000000220000001c000000120000001e0000001e0000001e000000220000001c0000001c0000001c000000180000001e000000160000001600000022000000240000001c0000001c000000120000001e0000001800000018000000160000001c0000001600000016000000240000001e0000001c0000001c00000016000000180000001600000016000000120000001e000000240000001e0000001c000000220000001c00000022000000240000001e00000028000000220000001c0000001e0000001c000000220000000c0000001e0000001e000000240000001c00000022000000220000001c000000240000001e00000022000000280000001c0000001e000000220000001c0000000c0000001e0000001e0000001e00000022000000280000001c0000001c000000240000001e000000220000002200000022000000240000001c0000001c0000000c000000240000001e0000001e0000001c0000001c0000002200000022000000240000002400000022000000220000001c0000001800000022000000220000000c000000240000001e0000001800000022000000220000001c000000220000002400000024000000220000001c000000220000001e0000001c000000220000000c00000024000000180000001e0000002200000022000000220000001c00000024000000240000001c00000022000000220000001e000000220000001c0000000c00000024000000240000002400000028000000280000002800000028000000240000002400000028000000280000002800000024000000280000002800000000⟩]⟩

private def pool : Star.Pool := ⟨[
  ⟨2, ⟨⟨0, 4, ![1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 0, 1, 1, 0]⟩, ⟨80, 0x1000000010000000100000001020000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000102000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010200000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001020000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000102000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001020000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010200000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001020000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010200000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000102000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001020000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010200000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000102000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000000fb⟩⟩⟩,
  ⟨0, ⟨⟨0, 4, ![1, 1, 2, 0, 2, 2, 2, 1, 1, 1, 1, 1, 0, 0, 1]⟩, ⟨80, 0x1000000010000000100000001000000010000000100000001000000010000000100000001000000010000000102000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000000fd⟩⟩⟩]⟩

private theorem valid : fastValid 4 1963 plan = true := by kernel_check_true
private theorem star_ok : pool.fast 4 1963 = true := by kernel_check_true

namespace Representatives

open LocalDoubleCut.Polar.Batch

private def fill := widen 8 1 0

private def blocks := masks 8 1 [
  0x7300f1,
  0x840082]

private def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x110034, fill 0x55417848⟩,
  ⟨fill 0x80008, fill 0x7f807f80⟩,
  ⟨fill 0x220011, fill 0x66425541⟩], [
  ⟨0, 1, fill 0x6721173⟩,
  ⟨0, 2, fill 0x7841982⟩,
  ⟨1, 2, fill 0x5711878⟩]⟩

private theorem noGraph : casesByBlock.test 4 1963 1 blocks = true := by kernel_check_true

private def guard (a b : ℕ) := decide (a < 2) && (lane 8 a blocks == b)

private theorem guard_ok : Pivot.Spaces.Safe 4 1963 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph

end Representatives

open GraphCutSpan.Fixed

private def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0], [(5, 4), (4, 5), (5, 4), (1, 0), (0, 1), (1, 0)]⟩]

private theorem verified : symmetries.all (Symmetry.Action.valid 1963) = true :=
  by kernel_check_true

private def guard := Symmetry.guard symmetries Representatives.guard

private theorem guard_ok : Pivot.Spaces.Safe 4 1963 guard :=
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
private def addr16 : ℕ → ℕ := fun j => match j with
      | 248 => 1
      | _ => 0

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
private def addr20 : ℕ → ℕ := fun j => match j with
      | 135 => 2
      | _ => 0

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

private def five58 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 15, 0, 1, 2, 4, 0, 0, 0, 8, 8, 0, 0, 0], ![true, true, false, true, false, false, true, false, true, true, false, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(11, 4)]⟩
private def entry58 : Sparse.Entry 12 := ⟨scheme58, [0, 1], addr58⟩
private def five57 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 15, 0, 1, 2, 4, 0, 0, 0, 8, 8, 0, 0, 0], ![true, true, false, false, true, true, false, true, false, false, true, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(5, 4), (4, 4), (2, 2), (11, 4)]⟩
private def entry57 : Sparse.Entry 12 := ⟨scheme57, [0], addr57⟩
private def five54 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 15, 0, 1, 2, 4, 0, 0, 0, 8, 8, 0, 0, 0], ![false, true, true, true, true, false, false, true, true, false, false, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], [(4, 4), (2, 4), (5, 0), (5, 2)]⟩
private def entry54 : Sparse.Entry 12 := ⟨scheme54, [0], addr54⟩
private def five52 : LocalDoubleCut.Five.Table 12 := ⟨4, ![0, 0, 15, 0, 1, 2, 4, 0, 0, 0, 8, 8, 0, 0, 0], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], [(5, 4), (3, 4), (6, 4), (4, 4)]⟩
private def entry52 : Sparse.Entry 12 := ⟨scheme52, [0], addr52⟩
private def five51 : LocalDoubleCut.Five.Table 12 := ⟨8, ![0, 0, 15, 0, 1, 2, 4, 0, 0, 0, 8, 8, 0, 0, 0], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]], [(11, 4), (6, 1), (5, 2), (2, 1), (6, 0), (4, 2), (0, 1)]⟩
private def entry51 : Sparse.Entry 12 := ⟨scheme51, [0], addr51⟩
private def frames35 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 10], ![[1], [0], [0, 1], [0, 1], [0], [1], [], [0], [0, 1], [], [1], [1], [], [0, 1], [0]], ⟨![8, 0, 7, 8, 1, 10, 4, 0, 8, 0, 0, 0, 0, 8, 0], ![⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 4], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [1], [0], [], [0, 1], [0, 1], [], [0], [1]], ⟨![14, 1, 0, 15, 0, 12, 4, 1, 15, 0, 6, 6, 0, 15, 1], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 2], ![[0], [0, 1], [1], [1], [0, 1], [0], [], [0, 1], [1], [], [0], [0], [], [1], [0, 1]], ⟨![0, 15, 0, 15, 14, 2, 4, 15, 15, 0, 8, 8, 0, 15, 15], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [1], [0, 1], [0, 1], [1], [0], [], [1], [0, 1], [], [0], [0], [], [0, 1], [1]], ⟨![0, 1, 14, 1, 0, 2, 4, 1, 1, 0, 8, 8, 0, 1, 1], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry35 : Sparse.Entry 8 := ⟨scheme35, [0], addr35⟩

private def frames32 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 4], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [0], [1], [0, 1], [], [], [0, 1], [1], [0]], ⟨![14, 1, 0, 15, 0, 12, 4, 15, 1, 14, 8, 8, 14, 1, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 5], ![[1], [0], [0, 1], [0, 1], [0], [1], [], [0, 1], [0], [1], [], [], [1], [0], [0, 1]], ⟨![2, 0, 13, 2, 1, 0, 4, 2, 0, 2, 8, 8, 2, 0, 2], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 5], ![[1], [0, 1], [0], [0], [0, 1], [1], [], [0], [0, 1], [1], [], [], [1], [0, 1], [0]], ⟨![2, 13, 0, 15, 12, 0, 4, 15, 13, 2, 8, 8, 2, 13, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [1], [0, 1], [0, 1], [1], [0], [], [0, 1], [1], [0], [], [], [0], [1], [0, 1]], ⟨![0, 1, 14, 1, 0, 2, 4, 1, 1, 0, 8, 8, 0, 1, 1], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 2], ![[0], [0, 1], [1], [1], [0, 1], [0], [], [1], [0, 1], [0], [], [], [0], [0, 1], [1]], ⟨![0, 15, 0, 15, 14, 2, 4, 15, 15, 0, 8, 8, 0, 15, 15], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 5], ![[1], [0], [0, 1], [0, 1], [0], [1], [], [0, 1], [0], [1], [], [], [1], [0], [0, 1]], ⟨![2, 1, 12, 3, 0, 0, 4, 3, 1, 2, 8, 8, 2, 1, 3], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry32 : Sparse.Entry 8 := ⟨scheme32, [0], addr32⟩

private def frames27 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 11], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [0], [], [0], [], [1], [0, 1], [1], [0, 1]], ⟨![0, 0, 15, 8, 9, 10, 12, 0, 0, 0, 8, 0, 8, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 5], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [0], [], [0], [], [0, 1], [1], [0, 1], [1]], ⟨![15, 0, 0, 2, 12, 0, 9, 15, 0, 15, 8, 5, 2, 13, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 5], ![[0, 1], [], [0, 1], [1], [0], [1], [0], [0, 1], [], [0, 1], [], [0], [1], [0], [1]], ⟨![3, 0, 12, 2, 0, 0, 5, 3, 0, 3, 8, 9, 2, 1, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 4], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [0], [], [0], [], [1], [0, 1], [1], [0, 1]], ⟨![15, 0, 0, 14, 0, 12, 5, 15, 0, 15, 8, 9, 14, 1, 14], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry27 : Sparse.Entry 8 := ⟨scheme27, [0], addr27⟩

private def frames26 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 11], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [], [0], [0], [], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 15, 8, 9, 10, 12, 0, 0, 0, 8, 0, 8, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [], [0], [0], [], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 15, 1, 0, 3, 5, 0, 0, 0, 8, 9, 1, 1, 1], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry26 : Sparse.Entry 8 := ⟨scheme26, [1], addr26⟩

private def frames25 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 11], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 15, 8, 9, 10, 12, 0, 0, 0, 8, 0, 8, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 10], ![[1], [1], [], [0, 1], [0], [0], [0, 1], [1], [], [], [1], [0], [0, 1], [0, 1], [0]], ⟨![8, 8, 15, 9, 0, 3, 13, 8, 0, 0, 0, 9, 9, 9, 1], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry25 : Sparse.Entry 8 := ⟨scheme25, [1], addr25⟩

private def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 11], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 15, 8, 9, 10, 12, 0, 0, 0, 8, 0, 8, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 15, 0, 1, 0, 12, 10, 0, 0, 15, 7, 9, 1, 14, 14], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 5], ![[], [0], [0], [0, 1], [0, 1], [1], [1], [], [], [0], [0], [0, 1], [0, 1], [1], [1]], ⟨![0, 15, 0, 13, 12, 0, 6, 0, 0, 15, 7, 5, 13, 2, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 5], ![[], [0, 1], [0, 1], [0], [0], [1], [1], [], [], [0, 1], [0, 1], [0], [0], [1], [1]], ⟨![0, 3, 12, 1, 0, 0, 6, 0, 0, 3, 11, 9, 1, 2, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry23 : Sparse.Entry 8 := ⟨scheme23, [0], addr23⟩

private def frames20 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 10], ![[0], [0], [], [], [0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 15, 0, 1, 2, 4, 8, 8, 8, 0, 0, 8, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry20 : Sparse.Entry 8 := ⟨scheme20, [1, 2], addr20⟩

private def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![0, 10], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 15, 0, 1, 2, 4, 8, 8, 8, 0, 0, 8, 8, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry19 : Sparse.Entry 8 := ⟨scheme19, [1], addr19⟩

private def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 10], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 15, 0, 1, 2, 4, 8, 8, 8, 0, 0, 8, 8, 8], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![4, 10], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 15, 1, 0, 3, 5, 8, 8, 8, 0, 1, 9, 9, 9], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry16 : Sparse.Entry 8 := ⟨scheme16, [1, 2], addr16⟩

private def frames11 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [0], [1, 2], [0, 1, 2], [], [2], [0, 1], [1], [0, 2]], ⟨![10, 5, 0, 11, 0, 12, 0, 15, 5, 10, 8, 12, 14, 1, 11], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry11 : Sparse.Entry 4 := ⟨scheme11, [], addr11⟩

private def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 6], ![[0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2], [], [0, 1, 2], [1, 2], [0], [0, 2], [1], [0, 1], [2]], ⟨![10, 5, 0, 11, 0, 12, 0, 0, 10, 5, 7, 3, 1, 14, 4], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry8 : Sparse.Entry 4 := ⟨scheme8, [], addr8⟩

private def frames7 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 10], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [0, 2], [1, 2], [0, 1, 2], [2], [2], [0, 1, 2], [1, 2], [0, 2]], ⟨![14, 1, 0, 15, 0, 12, 4, 7, 9, 6, 0, 0, 6, 9, 7], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry7 : Sparse.Entry 4 := ⟨scheme7, [], addr7⟩

private def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 4, 10], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [2], [0, 2], [0, 2], [2], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 15, 1, 0, 3, 5, 8, 8, 8, 0, 1, 9, 9, 9], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![0, 5, 10], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [2], [0, 2], [0, 2], [2], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 15, 2, 3, 0, 6, 8, 8, 8, 0, 2, 10, 10, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry3 : Sparse.Entry 4 := ⟨scheme3, [1], addr3⟩

private def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 10], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [0, 2], [0, 2], [2], [2], [0, 1, 2], [0, 1, 2], [1, 2], [1, 2]], ⟨![0, 15, 0, 1, 0, 12, 10, 7, 7, 8, 0, 14, 6, 9, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry1 : Sparse.Entry 4 := ⟨scheme1, [], addr1⟩

private theorem shared58 :
    (LocalDoubleCut.Five.sparseTest grid4.rotate 1963 five58 entry58 (pool.extend plan 58) guard 58 &&
    LocalDoubleCut.Five.stackedTest grid4.rotate 1963 five57 entry57 (pool.extend plan 57) guard 57) = true := by kernel_check_true

private theorem ok58 :
    LocalDoubleCut.Five.test grid4.rotate 1963 five58 entry58 (pool.extend plan 58) guard 58 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp shared58).1

private theorem resolved58 : Star.Resolved 4 1963 (pool.extend plan 58) guard 58 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five58
    entry58 (pool.extend plan 58) guard 58 ok58

private theorem ok57 :
    LocalDoubleCut.Five.test grid4.rotate 1963 five57 entry57 (pool.extend plan 57) guard 57 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp shared58).2

private theorem resolved57 : Star.Resolved 4 1963 (pool.extend plan 57) guard 57 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five57
    entry57 (pool.extend plan 57) guard 57 ok57

private theorem shared54 :
    (LocalDoubleCut.Five.stackedTest grid4.rotate 1963 five54 entry54 (pool.extend plan 54) guard 54 &&
    (LocalDoubleCut.Five.stackedTest grid4.rotate 1963 five52 entry52 (pool.extend plan 52) guard 52 &&
    LocalDoubleCut.Five.stackedTest grid4.rotate 1963 five51 entry51 (pool.extend plan 51) guard 51)) = true := by kernel_check_true

private theorem ok54 :
    LocalDoubleCut.Five.test grid4.rotate 1963 five54 entry54 (pool.extend plan 54) guard 54 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp shared54).1

private theorem resolved54 : Star.Resolved 4 1963 (pool.extend plan 54) guard 54 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five54
    entry54 (pool.extend plan 54) guard 54 ok54

private theorem ok52 :
    LocalDoubleCut.Five.test grid4.rotate 1963 five52 entry52 (pool.extend plan 52) guard 52 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).1

private theorem resolved52 : Star.Resolved 4 1963 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five52
    entry52 (pool.extend plan 52) guard 52 ok52

private theorem ok51 :
    LocalDoubleCut.Five.test grid4.rotate 1963 five51 entry51 (pool.extend plan 51) guard 51 = true :=
  by
    apply LocalDoubleCut.Five.test_of_stacked
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).2

private theorem resolved51 : Star.Resolved 4 1963 (pool.extend plan 51) guard 51 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five51
    entry51 (pool.extend plan 51) guard 51 ok51

private theorem shared35 :
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1963 frames35 entry35
      (pool.extend plan 35) guard 35 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1963 frames32 entry32
      (pool.extend plan 32) guard 32) = true := by kernel_check_true

private theorem ok35 :
    LocalDoubleCut.Contraction.test grid4.rotate 1963 frames35 entry35
      (pool.extend plan 35) guard 35 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared35).1

private theorem resolved35 : Star.Resolved 4 1963 (pool.extend plan 35) guard 35 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames35 entry35 (pool.extend plan 35) guard 35 ok35

private theorem ok32 :
    LocalDoubleCut.Contraction.test grid4.rotate 1963 frames32 entry32
      (pool.extend plan 32) guard 32 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared35).2

private theorem resolved32 : Star.Resolved 4 1963 (pool.extend plan 32) guard 32 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames32 entry32 (pool.extend plan 32) guard 32 ok32

private theorem shared27 :
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 1963 frames27 entry27
      (pool.extend plan 27) guard 27 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1963 frames26 entry26
      (pool.extend plan 26) guard 26 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1963 frames25 entry25
      (pool.extend plan 25) guard 25)) &&
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 1963 frames23 entry23
      (pool.extend plan 23) guard 23 &&
    LocalDoubleCut.Contraction.sparseTest grid4.rotate 1963 frames20 entry20
      (pool.extend plan 20) guard 20) &&
    (LocalDoubleCut.Contraction.sparseTest grid4.rotate 1963 frames19 entry19
      (pool.extend plan 19) guard 19 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1963 frames16 entry16
      (pool.extend plan 16) guard 16))) = true := by kernel_check_true

private theorem ok27 :
    LocalDoubleCut.Contraction.test grid4.rotate 1963 frames27 entry27
      (pool.extend plan 27) guard 27 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).1

private theorem resolved27 : Star.Resolved 4 1963 (pool.extend plan 27) guard 27 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames27 entry27 (pool.extend plan 27) guard 27 ok27

private theorem ok26 :
    LocalDoubleCut.Contraction.test grid4.rotate 1963 frames26 entry26
      (pool.extend plan 26) guard 26 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).2).1

private theorem resolved26 : Star.Resolved 4 1963 (pool.extend plan 26) guard 26 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames26 entry26 (pool.extend plan 26) guard 26 ok26

private theorem ok25 :
    LocalDoubleCut.Contraction.test grid4.rotate 1963 frames25 entry25
      (pool.extend plan 25) guard 25 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).2).2

private theorem resolved25 : Star.Resolved 4 1963 (pool.extend plan 25) guard 25 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames25 entry25 (pool.extend plan 25) guard 25 ok25

private theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 1963 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).1).1

private theorem resolved23 : Star.Resolved 4 1963 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

private theorem ok20 :
    LocalDoubleCut.Contraction.test grid4.rotate 1963 frames20 entry20
      (pool.extend plan 20) guard 20 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).1).2

private theorem resolved20 : Star.Resolved 4 1963 (pool.extend plan 20) guard 20 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames20 entry20 (pool.extend plan 20) guard 20 ok20

private theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 1963 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).2).1

private theorem resolved19 : Star.Resolved 4 1963 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

private theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 1963 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).2).2

private theorem resolved16 : Star.Resolved 4 1963 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

private theorem shared11 :
    ((LocalDoubleCut.Contraction.sparseTest grid4.rotate 1963 frames11 entry11
      (pool.extend plan 11) guard 11 &&
    LocalDoubleCut.Contraction.sparseTest grid4.rotate 1963 frames8 entry8
      (pool.extend plan 8) guard 8) &&
    (LocalDoubleCut.Contraction.sparseTest grid4.rotate 1963 frames7 entry7
      (pool.extend plan 7) guard 7 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1963 frames3 entry3
      (pool.extend plan 3) guard 3 &&
    LocalDoubleCut.Contraction.sparseTest grid4.rotate 1963 frames1 entry1
      (pool.extend plan 1) guard 1))) = true := by kernel_check_true

private theorem ok11 :
    LocalDoubleCut.Contraction.test grid4.rotate 1963 frames11 entry11
      (pool.extend plan 11) guard 11 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared11).1).1

private theorem resolved11 : Star.Resolved 4 1963 (pool.extend plan 11) guard 11 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames11 entry11 (pool.extend plan 11) guard 11 ok11

private theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 1963 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared11).1).2

private theorem resolved8 : Star.Resolved 4 1963 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

private theorem ok7 :
    LocalDoubleCut.Contraction.test grid4.rotate 1963 frames7 entry7
      (pool.extend plan 7) guard 7 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared11).2).1

private theorem resolved7 : Star.Resolved 4 1963 (pool.extend plan 7) guard 7 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames7 entry7 (pool.extend plan 7) guard 7 ok7

private theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 1963 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared11).2).2).1

private theorem resolved3 : Star.Resolved 4 1963 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

private theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 1963 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared11).2).2).2

private theorem resolved1 : Star.Resolved 4 1963 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

private def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [], addr1⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [1], addr3⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [], addr8⟩⟩
  | 11 => ⟨4, some ⟨scheme11, [], addr11⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [1, 2], addr16⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [1], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [1, 2], addr20⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [1], addr25⟩⟩
  | 26 => ⟨8, some ⟨scheme26, [1], addr26⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0], addr27⟩⟩
  | 32 => ⟨8, some ⟨scheme32, [0], addr32⟩⟩
  | 35 => ⟨8, some ⟨scheme35, [0], addr35⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 57 => ⟨12, some ⟨scheme57, [0], addr57⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0, 1], addr58⟩⟩
  | _ => ⟨0, none⟩

private def hints : Guide := #[0x2]

private def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0], [(5, 4), (4, 5), (5, 4), (1, 0), (0, 1), (1, 0)]⟩
private theorem descent0_ok : descent0.valid 1963 = true := by kernel_check_true

private def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 2, 1, 3, 1, 0, 2], [(7, 4), (6, 4), (4, 5), (5, 4), (2, 3), (2, 1), (2, 0), (1, 2), (2, 1), (0, 3), (0, 1), (1, 0)]⟩
private theorem descent1_ok : descent1.valid 1963 = true := by kernel_check_true

private def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 2], [(7, 5), (6, 5), (4, 5), (2, 0), (0, 3), (0, 2), (2, 0)]⟩
private theorem descent2_ok : descent2.valid 1963 = true := by kernel_check_true

private theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 1963 (pool.extend plan p) guard p) ∨ Star.Redirect 4 1963 (pool.extend plan p) p) 0 :=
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

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 1963) :=
  Star.checked_of_descent (Archive.dims4 1963 (by decide) (by decide))
    patterns4 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid4.rotate) layout4.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot4_1963

namespace Levine.ChartWalshPrice.SignedPivot4_1757

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨48, [
  ⟨0x10000000100000001000000010000000100000001000000010000, 0x18000000180000001800000020000000180000001800000010000000180000001800000018000000180000000c00000018000000180000001000000018000000180000001c0000001c00000020000000180000001c0000001400000018000000180000001c0000001c00000008000000180000001c00000014000000180000001400000014000000100000002000000014000000140000001000000010000000140000001400000010000000100000001400000014000000100000001000000014000000180000001400000020000000140000001800000014000000100000001400000018000000140000001000000014000000180000001400000010000000180000001c000000180000001c0000001c000000200000001400000018000000180000001c000000180000001c0000001c000000080000001400000018000000140000001c000000180000001800000018000000200000001400000014000000140000001c0000001800000018000000180000000c0000001400000014000000180000001400000014000000180000001400000020000000100000001400000018000000140000001400000018000000140000000c0000001000000014000000140000001400000014000000140000001000000020000000100000001000000014000000140000001400000014000000100000001000000010000000100000001400000020000000140000001800000018000000140000001000000014000000140000000c000000140000001800000018000000140000001000000014000000100000002000000014000000140000001400000014000000100000001000000010000000100000001400000014000000140000001400000010000000100000001c00000020000000180000001c000000180000001c00000014000000180000001c00000008000000180000001c000000180000001c000000140000001800000018000000200000001800000018000000140000001c0000001400000014000000180000000c0000001800000018000000140000001c00000014000000140000001800000018000000180000001800000018000000180000001000000020000000180000001800000018000000180000001800000018000000100000000c000000180000001c0000001c00000018000000180000001c0000001400000020000000180000001c0000001c00000018000000180000001c00000014000000080000001c0000001c00000018000000200000001c0000001c00000018000000200000001c0000001c00000018000000200000001c0000001c00000018000000040000001c000000200000001c000000200000001c000000200000001c000000200000001c000000200000001c000000200000001c000000200000001c00000000⟩,
  ⟨0x27005500000012000d0015002000000027005500020000000d0015002e, 0x65400000550000005d400000678000006080000059c000003f00000055c00000654000005500000060c00000288000006080000059c000003f8000005140000065400000674000006f80000067800000608000006c0000005140000055c0000065400000674000007300000016400000608000006c00000051c00000514000005880000051c000003d8000006c000000530000004780000045400000360000005880000051c0000041000000360000005300000047800000474000003180000058800000640000004fc000006c0000005300000059c000005780000036000000588000006400000053400000360000005300000059c00000598000003180000062000000668000005d800000690000006f80000067800000518000005380000062800000620000005d80000069000000730000001940000051800000538000004fc00000668000005d80000056c000005d40000067800000518000004140000050400000620000005d80000056c0000060c000002b800000518000004140000062c0000046c000005000000056c000004fc00000678000003f4000004600000063000000424000005000000056c00000534000002b8000003f400000460000005740000051c0000050000000448000003dc000006cc000004600000033c00000578000004f800000500000004480000041000000390000004600000033c000004fc000006a80000044c0000050400000578000003b8000003f400000460000005340000036c0000044c000005040000059800000370000003f40000046000000490000007cc000004e0000004380000050c00000468000004ac0000033c000004ac00000490000004e0000004380000051000000444000004ac0000033c000006f80000067800000570000005900000056c000005b4000004cc0000058400000730000002480000057000000590000005740000056c000004cc00000584000005d4000006a8000005700000046c00000448000005b4000004cc000004600000060c0000036c000005700000046c000004500000056c000004cc000004600000063c0000058400000554000004c400000588000004d0000003d8000006780000063c000005840000055c0000047c00000588000004d000000410000003200000063c000006a800000678000004c400000588000005f4000004fc000006780000063c000006a8000006800000047c00000588000005f400000534000001fc00000714000006a800000554000006c0000006ac000005a8000005d40000067800000714000006a80000055c00000678000006ac000005a80000060c0000012400000714000007cc00000678000006c0000006ac000006cc000006f80000067800000714000007cc0000068000000678000006ac000006cc0000073000000000⟩]⟩

private def pool : Star.Pool := ⟨[
  ]⟩

private theorem valid : fastValid 4 1757 plan = true := by kernel_check_true
private theorem star_ok : pool.fast 4 1757 = true := by kernel_check_true

namespace Representatives

open LocalDoubleCut.Polar.Batch

private def fill := widen 8 0 0

private def blocks := masks 8 0 [
  ]

private def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x31, fill 0x5501⟩,
  ⟨fill 0xc8, fill 0x780⟩,
  ⟨fill 0x80, fill 0x6610⟩], [
  ⟨0, 1, fill 0x4e50⟩,
  ⟨0, 2, fill 0x780⟩,
  ⟨1, 2, fill 0x4d01⟩]⟩

private theorem noGraph : casesByBlock.test 4 1757 0 blocks = true := by kernel_check_true

private def guard (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

private theorem guard_ok : Pivot.Spaces.Safe 4 1757 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph

end Representatives

open GraphCutSpan.Fixed

private def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩]

private theorem verified : symmetries.all (Symmetry.Action.valid 1757) = true :=
  by kernel_check_true

private def guard := Symmetry.guard symmetries Representatives.guard

private theorem guard_ok : Pivot.Spaces.Safe 4 1757 guard :=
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

private def five57 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 14, 0, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![true, true, false, false, true, true, false, true, false, false, true, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry57 : Sparse.Entry 12 := ⟨scheme57, [0], addr57⟩
private def five56 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 14, 0, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![true, false, true, true, false, true, false, true, false, true, false, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry56 : Sparse.Entry 12 := ⟨scheme56, [0], addr56⟩
private def five55 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 1, 0, 14, 0, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![true, false, true, false, true, false, true, false, true, false, true, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry55 : Sparse.Entry 12 := ⟨scheme55, [0], addr55⟩
private def five53 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 1, 0, 14, 0, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![false, true, true, false, false, true, true, false, false, true, true, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry53 : Sparse.Entry 12 := ⟨scheme53, [0], addr53⟩
private def five52 : LocalDoubleCut.Five.Table 12 := ⟨4, ![0, 0, 1, 0, 14, 0, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry52 : Sparse.Entry 12 := ⟨scheme52, [0], addr52⟩
private def five51 : LocalDoubleCut.Five.Table 12 := ⟨8, ![0, 0, 1, 0, 14, 0, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry51 : Sparse.Entry 12 := ⟨scheme51, [0], addr51⟩
private def frames30 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 7], ![[1], [0], [0, 1], [1], [], [0, 1], [0], [1], [], [0, 1], [0], [], [1], [0], [0, 1]], ⟨![0, 2, 3, 0, 14, 2, 0, 0, 0, 14, 14, 4, 4, 10, 10], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 3], ![[1], [0], [0, 1], [1], [], [0, 1], [0], [1], [], [0, 1], [0], [], [1], [0], [0, 1]], ⟨![0, 0, 1, 0, 14, 0, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry30 : Sparse.Entry 8 := ⟨scheme30, [0], addr30⟩

private def frames29 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 9], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [], [0], [1], [0, 1], [], [0], [1], [0, 1]], ⟨![14, 12, 3, 0, 0, 12, 0, 0, 14, 0, 14, 4, 10, 4, 10], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 8], ![[1], [0], [0, 1], [], [1], [0], [0, 1], [], [1], [0], [0, 1], [], [1], [0], [0, 1]], ⟨![0, 0, 1, 0, 14, 0, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry29 : Sparse.Entry 8 := ⟨scheme29, [0], addr29⟩

private def frames25 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 7], ![[1], [1], [], [0, 1], [0], [0], [0, 1], [1], [], [], [1], [0], [0, 1], [0, 1], [0]], ⟨![0, 0, 1, 14, 0, 14, 12, 0, 0, 12, 12, 10, 10, 6, 6], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![1, 3], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [0], [], [], [0], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 1, 0, 14, 0, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry25 : Sparse.Entry 8 := ⟨scheme25, [0], addr25⟩

private def frames24 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 8], ![[1], [], [1], [0, 1], [0], [0, 1], [0], [], [1], [], [1], [0, 1], [0], [0, 1], [0]], ⟨![0, 0, 1, 14, 0, 14, 12, 0, 0, 12, 12, 10, 10, 6, 6], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 11], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [], [0], [], [0], [1], [0, 1], [1], [0, 1]], ⟨![1, 0, 0, 4, 11, 4, 7, 0, 1, 12, 13, 0, 1, 12, 13], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry24 : Sparse.Entry 8 := ⟨scheme24, [0], addr24⟩

private def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 3], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 1, 0, 14, 0, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 4], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 1, 0, 14, 0, 15, 13, 0, 0, 13, 13, 10, 10, 7, 7], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry23 : Sparse.Entry 8 := ⟨scheme23, [1], addr23⟩

private def frames21 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 7], ![[0], [], [0], [0], [], [0], [], [1], [0, 1], [1], [0, 1], [0, 1], [1], [0, 1], [1]], ⟨![0, 0, 1, 0, 14, 0, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![5, 7], ![[0], [], [0], [0], [], [0], [], [1], [0, 1], [1], [0, 1], [0, 1], [1], [0, 1], [1]], ⟨![0, 0, 1, 0, 14, 0, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry21 : Sparse.Entry 8 := ⟨scheme21, [0], addr21⟩

private def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![2, 2, 1, 2, 14, 0, 0, 0, 2, 14, 12, 6, 4, 8, 10], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 1, 0, 14, 0, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry19 : Sparse.Entry 8 := ⟨scheme19, [0], addr19⟩

private def frames18 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![14, 0, 15, 0, 0, 0, 12, 0, 14, 12, 2, 4, 10, 8, 6], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![1, 0, 0, 0, 15, 0, 3, 0, 1, 12, 13, 4, 5, 8, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry18 : Sparse.Entry 8 := ⟨scheme18, [0], addr18⟩

private def frames17 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![6, 7], ![[], [0], [0], [], [], [0], [0], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1]], ⟨![0, 2, 3, 0, 14, 2, 0, 0, 0, 14, 14, 4, 4, 10, 10], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 7], ![[], [0], [0], [], [], [0], [0], [1], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 1, 0, 14, 0, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry17 : Sparse.Entry 8 := ⟨scheme17, [1, 0], addr17⟩

private def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![4, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 1, 14, 0, 14, 12, 0, 0, 12, 12, 10, 10, 6, 6], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![3, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 1, 0, 14, 0, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![5, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 1, 0, 14, 0, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry16 : Sparse.Entry 8 := ⟨scheme16, [1], addr16⟩

private def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 2, 3], ![[0, 1], [0], [1], [2], [0, 1, 2], [0, 2], [1, 2], [], [0, 1], [0], [1], [2], [0, 1, 2], [0, 2], [1, 2]], ⟨![1, 0, 0, 0, 15, 0, 3, 0, 1, 12, 13, 4, 5, 8, 9], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry8 : Sparse.Entry 4 := ⟨scheme8, [], addr8⟩

private def frames5 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 6, 7], ![[0, 1], [1], [0], [0, 1], [], [0], [1], [2], [0, 1, 2], [1, 2], [0, 2], [0, 1, 2], [2], [0, 2], [1, 2]], ⟨![3, 2, 0, 3, 14, 1, 0, 0, 3, 14, 13, 7, 4, 9, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![1, 3, 7], ![[1], [0], [0, 1], [1], [], [0, 1], [0], [2], [1, 2], [0, 2], [0, 1, 2], [1, 2], [2], [0, 1, 2], [0, 2]], ⟨![0, 0, 1, 0, 14, 0, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry5 : Sparse.Entry 4 := ⟨scheme5, [0], addr5⟩

private def frames4 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 2, 7], ![[0, 1], [0], [1], [], [0, 1], [0], [1], [2], [0, 1, 2], [0, 2], [1, 2], [2], [0, 1, 2], [0, 2], [1, 2]], ⟨![1, 0, 0, 0, 15, 0, 3, 0, 1, 12, 13, 4, 5, 8, 9], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 5, 7], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], ⟨![14, 0, 15, 0, 0, 0, 12, 0, 14, 12, 2, 4, 10, 8, 6], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry4 : Sparse.Entry 4 := ⟨scheme4, [0], addr4⟩

private def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 3, 7], ![[0], [0], [], [1], [0, 1], [0, 1], [1], [2], [0, 2], [0, 2], [2], [1, 2], [0, 1, 2], [0, 1, 2], [1, 2]], ⟨![0, 0, 1, 0, 14, 0, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![1, 4, 7], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [2], [0, 2], [0, 2], [2], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 1, 14, 0, 14, 12, 0, 0, 12, 12, 10, 10, 6, 6], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![3, 4, 7], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [2], [0, 1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [1, 2], [0, 2]], ⟨![14, 14, 1, 0, 0, 14, 2, 0, 14, 2, 12, 4, 10, 6, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry3 : Sparse.Entry 4 := ⟨scheme3, [0], addr3⟩

private def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 3, 7], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], ⟨![1, 0, 0, 0, 15, 0, 3, 0, 1, 12, 13, 4, 5, 8, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![4, 5, 7], ![[0, 1], [], [0, 1], [1], [0], [1], [0], [2], [0, 1, 2], [2], [0, 1, 2], [1, 2], [0, 2], [1, 2], [0, 2]], ⟨![14, 0, 15, 0, 0, 0, 12, 0, 14, 12, 2, 4, 10, 8, 6], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry2 : Sparse.Entry 4 := ⟨scheme2, [0], addr2⟩

private def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 3, 7], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 0, 1, 0, 14, 0, 2, 0, 0, 12, 12, 4, 4, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 4, 7], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 1, 0, 14, 0, 15, 13, 0, 0, 13, 13, 10, 10, 7, 7], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry1 : Sparse.Entry 4 := ⟨scheme1, [1], addr1⟩

private theorem shared57 :
    (LocalDoubleCut.Five.sparseTest grid4.rotate 1757 five57 entry57 (pool.extend plan 57) guard 57 &&
    (LocalDoubleCut.Five.sparseTest grid4.rotate 1757 five56 entry56 (pool.extend plan 56) guard 56 &&
    LocalDoubleCut.Five.sparseTest grid4.rotate 1757 five55 entry55 (pool.extend plan 55) guard 55)) = true := by kernel_check_true

private theorem ok57 :
    LocalDoubleCut.Five.test grid4.rotate 1757 five57 entry57 (pool.extend plan 57) guard 57 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp shared57).1

private theorem resolved57 : Star.Resolved 4 1757 (pool.extend plan 57) guard 57 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five57
    entry57 (pool.extend plan 57) guard 57 ok57

private theorem ok56 :
    LocalDoubleCut.Five.test grid4.rotate 1757 five56 entry56 (pool.extend plan 56) guard 56 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared57).2).1

private theorem resolved56 : Star.Resolved 4 1757 (pool.extend plan 56) guard 56 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five56
    entry56 (pool.extend plan 56) guard 56 ok56

private theorem ok55 :
    LocalDoubleCut.Five.test grid4.rotate 1757 five55 entry55 (pool.extend plan 55) guard 55 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared57).2).2

private theorem resolved55 : Star.Resolved 4 1757 (pool.extend plan 55) guard 55 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five55
    entry55 (pool.extend plan 55) guard 55 ok55

private theorem shared53 :
    (LocalDoubleCut.Five.sparseTest grid4.rotate 1757 five53 entry53 (pool.extend plan 53) guard 53 &&
    (LocalDoubleCut.Five.sparseTest grid4.rotate 1757 five52 entry52 (pool.extend plan 52) guard 52 &&
    LocalDoubleCut.Five.sparseTest grid4.rotate 1757 five51 entry51 (pool.extend plan 51) guard 51)) = true := by kernel_check_true

private theorem ok53 :
    LocalDoubleCut.Five.test grid4.rotate 1757 five53 entry53 (pool.extend plan 53) guard 53 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp shared53).1

private theorem resolved53 : Star.Resolved 4 1757 (pool.extend plan 53) guard 53 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five53
    entry53 (pool.extend plan 53) guard 53 ok53

private theorem ok52 :
    LocalDoubleCut.Five.test grid4.rotate 1757 five52 entry52 (pool.extend plan 52) guard 52 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared53).2).1

private theorem resolved52 : Star.Resolved 4 1757 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five52
    entry52 (pool.extend plan 52) guard 52 ok52

private theorem ok51 :
    LocalDoubleCut.Five.test grid4.rotate 1757 five51 entry51 (pool.extend plan 51) guard 51 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared53).2).2

private theorem resolved51 : Star.Resolved 4 1757 (pool.extend plan 51) guard 51 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five51
    entry51 (pool.extend plan 51) guard 51 ok51

private theorem shared30 :
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1757 frames30 entry30
      (pool.extend plan 30) guard 30 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1757 frames29 entry29
      (pool.extend plan 29) guard 29) = true := by kernel_check_true

private theorem ok30 :
    LocalDoubleCut.Contraction.test grid4.rotate 1757 frames30 entry30
      (pool.extend plan 30) guard 30 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared30).1

private theorem resolved30 : Star.Resolved 4 1757 (pool.extend plan 30) guard 30 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames30 entry30 (pool.extend plan 30) guard 30 ok30

private theorem ok29 :
    LocalDoubleCut.Contraction.test grid4.rotate 1757 frames29 entry29
      (pool.extend plan 29) guard 29 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared30).2

private theorem resolved29 : Star.Resolved 4 1757 (pool.extend plan 29) guard 29 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames29 entry29 (pool.extend plan 29) guard 29 ok29

private theorem shared25 :
    (((LocalDoubleCut.Contraction.stackedTest grid4.rotate 1757 frames25 entry25
      (pool.extend plan 25) guard 25 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1757 frames24 entry24
      (pool.extend plan 24) guard 24) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1757 frames23 entry23
      (pool.extend plan 23) guard 23 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1757 frames21 entry21
      (pool.extend plan 21) guard 21)) &&
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 1757 frames19 entry19
      (pool.extend plan 19) guard 19 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1757 frames18 entry18
      (pool.extend plan 18) guard 18) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1757 frames17 entry17
      (pool.extend plan 17) guard 17 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1757 frames16 entry16
      (pool.extend plan 16) guard 16))) = true := by kernel_check_true

private theorem ok25 :
    LocalDoubleCut.Contraction.test grid4.rotate 1757 frames25 entry25
      (pool.extend plan 25) guard 25 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).1).1

private theorem resolved25 : Star.Resolved 4 1757 (pool.extend plan 25) guard 25 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames25 entry25 (pool.extend plan 25) guard 25 ok25

private theorem ok24 :
    LocalDoubleCut.Contraction.test grid4.rotate 1757 frames24 entry24
      (pool.extend plan 24) guard 24 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).1).2

private theorem resolved24 : Star.Resolved 4 1757 (pool.extend plan 24) guard 24 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames24 entry24 (pool.extend plan 24) guard 24 ok24

private theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 1757 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).2).1

private theorem resolved23 : Star.Resolved 4 1757 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

private theorem ok21 :
    LocalDoubleCut.Contraction.test grid4.rotate 1757 frames21 entry21
      (pool.extend plan 21) guard 21 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).2).2

private theorem resolved21 : Star.Resolved 4 1757 (pool.extend plan 21) guard 21 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames21 entry21 (pool.extend plan 21) guard 21 ok21

private theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 1757 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).1).1

private theorem resolved19 : Star.Resolved 4 1757 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

private theorem ok18 :
    LocalDoubleCut.Contraction.test grid4.rotate 1757 frames18 entry18
      (pool.extend plan 18) guard 18 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).1).2

private theorem resolved18 : Star.Resolved 4 1757 (pool.extend plan 18) guard 18 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames18 entry18 (pool.extend plan 18) guard 18 ok18

private theorem ok17 :
    LocalDoubleCut.Contraction.test grid4.rotate 1757 frames17 entry17
      (pool.extend plan 17) guard 17 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).2).1

private theorem resolved17 : Star.Resolved 4 1757 (pool.extend plan 17) guard 17 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames17 entry17 (pool.extend plan 17) guard 17 ok17

private theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 1757 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).2).2

private theorem resolved16 : Star.Resolved 4 1757 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

private theorem shared8 :
    ((LocalDoubleCut.Contraction.sparseTest grid4.rotate 1757 frames8 entry8
      (pool.extend plan 8) guard 8 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1757 frames5 entry5
      (pool.extend plan 5) guard 5 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1757 frames4 entry4
      (pool.extend plan 4) guard 4)) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1757 frames3 entry3
      (pool.extend plan 3) guard 3 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1757 frames2 entry2
      (pool.extend plan 2) guard 2 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1757 frames1 entry1
      (pool.extend plan 1) guard 1))) = true := by kernel_check_true

private theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 1757 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).1).1

private theorem resolved8 : Star.Resolved 4 1757 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

private theorem ok5 :
    LocalDoubleCut.Contraction.test grid4.rotate 1757 frames5 entry5
      (pool.extend plan 5) guard 5 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).1).2).1

private theorem resolved5 : Star.Resolved 4 1757 (pool.extend plan 5) guard 5 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames5 entry5 (pool.extend plan 5) guard 5 ok5

private theorem ok4 :
    LocalDoubleCut.Contraction.test grid4.rotate 1757 frames4 entry4
      (pool.extend plan 4) guard 4 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).1).2).2

private theorem resolved4 : Star.Resolved 4 1757 (pool.extend plan 4) guard 4 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames4 entry4 (pool.extend plan 4) guard 4 ok4

private theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 1757 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).2).1

private theorem resolved3 : Star.Resolved 4 1757 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

private theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 1757 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).2).2).1

private theorem resolved2 : Star.Resolved 4 1757 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2

private theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 1757 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).2).2).2

private theorem resolved1 : Star.Resolved 4 1757 (pool.extend plan 1) guard 1 :=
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
  | 16 => ⟨8, some ⟨scheme16, [1], addr16⟩⟩
  | 17 => ⟨8, some ⟨scheme17, [1, 0], addr17⟩⟩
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
private theorem descent0_ok : descent0.valid 1757 = true := by kernel_check_true

private def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 1, 3, 1, 0, 2], [(7, 3), (6, 3), (1, 3)]⟩
private theorem descent1_ok : descent1.valid 1757 = true := by kernel_check_true

private def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(7, 6), (6, 7), (6, 5), (6, 3), (7, 6), (1, 3), (1, 2)]⟩
private theorem descent2_ok : descent2.valid 1757 = true := by kernel_check_true

private def descent3 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 0, 2, 1, 3, 1, 0, 2, 3, 1, 0], [(7, 6), (7, 3), (6, 7), (6, 5), (6, 3), (7, 6), (2, 3), (1, 2)]⟩
private theorem descent3_ok : descent3.valid 1757 = true := by kernel_check_true

private theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 1757 (pool.extend plan p) guard p) ∨ Star.Redirect 4 1757 (pool.extend plan p) p) 0 :=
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

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 1757) :=
  Star.checked_of_descent (Archive.dims4 1757 (by decide) (by decide))
    patterns4 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid4.rotate) layout4.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot4_1757

namespace Levine.ChartWalshPrice.SignedPivot4_1971

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨48, [
  ⟨0x10000000100000001000000010000000100000001000000010000, 0x14000000200000001400000010000000100000001400000010000000140000001400000010000000140000001000000010000000140000001000000014000000140000002000000010000000140000001400000010000000100000001400000014000000100000001000000014000000140000001000000010000000140000001800000020000000180000001800000018000000180000001000000018000000180000000c000000180000001800000018000000180000001000000018000000100000002000000014000000140000001400000014000000100000001000000010000000100000001400000014000000140000001400000010000000100000001c000000200000001400000018000000140000001800000014000000180000001c000000080000001400000018000000140000001800000014000000180000001400000020000000100000001400000010000000140000001400000010000000140000001000000010000000140000001000000014000000140000001000000018000000200000001800000018000000140000001c0000001400000014000000180000000c0000001800000018000000140000001c00000014000000140000001800000020000000140000001c00000018000000180000001400000014000000180000000c000000140000001c000000180000001800000014000000140000001800000018000000140000001400000014000000140000001000000020000000180000001800000014000000140000001400000014000000100000000c00000018000000200000001800000018000000180000001800000018000000200000001800000020000000180000001800000018000000180000001800000008000000180000001c0000001c00000018000000180000001c0000001400000020000000180000001c0000001c00000018000000180000001c0000001400000008000000180000001c000000180000001c0000001c000000180000001400000020000000180000001c000000180000001c0000001c0000001800000014000000080000001c0000001c0000001800000018000000140000001c00000018000000200000001c0000001c0000001800000018000000140000001c00000018000000080000001c0000001c000000140000001c000000180000001800000018000000200000001c0000001c000000140000001c000000180000001800000018000000080000001c00000018000000180000001c000000180000001c00000014000000200000001c00000018000000180000001c000000180000001c00000014000000080000001c000000200000001c000000200000001c000000200000001c000000200000001c000000200000001c000000200000001c000000200000001c00000000⟩,
  ⟨0x1000300010003000000000000000000010003000100030000, 0x340000004c000000300000002000000028000000280000002c00000034000000340000002c000000300000002000000028000000280000002c00000034000000340000004c000000280000002800000030000000200000002c00000034000000340000002c000000280000002800000030000000200000002c0000003400000034000000400000003c000000380000003c000000380000002400000030000000340000001c0000003c000000380000003c0000003800000024000000300000002400000040000000340000003000000034000000300000002400000020000000240000002000000034000000300000003400000030000000240000002000000040000000400000002c000000340000002c00000034000000300000003000000040000000180000002c000000340000002c0000003400000030000000300000003400000040000000240000002c000000240000002c00000034000000200000003400000020000000240000002c000000240000002c000000340000002000000038000000400000003c0000003c0000003400000044000000300000002800000038000000180000003c0000003c00000034000000440000003000000028000000380000004000000034000000440000003c0000003c0000003000000028000000380000001800000034000000440000003c0000003c000000300000002800000034000000340000002c000000280000002c00000028000000240000004400000034000000340000002c000000280000002c0000002800000024000000240000003400000040000000340000003000000034000000300000003400000040000000340000004000000034000000300000003400000030000000340000001c000000340000003800000044000000380000003c000000400000002c00000040000000340000003800000044000000380000003c000000400000002c0000001400000034000000380000003c0000004000000044000000380000002c0000004000000034000000380000003c0000004000000044000000380000002c00000014000000400000003800000034000000340000002c0000003c0000003800000040000000400000003800000034000000340000002c0000003c000000380000001800000040000000380000002c0000003c0000003400000034000000380000004000000040000000380000002c0000003c0000003400000034000000380000001800000040000000300000003c000000440000003c00000044000000300000004000000040000000300000003c000000440000003c0000004400000030000000100000004000000040000000440000004c000000440000004c00000040000000400000004000000040000000440000004c000000440000004c0000004000000000⟩,
  ⟨0x100010001000100010001000100010001000100010001000100010001, 0x30000000400000003000000020000000280000002800000028000000280000003000000020000000300000002000000028000000280000002800000028000000300000004000000028000000280000003000000020000000280000002800000030000000200000002800000028000000300000002000000028000000280000003800000040000000380000003000000038000000300000002800000030000000380000001800000038000000300000003800000030000000280000003000000028000000400000003000000028000000300000002800000028000000200000002800000020000000300000002800000030000000280000002800000020000000400000004000000030000000300000003000000030000000300000003000000040000000100000003000000030000000300000003000000030000000300000003000000040000000280000002800000028000000280000003000000020000000300000002000000028000000280000002800000028000000300000002000000038000000400000003800000030000000300000003800000030000000280000003800000018000000380000003000000030000000380000003000000028000000380000004000000030000000380000003800000030000000300000002800000038000000180000003000000038000000380000003000000030000000280000003800000030000000300000002800000030000000280000002800000040000000380000003000000030000000280000003000000028000000280000001800000038000000400000003800000030000000380000003000000038000000400000003800000040000000380000003000000038000000300000003800000010000000380000003800000040000000300000003800000038000000300000004000000038000000380000004000000030000000380000003800000030000000100000003800000038000000380000003800000040000000300000003000000040000000380000003800000038000000380000004000000030000000300000001000000040000000380000003800000030000000300000003800000038000000400000004000000038000000380000003000000030000000380000003800000010000000400000003800000030000000380000003800000030000000380000004000000040000000380000003000000038000000380000003000000038000000100000004000000030000000380000003800000038000000380000003000000040000000400000003000000038000000380000003800000038000000300000001000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000000⟩]⟩

private def pool : Star.Pool := ⟨[
  ]⟩

private theorem valid : fastValid 4 1971 plan = true := by kernel_check_true
private theorem star_ok : pool.fast 4 1971 = true := by kernel_check_true

namespace Representatives

open LocalDoubleCut.Polar.Batch

private def fill := widen 8 0 0

private def blocks := masks 8 0 [
  ]

private def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0xd1, fill 0x4b01⟩,
  ⟨fill 0xe2, fill 0x7802⟩,
  ⟨fill 0xf4, fill 0x6608⟩], [
  ⟨0, 1, fill 0x62fc⟩,
  ⟨0, 2, fill 0x68f6⟩,
  ⟨1, 2, fill 0x4a81⟩]⟩

private theorem noGraph : casesByBlock.test 4 1971 0 blocks = true := by kernel_check_true

private def guard (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

private theorem guard_ok : Pivot.Spaces.Safe 4 1971 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph

end Representatives

open GraphCutSpan.Fixed

private def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩]

private theorem verified : symmetries.all (Symmetry.Action.valid 1971) = true :=
  by kernel_check_true

private def guard := Symmetry.guard symmetries Representatives.guard

private theorem guard_ok : Pivot.Spaces.Safe 4 1971 guard :=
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

private def five58 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 15, 0, 1, 2, 4, 0, 0, 8, 8, 8, 8, 0, 0], ![true, true, false, true, false, false, true, false, true, true, false, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry58 : Sparse.Entry 12 := ⟨scheme58, [0], addr58⟩
private def five56 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 15, 0, 1, 2, 4, 0, 0, 8, 8, 8, 8, 0, 0], ![true, false, true, true, false, true, false, true, false, true, false, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry56 : Sparse.Entry 12 := ⟨scheme56, [0], addr56⟩
private def five55 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 15, 0, 1, 2, 4, 0, 0, 8, 8, 8, 8, 0, 0], ![true, false, true, false, true, false, true, false, true, false, true, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry55 : Sparse.Entry 12 := ⟨scheme55, [0], addr55⟩
private def five54 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 15, 0, 1, 2, 4, 0, 0, 8, 8, 8, 8, 0, 0], ![false, true, true, true, true, false, false, true, true, false, false, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry54 : Sparse.Entry 12 := ⟨scheme54, [0], addr54⟩
private def five52 : LocalDoubleCut.Five.Table 12 := ⟨4, ![0, 0, 15, 0, 1, 2, 4, 0, 0, 8, 8, 8, 8, 0, 0], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry52 : Sparse.Entry 12 := ⟨scheme52, [0], addr52⟩
private def five51 : LocalDoubleCut.Five.Table 12 := ⟨8, ![0, 0, 15, 0, 1, 2, 4, 0, 0, 8, 8, 8, 8, 0, 0], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]], [(14, 4)]⟩
private def entry51 : Sparse.Entry 12 := ⟨scheme51, [0], addr51⟩
private def frames32 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 7], ![[0, 1], [0], [1], [1], [0], [0, 1], [], [1], [0], [0, 1], [], [], [0, 1], [0], [1]], ⟨![0, 0, 15, 0, 1, 2, 4, 0, 0, 8, 8, 8, 8, 0, 0], ![⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 8], ![[0, 1], [1], [0], [0], [1], [0, 1], [], [0], [1], [0, 1], [], [], [0, 1], [1], [0]], ⟨![15, 0, 0, 15, 1, 13, 4, 15, 0, 7, 8, 8, 7, 0, 15], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry32 : Sparse.Entry 8 := ⟨scheme32, [0], addr32⟩

private def frames31 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 8], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [0], [1], [], [0, 1], [], [0, 1], [0], [1]], ⟨![0, 0, 15, 0, 1, 2, 4, 0, 0, 8, 8, 8, 8, 0, 0], ![⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 7], ![[0, 1], [1], [0], [1], [0], [], [0, 1], [1], [0], [], [0, 1], [], [0, 1], [1], [0]], ⟨![15, 0, 0, 0, 14, 2, 11, 0, 15, 8, 7, 8, 7, 0, 15], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry31 : Sparse.Entry 8 := ⟨scheme31, [0], addr31⟩

private def frames25 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 11], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 15, 8, 9, 10, 12, 0, 0, 8, 8, 0, 0, 8, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 7], ![[1], [1], [], [0, 1], [0], [0], [0, 1], [1], [], [], [1], [0], [0, 1], [0, 1], [0]], ⟨![0, 0, 15, 1, 0, 3, 5, 0, 0, 8, 8, 9, 9, 1, 1], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry25 : Sparse.Entry 8 := ⟨scheme25, [0], addr25⟩

private def frames24 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 8], ![[1], [], [1], [0], [0, 1], [0], [0, 1], [], [1], [], [1], [0], [0, 1], [0], [0, 1]], ⟨![0, 0, 15, 0, 1, 2, 4, 0, 0, 8, 8, 8, 8, 0, 0], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 3], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [], [0], [], [0], [1], [0, 1], [1], [0, 1]], ⟨![15, 0, 0, 0, 14, 2, 11, 0, 15, 8, 7, 8, 7, 0, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry24 : Sparse.Entry 8 := ⟨scheme24, [0], addr24⟩

private def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 4], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 0, 15, 1, 0, 3, 5, 0, 0, 8, 8, 9, 9, 1, 1], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![2, 5], ![[], [0], [0], [0, 1], [0, 1], [1], [1], [], [], [0], [0], [0, 1], [0, 1], [1], [1]], ⟨![0, 15, 0, 13, 12, 0, 6, 0, 0, 7, 7, 5, 5, 2, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry23 : Sparse.Entry 8 := ⟨scheme23, [2], addr23⟩

private def frames22 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 7], ![[], [0], [0], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1]], ⟨![0, 0, 15, 0, 1, 2, 4, 0, 0, 8, 8, 8, 8, 0, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![2, 7], ![[], [0], [0], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1]], ⟨![0, 15, 0, 15, 14, 2, 4, 0, 0, 7, 7, 7, 7, 0, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry22 : Sparse.Entry 8 := ⟨scheme22, [1, 2], addr22⟩

private def frames20 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 7], ![[0], [0], [], [], [0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 15, 0, 1, 2, 4, 0, 0, 8, 8, 8, 8, 0, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 7], ![[0], [0], [], [], [0], [0], [], [1], [0, 1], [0, 1], [1], [1], [0, 1], [0, 1], [1]], ⟨![1, 1, 15, 0, 0, 3, 4, 0, 1, 9, 8, 8, 9, 1, 0], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry20 : Sparse.Entry 8 := ⟨scheme20, [0], addr20⟩

private def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![1, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 15, 0, 1, 2, 4, 0, 0, 8, 8, 8, 8, 0, 0], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![6, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![4, 4, 15, 4, 1, 2, 0, 0, 4, 12, 8, 12, 8, 0, 4], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩]

private def entry19 : Sparse.Entry 8 := ⟨scheme19, [0], addr19⟩

private def frames18 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![15, 0, 0, 0, 14, 2, 11, 0, 15, 8, 7, 8, 7, 0, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![1, 0, 14, 0, 0, 2, 5, 0, 1, 8, 9, 8, 9, 0, 1], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![6, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![4, 0, 11, 0, 5, 2, 0, 0, 4, 8, 12, 8, 12, 0, 4], ![⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩]

private def entry18 : Sparse.Entry 8 := ⟨scheme18, [0], addr18⟩

private def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![3, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 15, 0, 1, 2, 4, 0, 0, 8, 8, 8, 8, 0, 0], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry16 : Sparse.Entry 8 := ⟨scheme16, [1], addr16⟩

private def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 2, 4], ![[0, 1], [0], [1], [0, 1, 2], [2], [1, 2], [0, 2], [], [0, 1], [0], [1], [0, 1, 2], [2], [1, 2], [0, 2]], ⟨![15, 0, 0, 14, 0, 12, 5, 0, 15, 8, 7, 6, 9, 14, 1], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry8 : Sparse.Entry 4 := ⟨scheme8, [], addr8⟩

private def frames7 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 2, 7], ![[0, 1], [0], [1], [1], [0], [0, 1], [], [2], [0, 1, 2], [0, 2], [1, 2], [1, 2], [0, 2], [0, 1, 2], [2]], ⟨![15, 0, 0, 15, 1, 13, 4, 0, 15, 8, 7, 7, 8, 15, 0], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 5, 7], ![[1], [0], [0, 1], [0, 1], [0], [1], [], [2], [1, 2], [0, 2], [0, 1, 2], [0, 1, 2], [0, 2], [1, 2], [2]], ⟨![2, 1, 12, 3, 0, 0, 4, 0, 2, 9, 11, 11, 9, 2, 0], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry7 : Sparse.Entry 4 := ⟨scheme7, [0], addr7⟩

private def frames6 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 2, 7], ![[0, 1], [0], [1], [0], [1], [], [0, 1], [2], [0, 1, 2], [0, 2], [1, 2], [0, 2], [1, 2], [2], [0, 1, 2]], ⟨![15, 0, 0, 0, 14, 2, 11, 0, 15, 8, 7, 8, 7, 0, 15], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 6, 7], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [2], [1, 2], [0, 1, 2], [0, 2], [0, 1, 2], [0, 2], [2], [1, 2]], ⟨![4, 5, 14, 5, 0, 2, 0, 0, 4, 13, 9, 13, 9, 0, 4], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry6 : Sparse.Entry 4 := ⟨scheme6, [0], addr6⟩

private def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 4, 7], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [2], [0, 2], [0, 2], [2], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 15, 1, 0, 3, 5, 0, 0, 8, 8, 9, 9, 1, 1], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![5, 6, 7], ![[0, 1], [0, 1], [], [1], [0], [0], [1], [2], [0, 1, 2], [0, 1, 2], [2], [1, 2], [0, 2], [0, 2], [1, 2]], ⟨![6, 6, 15, 4, 3, 0, 0, 0, 6, 14, 8, 12, 10, 2, 4], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

private def entry3 : Sparse.Entry 4 := ⟨scheme3, [0], addr3⟩

private def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 3, 7], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], ⟨![15, 0, 0, 0, 14, 2, 11, 0, 15, 8, 7, 8, 7, 0, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![3, 4, 7], ![[0, 1], [], [0, 1], [0], [1], [0], [1], [2], [0, 1, 2], [2], [0, 1, 2], [0, 2], [1, 2], [0, 2], [1, 2]], ⟨![1, 0, 14, 0, 0, 2, 5, 0, 1, 8, 9, 8, 9, 0, 1], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry2 : Sparse.Entry 4 := ⟨scheme2, [0], addr2⟩

private def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![1, 4, 7], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 0, 15, 1, 0, 3, 5, 0, 0, 8, 8, 9, 9, 1, 1], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![2, 5, 7], ![[], [0], [0], [0, 1], [0, 1], [1], [1], [2], [2], [0, 2], [0, 2], [0, 1, 2], [0, 1, 2], [1, 2], [1, 2]], ⟨![0, 15, 0, 13, 12, 0, 6, 0, 0, 7, 7, 5, 5, 2, 2], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry1 : Sparse.Entry 4 := ⟨scheme1, [2], addr1⟩

private theorem shared58 :
    (LocalDoubleCut.Five.sparseTest grid4.rotate 1971 five58 entry58 (pool.extend plan 58) guard 58 &&
    (LocalDoubleCut.Five.sparseTest grid4.rotate 1971 five56 entry56 (pool.extend plan 56) guard 56 &&
    LocalDoubleCut.Five.sparseTest grid4.rotate 1971 five55 entry55 (pool.extend plan 55) guard 55)) = true := by kernel_check_true

private theorem ok58 :
    LocalDoubleCut.Five.test grid4.rotate 1971 five58 entry58 (pool.extend plan 58) guard 58 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp shared58).1

private theorem resolved58 : Star.Resolved 4 1971 (pool.extend plan 58) guard 58 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five58
    entry58 (pool.extend plan 58) guard 58 ok58

private theorem ok56 :
    LocalDoubleCut.Five.test grid4.rotate 1971 five56 entry56 (pool.extend plan 56) guard 56 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared58).2).1

private theorem resolved56 : Star.Resolved 4 1971 (pool.extend plan 56) guard 56 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five56
    entry56 (pool.extend plan 56) guard 56 ok56

private theorem ok55 :
    LocalDoubleCut.Five.test grid4.rotate 1971 five55 entry55 (pool.extend plan 55) guard 55 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared58).2).2

private theorem resolved55 : Star.Resolved 4 1971 (pool.extend plan 55) guard 55 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five55
    entry55 (pool.extend plan 55) guard 55 ok55

private theorem shared54 :
    (LocalDoubleCut.Five.sparseTest grid4.rotate 1971 five54 entry54 (pool.extend plan 54) guard 54 &&
    (LocalDoubleCut.Five.sparseTest grid4.rotate 1971 five52 entry52 (pool.extend plan 52) guard 52 &&
    LocalDoubleCut.Five.sparseTest grid4.rotate 1971 five51 entry51 (pool.extend plan 51) guard 51)) = true := by kernel_check_true

private theorem ok54 :
    LocalDoubleCut.Five.test grid4.rotate 1971 five54 entry54 (pool.extend plan 54) guard 54 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp shared54).1

private theorem resolved54 : Star.Resolved 4 1971 (pool.extend plan 54) guard 54 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five54
    entry54 (pool.extend plan 54) guard 54 ok54

private theorem ok52 :
    LocalDoubleCut.Five.test grid4.rotate 1971 five52 entry52 (pool.extend plan 52) guard 52 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).1

private theorem resolved52 : Star.Resolved 4 1971 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five52
    entry52 (pool.extend plan 52) guard 52 ok52

private theorem ok51 :
    LocalDoubleCut.Five.test grid4.rotate 1971 five51 entry51 (pool.extend plan 51) guard 51 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).2

private theorem resolved51 : Star.Resolved 4 1971 (pool.extend plan 51) guard 51 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five51
    entry51 (pool.extend plan 51) guard 51 ok51

private theorem shared32 :
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1971 frames32 entry32
      (pool.extend plan 32) guard 32 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1971 frames31 entry31
      (pool.extend plan 31) guard 31) = true := by kernel_check_true

private theorem ok32 :
    LocalDoubleCut.Contraction.test grid4.rotate 1971 frames32 entry32
      (pool.extend plan 32) guard 32 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared32).1

private theorem resolved32 : Star.Resolved 4 1971 (pool.extend plan 32) guard 32 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames32 entry32 (pool.extend plan 32) guard 32 ok32

private theorem ok31 :
    LocalDoubleCut.Contraction.test grid4.rotate 1971 frames31 entry31
      (pool.extend plan 31) guard 31 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared32).2

private theorem resolved31 : Star.Resolved 4 1971 (pool.extend plan 31) guard 31 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames31 entry31 (pool.extend plan 31) guard 31 ok31

private theorem shared25 :
    (((LocalDoubleCut.Contraction.stackedTest grid4.rotate 1971 frames25 entry25
      (pool.extend plan 25) guard 25 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1971 frames24 entry24
      (pool.extend plan 24) guard 24) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1971 frames23 entry23
      (pool.extend plan 23) guard 23 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1971 frames22 entry22
      (pool.extend plan 22) guard 22)) &&
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 1971 frames20 entry20
      (pool.extend plan 20) guard 20 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1971 frames19 entry19
      (pool.extend plan 19) guard 19) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1971 frames18 entry18
      (pool.extend plan 18) guard 18 &&
    LocalDoubleCut.Contraction.sparseTest grid4.rotate 1971 frames16 entry16
      (pool.extend plan 16) guard 16))) = true := by kernel_check_true

private theorem ok25 :
    LocalDoubleCut.Contraction.test grid4.rotate 1971 frames25 entry25
      (pool.extend plan 25) guard 25 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).1).1

private theorem resolved25 : Star.Resolved 4 1971 (pool.extend plan 25) guard 25 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames25 entry25 (pool.extend plan 25) guard 25 ok25

private theorem ok24 :
    LocalDoubleCut.Contraction.test grid4.rotate 1971 frames24 entry24
      (pool.extend plan 24) guard 24 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).1).2

private theorem resolved24 : Star.Resolved 4 1971 (pool.extend plan 24) guard 24 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames24 entry24 (pool.extend plan 24) guard 24 ok24

private theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 1971 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).2).1

private theorem resolved23 : Star.Resolved 4 1971 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

private theorem ok22 :
    LocalDoubleCut.Contraction.test grid4.rotate 1971 frames22 entry22
      (pool.extend plan 22) guard 22 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).1).2).2

private theorem resolved22 : Star.Resolved 4 1971 (pool.extend plan 22) guard 22 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames22 entry22 (pool.extend plan 22) guard 22 ok22

private theorem ok20 :
    LocalDoubleCut.Contraction.test grid4.rotate 1971 frames20 entry20
      (pool.extend plan 20) guard 20 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).1).1

private theorem resolved20 : Star.Resolved 4 1971 (pool.extend plan 20) guard 20 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames20 entry20 (pool.extend plan 20) guard 20 ok20

private theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 1971 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).1).2

private theorem resolved19 : Star.Resolved 4 1971 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

private theorem ok18 :
    LocalDoubleCut.Contraction.test grid4.rotate 1971 frames18 entry18
      (pool.extend plan 18) guard 18 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).2).1

private theorem resolved18 : Star.Resolved 4 1971 (pool.extend plan 18) guard 18 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames18 entry18 (pool.extend plan 18) guard 18 ok18

private theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 1971 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared25).2).2).2

private theorem resolved16 : Star.Resolved 4 1971 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

private theorem shared8 :
    ((LocalDoubleCut.Contraction.sparseTest grid4.rotate 1971 frames8 entry8
      (pool.extend plan 8) guard 8 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1971 frames7 entry7
      (pool.extend plan 7) guard 7 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1971 frames6 entry6
      (pool.extend plan 6) guard 6)) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1971 frames3 entry3
      (pool.extend plan 3) guard 3 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 1971 frames2 entry2
      (pool.extend plan 2) guard 2 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 1971 frames1 entry1
      (pool.extend plan 1) guard 1))) = true := by kernel_check_true

private theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 1971 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).1).1

private theorem resolved8 : Star.Resolved 4 1971 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

private theorem ok7 :
    LocalDoubleCut.Contraction.test grid4.rotate 1971 frames7 entry7
      (pool.extend plan 7) guard 7 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).1).2).1

private theorem resolved7 : Star.Resolved 4 1971 (pool.extend plan 7) guard 7 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames7 entry7 (pool.extend plan 7) guard 7 ok7

private theorem ok6 :
    LocalDoubleCut.Contraction.test grid4.rotate 1971 frames6 entry6
      (pool.extend plan 6) guard 6 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).1).2).2

private theorem resolved6 : Star.Resolved 4 1971 (pool.extend plan 6) guard 6 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames6 entry6 (pool.extend plan 6) guard 6 ok6

private theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 1971 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).2).1

private theorem resolved3 : Star.Resolved 4 1971 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

private theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 1971 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).2).2).1

private theorem resolved2 : Star.Resolved 4 1971 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2

private theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 1971 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared8).2).2).2

private theorem resolved1 : Star.Resolved 4 1971 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

private def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [2], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [0], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [0], addr6⟩⟩
  | 7 => ⟨4, some ⟨scheme7, [0], addr7⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [], addr8⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [1], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0], addr19⟩⟩
  | 20 => ⟨8, some ⟨scheme20, [0], addr20⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [1, 2], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [2], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0], addr25⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0], addr31⟩⟩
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
  ⟨[2, 1, 3, 1, 2], [(0, 3)]⟩
private theorem descent0_ok : descent0.valid 1971 = true := by kernel_check_true

private def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 1, 3, 1, 0, 2], [(7, 3), (1, 3)]⟩
private theorem descent1_ok : descent1.valid 1971 = true := by kernel_check_true

private def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 0, 2, 1, 3, 1, 0, 2], [(7, 4), (7, 3), (6, 4), (5, 4), (2, 3), (2, 1), (1, 2), (2, 1)]⟩
private theorem descent2_ok : descent2.valid 1971 = true := by kernel_check_true

private theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 1971 (pool.extend plan p) guard p) ∨ Star.Redirect 4 1971 (pool.extend plan p) p) 0 :=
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

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 1971) :=
  Star.checked_of_descent (Archive.dims4 1971 (by decide) (by decide))
    patterns4 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid4.rotate) layout4.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot4_1971

namespace Levine.ChartWalshPrice.SignedPivot4_4090

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨48, [
  ⟨0x1000100010001000000000000000000010001000100010000, 0x200000001c000000180000001400000018000000140000001800000014000000180000001400000018000000140000001800000014000000100000001c0000001c00000020000000180000001400000018000000140000001c000000100000001400000018000000180000001400000018000000140000001400000018000000200000001c000000200000001c0000001c000000200000001c0000000c0000001800000014000000200000001c0000001c000000200000001400000018000000200000001c0000001c00000020000000200000001c0000001c0000000c00000018000000140000001c00000020000000200000001c00000014000000180000001c0000001c0000001c00000014000000180000001800000020000000180000001c0000001c0000001c00000014000000180000001800000010000000180000001c0000001c00000018000000180000001c0000001400000020000000180000001c0000001c00000018000000180000001c0000001400000010000000180000002000000018000000200000002000000020000000200000002000000018000000200000001800000020000000200000002000000020000000080000001800000018000000180000001c0000001c0000001c0000001c000000200000001000000018000000180000001c0000001c0000001c0000001c0000001000000010000000200000001c00000018000000140000001800000014000000100000001c00000018000000140000001800000014000000180000001400000018000000140000001c000000200000001800000014000000180000001400000014000000180000001400000018000000180000001400000018000000140000001c00000010000000200000001c000000200000001c0000001c0000002000000014000000180000001800000014000000200000001c0000001c000000200000001c0000000c000000200000001c0000001c00000020000000200000001c000000140000001800000018000000140000001c00000020000000200000001c0000001c0000000c0000001c0000001c0000001c00000014000000180000001800000018000000200000001c0000001c0000001c00000014000000180000001800000018000000100000001c0000001c00000018000000180000001c0000001400000018000000200000001c0000001c00000018000000180000001c0000001400000018000000100000002000000018000000200000002000000020000000200000001800000020000000200000001800000020000000200000002000000020000000180000000800000020000000200000002400000024000000240000002400000020000000200000002000000020000000240000002400000024000000240000002000000000⟩]⟩

private def pool : Star.Pool := ⟨[
  ⟨0, ⟨⟨0, 4, ![0, 0, 2, 0, 2, 2, 0, 1, 1, 1, 1, 1, 1, 1, 1]⟩, ⟨80, 0x1000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000104000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000001000000010000000100000000f9⟩⟩⟩]⟩

private theorem valid : fastValid 4 4090 plan = true := by kernel_check_true
private theorem star_ok : pool.fast 4 4090 = true := by kernel_check_true

namespace Representatives

private def guard (_ _ : ℕ) := false

private theorem guard_ok : Pivot.Spaces.Safe 4 4090 guard := by
  intro n i j _ _ _ _ a m _ h
  contradiction

end Representatives

open GraphCutSpan.Fixed

private def symmetries : List (Symmetry.Action 4) := [
  ]

private theorem verified : symmetries.all (Symmetry.Action.valid 4090) = true :=
  by kernel_check_true

private def guard := Symmetry.guard symmetries Representatives.guard

private theorem guard_ok : Pivot.Spaces.Safe 4 4090 guard :=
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

private def five62 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 7, 0, 1, 2, 2, 0, 8, 4, 8, 4, 8, 0, 8], ![true, false, true, false, true, false, true, true, false, true, false, true, false, true, false], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], []⟩
private def entry62 : Sparse.Entry 12 := ⟨scheme62, [0], addr62⟩
private def five58 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 7, 0, 1, 2, 2, 0, 8, 4, 8, 4, 8, 0, 8], ![true, true, false, true, false, false, true, false, true, true, false, true, false, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], []⟩
private def entry58 : Sparse.Entry 12 := ⟨scheme58, [0], addr58⟩
private def five55 : LocalDoubleCut.Five.Table 12 := ⟨1, ![0, 0, 7, 0, 1, 2, 2, 0, 8, 4, 8, 4, 8, 0, 8], ![true, false, true, false, true, false, true, false, true, false, true, false, true, false, true], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], []⟩
private def entry55 : Sparse.Entry 12 := ⟨scheme55, [0], addr55⟩
private def five54 : LocalDoubleCut.Five.Table 12 := ⟨2, ![0, 0, 7, 0, 1, 2, 2, 0, 8, 4, 8, 4, 8, 0, 8], ![false, true, true, true, true, false, false, true, true, false, false, false, false, true, true], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], []⟩
private def entry54 : Sparse.Entry 12 := ⟨scheme54, [0], addr54⟩
private def five52 : LocalDoubleCut.Five.Table 12 := ⟨4, ![0, 0, 7, 0, 1, 2, 2, 0, 8, 4, 8, 4, 8, 0, 8], ![false, false, false, true, true, true, true, false, false, false, false, true, true, true, true], ![[0], [1], [0, 1], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [2], [0, 2], [1, 2], [0, 1, 2]], []⟩
private def entry52 : Sparse.Entry 12 := ⟨scheme52, [0], addr52⟩
private def five51 : LocalDoubleCut.Five.Table 12 := ⟨8, ![0, 0, 7, 0, 1, 2, 2, 0, 8, 4, 8, 4, 8, 0, 8], ![false, false, false, false, false, false, false, true, true, true, true, true, true, true, true], ![[0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2], [], [0], [1], [0, 1], [2], [0, 2], [1, 2], [0, 1, 2]], []⟩
private def entry51 : Sparse.Entry 12 := ⟨scheme51, [0], addr51⟩
private def frames36 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 9], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [0], [0, 1], [1], [], [1], [], [0], [0, 1]], ⟨![4, 3, 0, 3, 6, 2, 6, 7, 11, 0, 8, 0, 8, 7, 11], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [1], [0, 1], [0], [], [0], [], [1], [0, 1]], ⟨![0, 1, 6, 1, 0, 2, 2, 1, 9, 4, 8, 4, 8, 1, 9], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 2], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [1], [0, 1], [0], [], [0], [], [1], [0, 1]], ⟨![0, 7, 0, 7, 6, 2, 2, 7, 15, 4, 8, 4, 8, 7, 15], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry36 : Sparse.Entry 8 := ⟨scheme36, [0], addr36⟩

private def frames31 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 7], ![[0, 1], [1], [0], [1], [0], [], [0, 1], [1], [0], [], [0, 1], [], [0, 1], [1], [0]], ⟨![7, 0, 0, 0, 6, 2, 5, 0, 15, 4, 15, 4, 15, 0, 15], ![⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [0, 1], [1], [], [0], [], [0], [0, 1], [1]], ⟨![0, 1, 6, 1, 0, 2, 2, 1, 9, 4, 8, 4, 8, 1, 9], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 6], ![[1], [0, 1], [0], [0, 1], [0], [], [1], [0, 1], [0], [], [1], [], [1], [0, 1], [0]], ⟨![2, 3, 6, 3, 0, 2, 0, 3, 9, 4, 10, 4, 10, 3, 9], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry31 : Sparse.Entry 8 := ⟨scheme31, [0], addr31⟩

private def frames27 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![5, 7], ![[1], [], [1], [0], [0, 1], [0], [0, 1], [1], [], [1], [], [0, 1], [0], [0, 1], [0]], ⟨![0, 0, 7, 2, 3, 0, 0, 0, 8, 4, 8, 6, 10, 2, 10], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 5], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [0], [], [0], [], [0, 1], [1], [0, 1], [1]], ⟨![0, 0, 7, 2, 3, 0, 0, 0, 8, 4, 8, 6, 10, 2, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry27 : Sparse.Entry 8 := ⟨scheme27, [0], addr27⟩

private def frames25 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![5, 7], ![[1], [1], [], [0, 1], [0], [0], [0, 1], [1], [], [], [1], [0], [0, 1], [0, 1], [0]], ⟨![0, 0, 7, 2, 3, 0, 0, 0, 8, 4, 8, 6, 10, 2, 10], ![⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![6, 11], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [0, 1], [], [], [0, 1], [1], [0], [0], [1]], ⟨![6, 6, 7, 2, 5, 6, 0, 6, 8, 4, 14, 0, 10, 2, 12], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 4], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0], [], [], [0], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 7, 1, 0, 3, 3, 0, 8, 4, 8, 5, 9, 1, 9], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry25 : Sparse.Entry 8 := ⟨scheme25, [0], addr25⟩

private def frames24 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 4], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [], [0], [], [0], [0, 1], [1], [0, 1], [1]], ⟨![7, 0, 0, 6, 0, 4, 3, 0, 15, 4, 15, 2, 9, 6, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![0, 5], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [], [0], [], [0], [1], [0, 1], [1], [0, 1]], ⟨![0, 0, 7, 2, 3, 0, 0, 0, 8, 4, 8, 6, 10, 2, 10], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩]

private def entry24 : Sparse.Entry 8 := ⟨scheme24, [0], addr24⟩

private def frames23 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 4], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [0, 1], [0, 1]], ⟨![0, 7, 0, 1, 0, 4, 4, 0, 8, 3, 15, 5, 9, 6, 14], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![5, 9], ![[], [1], [1], [0, 1], [0, 1], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0], [0]], ⟨![0, 4, 3, 6, 7, 0, 0, 0, 8, 0, 12, 2, 14, 2, 10], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry23 : Sparse.Entry 8 := ⟨scheme23, [0], addr23⟩

private def frames22 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 7], ![[], [0], [0], [0], [0], [], [], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1], [1], [1]], ⟨![0, 7, 0, 7, 6, 2, 2, 0, 8, 3, 15, 3, 15, 0, 8], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![4, 9], ![[], [0], [0], [0], [0], [], [], [0, 1], [0, 1], [1], [1], [1], [1], [0, 1], [0, 1]], ⟨![0, 1, 6, 1, 0, 2, 2, 5, 13, 0, 12, 0, 12, 5, 13], ![⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩,
  ⟨![7, 9], ![[], [0, 1], [0, 1], [0, 1], [0, 1], [], [], [0], [0], [1], [1], [1], [1], [0], [0]], ⟨![0, 4, 3, 4, 5, 2, 2, 0, 8, 0, 12, 0, 12, 0, 8], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩]⟩⟩]

private def entry22 : Sparse.Entry 8 := ⟨scheme22, [0], addr22⟩

private def frames19 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![7, 9], ![[0, 1], [0, 1], [], [0, 1], [], [], [0, 1], [0], [1], [1], [0], [1], [0], [0], [1]], ⟨![4, 4, 7, 4, 1, 2, 6, 0, 12, 0, 8, 0, 8, 0, 12], ![⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![0, 0, 7, 0, 1, 2, 2, 0, 8, 4, 8, 4, 8, 0, 8], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩]⟩⟩,
  ⟨![6, 9], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![2, 2, 7, 2, 1, 2, 0, 6, 12, 0, 14, 0, 14, 6, 12], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![0, 9], ![[0], [0], [], [0], [], [], [0], [0, 1], [1], [1], [0, 1], [1], [0, 1], [0, 1], [1]], ⟨![0, 0, 7, 0, 1, 2, 2, 4, 12, 0, 12, 0, 12, 4, 12], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![6, 7], ![[0], [0], [], [0], [], [], [0], [1], [0, 1], [0, 1], [1], [0, 1], [1], [1], [0, 1]], ⟨![2, 2, 7, 2, 1, 2, 0, 0, 10, 6, 8, 6, 8, 0, 10], ![⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩]⟩⟩]

private def entry19 : Sparse.Entry 8 := ⟨scheme19, [0], addr19⟩

private def frames18 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![2, 7], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![7, 0, 0, 0, 6, 2, 5, 0, 15, 4, 15, 4, 15, 0, 15], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩]⟩⟩,
  ⟨![4, 9], ![[0], [], [0], [], [0], [], [0], [1], [0, 1], [1], [0, 1], [1], [0, 1], [1], [0, 1]], ⟨![1, 0, 6, 0, 0, 2, 3, 4, 13, 0, 13, 0, 13, 4, 13], ![⟨[1], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[], []⟩]⟩⟩]

private def entry18 : Sparse.Entry 8 := ⟨scheme18, [0], addr18⟩

private def frames16 : List (LocalDoubleCut.Contraction.Frame 2 8) := [
  ⟨![5, 7], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 7, 2, 3, 0, 0, 0, 8, 4, 8, 6, 10, 2, 10], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 9], ![[], [], [], [0], [0], [0], [0], [1], [1], [1], [1], [0, 1], [0, 1], [0, 1], [0, 1]], ⟨![0, 0, 7, 1, 0, 3, 3, 4, 12, 0, 12, 1, 13, 5, 13], ![⟨[0], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[1], []⟩, ⟨[0, 1], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0, 1], []⟩, ⟨[1], []⟩, ⟨[0], []⟩, ⟨[], []⟩]⟩⟩]

private def entry16 : Sparse.Entry 8 := ⟨scheme16, [0], addr16⟩

private def frames9 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 4], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [0], [], [1], [0, 1], [2], [0, 2], [0, 1, 2], [1, 2]], ⟨![0, 7, 0, 1, 0, 4, 4, 0, 8, 3, 15, 5, 9, 6, 14], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry9 : Sparse.Entry 4 := ⟨scheme9, [], addr9⟩

private def frames8 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 4], ![[0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2], [], [0], [0, 1], [1], [0, 2], [2], [1, 2], [0, 1, 2]], ⟨![0, 7, 0, 1, 0, 4, 4, 0, 8, 3, 15, 5, 9, 6, 14], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry8 : Sparse.Entry 4 := ⟨scheme8, [], addr8⟩

private def frames6 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 2, 7], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [2], [0, 2], [0, 1, 2], [1, 2], [0, 1, 2], [1, 2], [2], [0, 2]], ⟨![0, 7, 0, 7, 6, 2, 2, 0, 8, 3, 15, 3, 15, 0, 8], ![⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 4, 9], ![[0], [0, 1], [1], [0, 1], [1], [], [0], [0, 1, 2], [1, 2], [2], [0, 2], [2], [0, 2], [0, 1, 2], [1, 2]], ⟨![0, 1, 6, 1, 0, 2, 2, 5, 13, 0, 12, 0, 12, 5, 13], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩]⟩⟩]

private def entry6 : Sparse.Entry 4 := ⟨scheme6, [0], addr6⟩

private def frames3 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 4, 7], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [2], [0, 2], [0, 2], [2], [0, 1, 2], [1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 7, 1, 0, 3, 3, 0, 8, 4, 8, 5, 9, 1, 9], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 5, 9], ![[0], [0], [], [0, 1], [1], [1], [0, 1], [0, 2], [2], [2], [0, 2], [1, 2], [0, 1, 2], [0, 1, 2], [1, 2]], ⟨![0, 0, 7, 2, 3, 0, 0, 4, 12, 0, 12, 2, 14, 6, 14], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![3, 4, 8], ![[0, 1], [0, 1], [], [0], [1], [1], [0], [0, 1, 2], [2], [2], [0, 1, 2], [1, 2], [0, 2], [0, 2], [1, 2]], ⟨![1, 1, 7, 0, 0, 3, 2, 9, 0, 12, 1, 13, 0, 8, 1], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry3 : Sparse.Entry 4 := ⟨scheme3, [], addr3⟩

private def frames2 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![0, 4, 7], ![[0], [], [0], [0, 1], [1], [0, 1], [1], [2], [0, 2], [2], [0, 2], [0, 1, 2], [1, 2], [0, 1, 2], [1, 2]], ⟨![0, 0, 7, 1, 0, 3, 3, 0, 8, 4, 8, 5, 9, 1, 9], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![0, 5, 9], ![[0], [], [0], [1], [0, 1], [1], [0, 1], [2], [0, 2], [2], [0, 2], [1, 2], [0, 1, 2], [1, 2], [0, 1, 2]], ⟨![0, 0, 7, 2, 3, 0, 0, 4, 12, 0, 12, 2, 14, 6, 14], ![⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry2 : Sparse.Entry 4 := ⟨scheme2, [0], addr2⟩

private def frames1 : List (LocalDoubleCut.Contraction.Frame 3 4) := [
  ⟨![2, 4, 7], ![[], [0], [0], [1], [1], [0, 1], [0, 1], [2], [2], [0, 2], [0, 2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 7, 0, 1, 0, 4, 4, 0, 8, 3, 15, 5, 9, 6, 14], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![2, 6, 9], ![[], [0], [0], [0, 1], [0, 1], [1], [1], [0, 2], [0, 2], [2], [2], [1, 2], [1, 2], [0, 1, 2], [0, 1, 2]], ⟨![0, 7, 0, 5, 4, 0, 0, 3, 11, 0, 12, 2, 14, 1, 9], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩,
  ⟨![4, 5, 7], ![[], [0, 1], [0, 1], [0], [0], [1], [1], [2], [2], [0, 1, 2], [0, 1, 2], [0, 2], [0, 2], [1, 2], [1, 2]], ⟨![0, 3, 4, 1, 0, 0, 0, 0, 8, 7, 11, 5, 9, 2, 10], ![⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[0], []⟩, ⟨[], []⟩, ⟨[], []⟩, ⟨[0], []⟩]⟩⟩]

private def entry1 : Sparse.Entry 4 := ⟨scheme1, [], addr1⟩

private theorem ok62 :
    LocalDoubleCut.Five.test grid4.rotate 4090 five62 entry62 (pool.extend plan 62) guard 62 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    kernel_check_true

private theorem resolved62 : Star.Resolved 4 4090 (pool.extend plan 62) guard 62 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five62
    entry62 (pool.extend plan 62) guard 62 ok62

private theorem shared58 :
    (LocalDoubleCut.Five.sparseTest grid4.rotate 4090 five58 entry58 (pool.extend plan 58) guard 58 &&
    LocalDoubleCut.Five.sparseTest grid4.rotate 4090 five55 entry55 (pool.extend plan 55) guard 55) = true := by kernel_check_true

private theorem ok58 :
    LocalDoubleCut.Five.test grid4.rotate 4090 five58 entry58 (pool.extend plan 58) guard 58 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp shared58).1

private theorem resolved58 : Star.Resolved 4 4090 (pool.extend plan 58) guard 58 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five58
    entry58 (pool.extend plan 58) guard 58 ok58

private theorem ok55 :
    LocalDoubleCut.Five.test grid4.rotate 4090 five55 entry55 (pool.extend plan 55) guard 55 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp shared58).2

private theorem resolved55 : Star.Resolved 4 4090 (pool.extend plan 55) guard 55 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five55
    entry55 (pool.extend plan 55) guard 55 ok55

private theorem shared54 :
    (LocalDoubleCut.Five.sparseTest grid4.rotate 4090 five54 entry54 (pool.extend plan 54) guard 54 &&
    (LocalDoubleCut.Five.sparseTest grid4.rotate 4090 five52 entry52 (pool.extend plan 52) guard 52 &&
    LocalDoubleCut.Five.sparseTest grid4.rotate 4090 five51 entry51 (pool.extend plan 51) guard 51)) = true := by kernel_check_true

private theorem ok54 :
    LocalDoubleCut.Five.test grid4.rotate 4090 five54 entry54 (pool.extend plan 54) guard 54 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp shared54).1

private theorem resolved54 : Star.Resolved 4 4090 (pool.extend plan 54) guard 54 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five54
    entry54 (pool.extend plan 54) guard 54 ok54

private theorem ok52 :
    LocalDoubleCut.Five.test grid4.rotate 4090 five52 entry52 (pool.extend plan 52) guard 52 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).1

private theorem resolved52 : Star.Resolved 4 4090 (pool.extend plan 52) guard 52 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five52
    entry52 (pool.extend plan 52) guard 52 ok52

private theorem ok51 :
    LocalDoubleCut.Five.test grid4.rotate 4090 five51 entry51 (pool.extend plan 51) guard 51 = true :=
  by
    apply LocalDoubleCut.Five.test_of_sparse
    exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared54).2).2

private theorem resolved51 : Star.Resolved 4 4090 (pool.extend plan 51) guard 51 :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five51
    entry51 (pool.extend plan 51) guard 51 ok51

private theorem shared36 :
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 4090 frames36 entry36
      (pool.extend plan 36) guard 36 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 4090 frames31 entry31
      (pool.extend plan 31) guard 31) = true := by kernel_check_true

private theorem ok36 :
    LocalDoubleCut.Contraction.test grid4.rotate 4090 frames36 entry36
      (pool.extend plan 36) guard 36 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared36).1

private theorem resolved36 : Star.Resolved 4 4090 (pool.extend plan 36) guard 36 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames36 entry36 (pool.extend plan 36) guard 36 ok36

private theorem ok31 :
    LocalDoubleCut.Contraction.test grid4.rotate 4090 frames31 entry31
      (pool.extend plan 31) guard 31 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp shared36).2

private theorem resolved31 : Star.Resolved 4 4090 (pool.extend plan 31) guard 31 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames31 entry31 (pool.extend plan 31) guard 31 ok31

private theorem shared27 :
    (((LocalDoubleCut.Contraction.stackedTest grid4.rotate 4090 frames27 entry27
      (pool.extend plan 27) guard 27 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 4090 frames25 entry25
      (pool.extend plan 25) guard 25) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 4090 frames24 entry24
      (pool.extend plan 24) guard 24 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 4090 frames23 entry23
      (pool.extend plan 23) guard 23)) &&
    ((LocalDoubleCut.Contraction.stackedTest grid4.rotate 4090 frames22 entry22
      (pool.extend plan 22) guard 22 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 4090 frames19 entry19
      (pool.extend plan 19) guard 19) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 4090 frames18 entry18
      (pool.extend plan 18) guard 18 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 4090 frames16 entry16
      (pool.extend plan 16) guard 16))) = true := by kernel_check_true

private theorem ok27 :
    LocalDoubleCut.Contraction.test grid4.rotate 4090 frames27 entry27
      (pool.extend plan 27) guard 27 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).1).1

private theorem resolved27 : Star.Resolved 4 4090 (pool.extend plan 27) guard 27 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames27 entry27 (pool.extend plan 27) guard 27 ok27

private theorem ok25 :
    LocalDoubleCut.Contraction.test grid4.rotate 4090 frames25 entry25
      (pool.extend plan 25) guard 25 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).1).2

private theorem resolved25 : Star.Resolved 4 4090 (pool.extend plan 25) guard 25 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames25 entry25 (pool.extend plan 25) guard 25 ok25

private theorem ok24 :
    LocalDoubleCut.Contraction.test grid4.rotate 4090 frames24 entry24
      (pool.extend plan 24) guard 24 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).2).1

private theorem resolved24 : Star.Resolved 4 4090 (pool.extend plan 24) guard 24 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames24 entry24 (pool.extend plan 24) guard 24 ok24

private theorem ok23 :
    LocalDoubleCut.Contraction.test grid4.rotate 4090 frames23 entry23
      (pool.extend plan 23) guard 23 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).1).2).2

private theorem resolved23 : Star.Resolved 4 4090 (pool.extend plan 23) guard 23 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames23 entry23 (pool.extend plan 23) guard 23 ok23

private theorem ok22 :
    LocalDoubleCut.Contraction.test grid4.rotate 4090 frames22 entry22
      (pool.extend plan 22) guard 22 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).1).1

private theorem resolved22 : Star.Resolved 4 4090 (pool.extend plan 22) guard 22 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames22 entry22 (pool.extend plan 22) guard 22 ok22

private theorem ok19 :
    LocalDoubleCut.Contraction.test grid4.rotate 4090 frames19 entry19
      (pool.extend plan 19) guard 19 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).1).2

private theorem resolved19 : Star.Resolved 4 4090 (pool.extend plan 19) guard 19 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames19 entry19 (pool.extend plan 19) guard 19 ok19

private theorem ok18 :
    LocalDoubleCut.Contraction.test grid4.rotate 4090 frames18 entry18
      (pool.extend plan 18) guard 18 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).2).1

private theorem resolved18 : Star.Resolved 4 4090 (pool.extend plan 18) guard 18 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames18 entry18 (pool.extend plan 18) guard 18 ok18

private theorem ok16 :
    LocalDoubleCut.Contraction.test grid4.rotate 4090 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared27).2).2).2

private theorem resolved16 : Star.Resolved 4 4090 (pool.extend plan 16) guard 16 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames16 entry16 (pool.extend plan 16) guard 16 ok16

private theorem shared9 :
    ((LocalDoubleCut.Contraction.sparseTest grid4.rotate 4090 frames9 entry9
      (pool.extend plan 9) guard 9 &&
    (LocalDoubleCut.Contraction.sparseTest grid4.rotate 4090 frames8 entry8
      (pool.extend plan 8) guard 8 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 4090 frames6 entry6
      (pool.extend plan 6) guard 6)) &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 4090 frames3 entry3
      (pool.extend plan 3) guard 3 &&
    (LocalDoubleCut.Contraction.stackedTest grid4.rotate 4090 frames2 entry2
      (pool.extend plan 2) guard 2 &&
    LocalDoubleCut.Contraction.stackedTest grid4.rotate 4090 frames1 entry1
      (pool.extend plan 1) guard 1))) = true := by kernel_check_true

private theorem ok9 :
    LocalDoubleCut.Contraction.test grid4.rotate 4090 frames9 entry9
      (pool.extend plan 9) guard 9 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared9).1).1

private theorem resolved9 : Star.Resolved 4 4090 (pool.extend plan 9) guard 9 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames9 entry9 (pool.extend plan 9) guard 9 ok9

private theorem ok8 :
    LocalDoubleCut.Contraction.test grid4.rotate 4090 frames8 entry8
      (pool.extend plan 8) guard 8 = true := by
  apply LocalDoubleCut.Contraction.test_of_sparse
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared9).1).2).1

private theorem resolved8 : Star.Resolved 4 4090 (pool.extend plan 8) guard 8 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames8 entry8 (pool.extend plan 8) guard 8 ok8

private theorem ok6 :
    LocalDoubleCut.Contraction.test grid4.rotate 4090 frames6 entry6
      (pool.extend plan 6) guard 6 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared9).1).2).2

private theorem resolved6 : Star.Resolved 4 4090 (pool.extend plan 6) guard 6 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames6 entry6 (pool.extend plan 6) guard 6 ok6

private theorem ok3 :
    LocalDoubleCut.Contraction.test grid4.rotate 4090 frames3 entry3
      (pool.extend plan 3) guard 3 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared9).2).1

private theorem resolved3 : Star.Resolved 4 4090 (pool.extend plan 3) guard 3 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames3 entry3 (pool.extend plan 3) guard 3 ok3

private theorem ok2 :
    LocalDoubleCut.Contraction.test grid4.rotate 4090 frames2 entry2
      (pool.extend plan 2) guard 2 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared9).2).2).1

private theorem resolved2 : Star.Resolved 4 4090 (pool.extend plan 2) guard 2 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames2 entry2 (pool.extend plan 2) guard 2 ok2

private theorem ok1 :
    LocalDoubleCut.Contraction.test grid4.rotate 4090 frames1 entry1
      (pool.extend plan 1) guard 1 = true := by
  apply LocalDoubleCut.Contraction.test_of_stacked
  exact (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp shared9).2).2).2

private theorem resolved1 : Star.Resolved 4 4090 (pool.extend plan 1) guard 1 :=
  LocalDoubleCut.Contraction.resolved (rot:=grid4.rotate) layout4.rotate patterns4
    frames1 entry1 (pool.extend plan 1) guard 1 ok1

private def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨4, some ⟨scheme1, [], addr1⟩⟩
  | 2 => ⟨4, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨4, some ⟨scheme3, [], addr3⟩⟩
  | 6 => ⟨4, some ⟨scheme6, [0], addr6⟩⟩
  | 8 => ⟨4, some ⟨scheme8, [], addr8⟩⟩
  | 9 => ⟨4, some ⟨scheme9, [], addr9⟩⟩
  | 16 => ⟨8, some ⟨scheme16, [0], addr16⟩⟩
  | 18 => ⟨8, some ⟨scheme18, [0], addr18⟩⟩
  | 19 => ⟨8, some ⟨scheme19, [0], addr19⟩⟩
  | 22 => ⟨8, some ⟨scheme22, [0], addr22⟩⟩
  | 23 => ⟨8, some ⟨scheme23, [0], addr23⟩⟩
  | 24 => ⟨8, some ⟨scheme24, [0], addr24⟩⟩
  | 25 => ⟨8, some ⟨scheme25, [0], addr25⟩⟩
  | 27 => ⟨8, some ⟨scheme27, [0], addr27⟩⟩
  | 31 => ⟨8, some ⟨scheme31, [0], addr31⟩⟩
  | 36 => ⟨8, some ⟨scheme36, [0], addr36⟩⟩
  | 51 => ⟨12, some ⟨scheme51, [0], addr51⟩⟩
  | 52 => ⟨12, some ⟨scheme52, [0], addr52⟩⟩
  | 54 => ⟨12, some ⟨scheme54, [0], addr54⟩⟩
  | 55 => ⟨12, some ⟨scheme55, [0], addr55⟩⟩
  | 58 => ⟨12, some ⟨scheme58, [0], addr58⟩⟩
  | 62 => ⟨12, some ⟨scheme62, [0], addr62⟩⟩
  | _ => ⟨0, none⟩

private def hints : Guide := #[0x1]

private def descent0 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1], [(6, 4), (5, 4), (2, 1), (1, 2), (2, 1)]⟩
private theorem descent0_ok : descent0.valid 4090 = true := by kernel_check_true

private def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 1, 3, 1, 0, 2], [(6, 7), (6, 3), (1, 3)]⟩
private theorem descent1_ok : descent1.valid 4090 = true := by kernel_check_true

private def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 0, 2, 1, 3, 1, 0, 2], [(6, 7), (6, 4), (6, 3), (5, 4), (2, 3), (2, 1), (1, 2), (2, 1)]⟩
private theorem descent2_ok : descent2.valid 4090 = true := by kernel_check_true

private def descent3 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 3, 0, 1, 0, 2, 1, 3, 1, 2, 3, 0], [(6, 7), (6, 3), (5, 7), (5, 4), (5, 0), (2, 3), (2, 1), (1, 2), (1, 0), (2, 1)]⟩
private theorem descent3_ok : descent3.valid 4090 = true := by kernel_check_true

private theorem finished : Star.Tail (fun p =>
    (Star.test grid4.rotate plan pool guard hints bank p = true ∨
      Star.Resolved 4 4090 (pool.extend plan p) guard p) ∨ Star.Redirect 4 4090 (pool.extend plan p) p) 0 :=
    (Star.Tail.step (a:=0) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      (Star.Tail.step (a:=1) (by decide) (Or.inl (Or.inr resolved1))
      (Star.Tail.step (a:=2) (by decide) (Or.inl (Or.inr resolved2))
      (Star.Tail.step (a:=3) (by decide) (Or.inl (Or.inr resolved3))
      (Star.Tail.step (a:=4) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=5) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=6) (by decide) (Or.inl (Or.inr resolved6))
      (Star.Tail.step (a:=7) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=8) (by decide) (Or.inl (Or.inr resolved8))
      (Star.Tail.step (a:=9) (by decide) (Or.inl (Or.inr resolved9))
      (Star.Tail.step (a:=10) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=11) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=12) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=13) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=14) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=15) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=16) (by decide) (Or.inl (Or.inr resolved16))
      (Star.Tail.step (a:=17) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=18) (by decide) (Or.inl (Or.inr resolved18))
      (Star.Tail.step (a:=19) (by decide) (Or.inl (Or.inr resolved19))
      (Star.Tail.step (a:=20) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=21) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=22) (by decide) (Or.inl (Or.inr resolved22))
      (Star.Tail.step (a:=23) (by decide) (Or.inl (Or.inr resolved23))
      (Star.Tail.step (a:=24) (by decide) (Or.inl (Or.inr resolved24))
      (Star.Tail.step (a:=25) (by decide) (Or.inl (Or.inr resolved25))
      (Star.Tail.step (a:=26) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=27) (by decide) (Or.inl (Or.inr resolved27))
      (Star.Tail.step (a:=28) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=29) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=30) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=31) (by decide) (Or.inl (Or.inr resolved31))
      (Star.Tail.step (a:=32) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=33) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=34) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=35) (by decide) (Or.inr (Star.smaller descent0_ok (by kernel_check_true)))
      (Star.Tail.step (a:=36) (by decide) (Or.inl (Or.inr resolved36))
      (Star.Tail.step (a:=37) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=38) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=39) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=40) (by decide) (Or.inr (Star.smaller descent1_ok (by kernel_check_true)))
      (Star.Tail.step (a:=41) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=42) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=43) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=44) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=45) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=46) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=47) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=48) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=49) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=50) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=51) (by decide) (Or.inl (Or.inr resolved51))
      (Star.Tail.step (a:=52) (by decide) (Or.inl (Or.inr resolved52))
      (Star.Tail.step (a:=53) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=54) (by decide) (Or.inl (Or.inr resolved54))
      (Star.Tail.step (a:=55) (by decide) (Or.inl (Or.inr resolved55))
      (Star.Tail.step (a:=56) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=57) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=58) (by decide) (Or.inl (Or.inr resolved58))
      (Star.Tail.step (a:=59) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=60) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=61) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=62) (by decide) (Or.inl (Or.inr resolved62))
      (Star.Tail.step (a:=63) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=64) (by decide) (Or.inr (Star.smaller descent3_ok (by kernel_check_true)))
      (Star.Tail.step (a:=65) (by decide) (Or.inr (Star.smaller descent2_ok (by kernel_check_true)))
      (Star.Tail.step (a:=66) (by decide) (Or.inl (Or.inl (by kernel_check_true)))
      Star.Tail.done)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 4090) :=
  Star.checked_of_descent (Archive.dims4 4090 (by decide) (by decide))
    patterns4 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:=grid4.rotate) layout4.rotate bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot4_4090

namespace Levine.ChartWalshPrice.StarBatch4_1963
open MiddleRankIndex
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def index : Verified 4 := Verified.ofList [
  Verified.single (r := 4) (k := 1963) SignedPivot4_1963.checked,
  Verified.single (r := 4) (k := 1757) SignedPivot4_1757.checked,
  Verified.single (r := 4) (k := 1971) SignedPivot4_1971.checked,
  Verified.single (r := 4) (k := 4090) SignedPivot4_4090.checked]

end Levine.ChartWalshPrice.StarBatch4_1963
