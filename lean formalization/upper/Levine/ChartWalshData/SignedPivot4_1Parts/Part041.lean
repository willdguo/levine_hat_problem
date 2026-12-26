import Levine.ChartWalshData.SignedPivot4_1Parts.Part040

namespace Levine.ChartWalshPrice.SignedPivot4_1

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open LocalDoubleCut.Polar.Batch

def block132 : Section.Block 4 1 := ⟨ledger1, packet132, ⟨packet132_ok⟩⟩

def extendPacket133 := widen 8 0 0

def packet133 : Section.Packet :=
  ⟨0, masks 8 0 [0x6], 7, ![
    ⟨extendPacket133 0xb1, extendPacket133 0x5401⟩,
    ⟨extendPacket133 0x36, extendPacket133 0x1e0a⟩,
    ⟨extendPacket133 0x8, extendPacket133 0x7f80⟩,
    ⟨extendPacket133 0x10, extendPacket133 0x4⟩,
    ⟨extendPacket133 0x20, extendPacket133 0x10⟩,
    ⟨extendPacket133 0x40, extendPacket133 0x20⟩,
    ⟨extendPacket133 0x80, extendPacket133 0x140⟩], [
    ⟨16, [
      ⟨extendPacket133 0x3e, extendPacket133 0x6, extendPacket133 0x410a⟩,
      ⟨extendPacket133 0x16, extendPacket133 0x12, extendPacket133 0x618⟩,
      ⟨extendPacket133 0x1e, extendPacket133 0x16, extendPacket133 0x4092⟩,
      ⟨extendPacket133 0x11, extendPacket133 0x51, extendPacket133 0x550⟩,
      ⟨extendPacket133 0x19, extendPacket133 0x55, extendPacket133 0x2d0⟩], [
      ⟨0, 1, extendPacket133 0x4680⟩,
      ⟨0, 2, extendPacket133 0x1c0⟩,
      ⟨0, 4, extendPacket133 0x4402⟩,
      ⟨1, 2, extendPacket133 0x43c9⟩,
      ⟨1, 4, extendPacket133 0x60b⟩,
      ⟨1, 6, extendPacket133 0x601⟩,
      ⟨2, 4, extendPacket133 0x342⟩,
      ⟨2, 6, extendPacket133 0x1c0⟩]⟩,
    ⟨16, [
      ⟨extendPacket133 0x36, extendPacket133 0x2, extendPacket133 0x1e00⟩,
      ⟨extendPacket133 0x8, extendPacket133 0x4, extendPacket133 0x780⟩,
      ⟨extendPacket133 0x7, extendPacket133 0x43, extendPacket133 0x942⟩,
      ⟨extendPacket133 0xf, extendPacket133 0x47, extendPacket133 0x10c2⟩], [
      ⟨0, 1, extendPacket133 0x4c80⟩,
      ⟨0, 2, extendPacket133 0x15c0⟩,
      ⟨0, 6, extendPacket133 0x1400⟩,
      ⟨1, 2, extendPacket133 0x43c3⟩,
      ⟨1, 6, extendPacket133 0xc01⟩,
      ⟨2, 6, extendPacket133 0x1c0⟩]⟩,
    ⟨16, [
      ⟨extendPacket133 0x26, extendPacket133 0xa, extendPacket133 0x1806⟩,
      ⟨extendPacket133 0x2e, extendPacket133 0xe, extendPacket133 0x186⟩,
      ⟨extendPacket133 0x21, extendPacket133 0x49, extendPacket133 0x1144⟩,
      ⟨extendPacket133 0x29, extendPacket133 0x4d, extendPacket133 0x8c4⟩], [
      ⟨0, 1, extendPacket133 0x5880⟩,
      ⟨0, 2, extendPacket133 0x1c0⟩,
      ⟨0, 6, extendPacket133 0x1400⟩,
      ⟨1, 2, extendPacket133 0x49c3⟩,
      ⟨1, 6, extendPacket133 0xc01⟩,
      ⟨2, 6, extendPacket133 0x1c0⟩]⟩,
    ⟨16, [
      ⟨extendPacket133 0x6, extendPacket133 0x1a, extendPacket133 0x1806⟩,
      ⟨extendPacket133 0xe, extendPacket133 0x1e, extendPacket133 0x186⟩,
      ⟨extendPacket133 0x1, extendPacket133 0x59, extendPacket133 0x1144⟩,
      ⟨extendPacket133 0x9, extendPacket133 0x5d, extendPacket133 0x8c4⟩], [
      ⟨0, 1, extendPacket133 0x5880⟩,
      ⟨0, 2, extendPacket133 0x1c0⟩,
      ⟨0, 6, extendPacket133 0x1400⟩,
      ⟨1, 2, extendPacket133 0x49c3⟩,
      ⟨1, 6, extendPacket133 0xc01⟩,
      ⟨2, 6, extendPacket133 0x1c0⟩]⟩,
    ⟨16, [
      ⟨extendPacket133 0x18, extendPacket133 0xc, extendPacket133 0x1980⟩,
      ⟨extendPacket133 0x17, extendPacket133 0x4b, extendPacket133 0x942⟩,
      ⟨extendPacket133 0x1f, extendPacket133 0x4f, extendPacket133 0x10c2⟩], [
      ⟨0, 1, extendPacket133 0x5880⟩,
      ⟨0, 2, extendPacket133 0x1c0⟩,
      ⟨0, 6, extendPacket133 0x1400⟩,
      ⟨1, 2, extendPacket133 0x49c3⟩,
      ⟨1, 6, extendPacket133 0xc01⟩,
      ⟨2, 6, extendPacket133 0x1c0⟩]⟩,
    ⟨16, [
      ⟨extendPacket133 0x28, extendPacket133 0x14, extendPacket133 0x1980⟩,
      ⟨extendPacket133 0x27, extendPacket133 0x53, extendPacket133 0x942⟩,
      ⟨extendPacket133 0x2f, extendPacket133 0x57, extendPacket133 0x10c2⟩], [
      ⟨0, 1, extendPacket133 0x5880⟩,
      ⟨0, 2, extendPacket133 0x1c0⟩,
      ⟨0, 6, extendPacket133 0x1400⟩,
      ⟨1, 2, extendPacket133 0x49c3⟩,
      ⟨1, 6, extendPacket133 0xc01⟩,
      ⟨2, 6, extendPacket133 0x1c0⟩]⟩,
    ⟨16, [
      ⟨extendPacket133 0x38, extendPacket133 0x1c, extendPacket133 0x1980⟩,
      ⟨extendPacket133 0x37, extendPacket133 0x5b, extendPacket133 0x942⟩,
      ⟨extendPacket133 0x3f, extendPacket133 0x5f, extendPacket133 0x10c2⟩], [
      ⟨0, 1, extendPacket133 0x5880⟩,
      ⟨0, 2, extendPacket133 0x1c0⟩,
      ⟨0, 6, extendPacket133 0x1400⟩,
      ⟨1, 2, extendPacket133 0x49c3⟩,
      ⟨1, 6, extendPacket133 0xc01⟩,
      ⟨2, 6, extendPacket133 0x1c0⟩]⟩]⟩

theorem packet133_ok : packet133.valid 4 1 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1 ledger0.rates packet133 = true)

def block133 : Section.Block 4 1 := ⟨ledger0, packet133, ⟨packet133_ok⟩⟩

def packets : List (Section.Block 4 1) := [block0, block1, block2, block3, block4, block5, block6, block7, block8, block9, block10, block11, block12, block13, block14, block15, block16, block17, block18, block19, block20, block21, block22, block23, block24, block25, block26, block27, block28, block29, block30, block31, block32, block33, block34, block35, block36, block37, block38, block39, block40, block41, block42, block43, block44, block45, block46, block47, block48, block49, block50, block51, block52, block53, block54, block55, block56, block57, block58, block59, block60, block61, block62, block63, block64, block65, block66, block67, block68, block69, block70, block71, block72, block73, block74, block75, block76, block77, block78, block79, block80, block81, block82, block83, block84, block85, block86, block87, block88, block89, block90, block91, block92, block93, block94, block95, block96, block97, block98, block99, block100, block101, block102, block103, block104, block105, block106, block107, block108, block109, block110, block111, block112, block113, block114, block115, block116, block117, block118, block119, block120, block121, block122, block123, block124, block125, block126, block127, block128, block129, block130, block131, block132, block133]

def signedGate := Section.guard packets

theorem signedGate_ok : Pivot.Spaces.Safe 4 1 signedGate :=
  Section.safe patterns4 packets

def route := Pivot.Spaces.alternate blockGate signedGate

theorem route_ok : Pivot.Spaces.Safe 4 1 route :=
  Pivot.Spaces.Safe.alternate blockGate_ok signedGate_ok

def tickets : Array (Pivot.Ticket 4 1) := #[]

def prices := Pivot.Spaces.alternate route (Pivot.paidMask tickets)

def guard := prices

theorem guard_ok : Pivot.Spaces.Safe 4 1 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns4 tickets)

def columns : LocalDoubleCut.Full.Table 4 16 := ⟨![0, 0, 1, 0, 2, 4, 8, 0, 8, 0, 0, 0, 0, 0, 0], ![
  ⟨[0], []⟩,
  ⟨[1], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[0, 1], [(4, 0), (5, 1), (6, 2), (7, 3)]⟩,
  ⟨[2], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 2], [(8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[1, 2], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[0, 1, 2], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3)]⟩,
  ⟨[3], [(0, 12), (1, 13), (2, 14), (3, 15), (12, 0), (13, 1), (14, 2), (15, 3)]⟩,
  ⟨[0, 3], [(12, 0), (13, 1), (14, 2), (15, 3)]⟩,
  ⟨[1, 3], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩,
  ⟨[0, 1, 3], [(4, 0), (5, 1), (6, 2), (7, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩,
  ⟨[2, 3], [(0, 8), (1, 9), (2, 10), (3, 11), (8, 0), (9, 1), (10, 2), (11, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩,
  ⟨[0, 2, 3], [(8, 0), (9, 1), (10, 2), (11, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩,
  ⟨[1, 2, 3], [(0, 4), (1, 5), (2, 6), (3, 7), (4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩,
  ⟨[0, 1, 2, 3], [(4, 0), (5, 1), (6, 2), (7, 3), (8, 0), (9, 1), (10, 2), (11, 3), (12, 0), (13, 1), (14, 2), (15, 3)]⟩]⟩

end Levine.ChartWalshPrice.SignedPivot4_1
