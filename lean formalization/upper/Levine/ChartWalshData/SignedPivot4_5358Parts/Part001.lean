import Levine.ChartWalshData.SignedPivot4_5358Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_5358

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives

open LocalDoubleCut.Polar.Batch

def fill := widen 8 0 0

def blocks := masks 8 0 [
  ]

def casesByBlock : System 6 :=
  ⟨![
  ⟨fill 0xb1, fill 0x241⟩,
  ⟨fill 0xc2, fill 0x1202⟩,
  ⟨fill 0xd4, fill 0xc08⟩,
  ⟨fill 0xa8, fill 0x2880⟩,
  ⟨fill 0x80, fill 0x5644⟩,
  ⟨fill 0x40, fill 0x2220⟩], [
  ⟨0, 1, fill 0x1274⟩,
  ⟨0, 2, fill 0xd94⟩,
  ⟨0, 3, fill 0x2828⟩,
  ⟨0, 4, fill 0x140a⟩,
  ⟨0, 5, fill 0x23c2⟩,
  ⟨1, 2, fill 0xd94⟩,
  ⟨1, 3, fill 0x2828⟩,
  ⟨1, 4, fill 0x549⟩,
  ⟨1, 5, fill 0x3281⟩,
  ⟨4, 5, fill 0x1143⟩]⟩

theorem noGraph : casesByBlock.test 4 5358 0 blocks = true := by kernel_check_true

def blockGate (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

theorem blockGate_ok : Pivot.Spaces.Safe 4 5358 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph

open LocalDoubleCut.Polar.Batch

def exterior0 : PhysicalCutMasks.Exterior.Certificate :=
  ⟨0x100010001000100010001000100010001000100010001000100010001, 0x38000000280000003000000030000000300000003000000038000000280000004000000030000000280000002800000028000000280000001800000030000000300000003000000030000000300000003000000030000000400000001800000038000000380000002800000028000000280000002800000028000000280000003000000038000000380000003000000030000000380000003800000030000000400000003800000038000000180000003000000028000000280000003000000030000000380000003000000038000000380000003000000038000000300000004000000038000000300000002800000038000000180000002800000030000000400000003000000030000000300000003800000038000000380000002800000038000000280000003800000038000000300000003000000018000000300000003800000038000000300000003000000038000000380000004000000018000000300000003000000038000000380000003000000030000000280000002800000030000000380000003000000028000000300000003800000030000000280000003000000028000000400000002800000030000000280000001800000028000000300000003800000028000000300000003800000030000000300000002800000030000000280000003800000030000000380000002000000020000000280000003800000030000000380000002000000038000000300000002800000030000000300000003800000030000000280000002000000028000000300000002800000038000000300000003000000028000000400000002800000028000000300000003000000038000000280000003000000028000000180000003000000028000000380000002800000028000000280000003000000030000000200000003000000038000000280000002800000028000000200000002000000030000000200000003800000038000000300000003000000038000000380000003000000030000000380000003800000030000000300000002800000028000000400000001800000038000000300000004000000028000000380000003000000030000000380000003000000038000000380000003000000030000000380000002800000018000000380000003000000038000000300000004000000028000000300000003800000030000000380000003000000038000000380000003000000028000000180000004000000030000000380000003800000038000000380000003000000040000000400000003000000038000000380000003800000038000000300000001000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000000⟩

def planes0 : List ℕ := [0x0, 0x0, 0x0, 0xc33e01ff66765a5e0ff2cd3355576969aa55966df0f0cccd9967a55b3c3c0000, 0xbe43fdc0ff79ff6d7ebffdfcee8adeb8ede2e1d68d82fff1cffdf3fd7e7f0000, 0xff7dfcffff6fff7b7ffdfcffffddfffffffff7fbfffffffcdffef7fe7e7e0000, 0x8002000080008080000200002000000000080000000002200008008180fffe]

theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 5358) exterior0 = true :=
  by kernel_check_true

theorem planes0_ok : Section.scoreCheck 4 exterior0 planes0 = true :=
  by kernel_check_true

def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x2000200020002, 0x0, 0x2000000000002, 0x1000000010100020, 0x200000002, 0x1000000010100020, 0x20002, 0x1000000011000100, 0x1000020, 0x1000000011000100, 0x201020020, 0x100100, 0x2000000020000, 0x100100, 0x2000200000000]

theorem rate0_0_ok : Section.Common.valid 4 5358 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5358 exterior0 rate0_0 = true)

def rates0 : Section.Rates := [rate0_0]

theorem rates0_ok : rates0.all (Section.Common.valid 4 5358 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl

def ledger0 : Section.Ledger 4 5358 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x82], 7, ![
    ⟨extendPacket0 0x11, extendPacket0 0x5541⟩,
    ⟨extendPacket0 0x74, extendPacket0 0x5b08⟩,
    ⟨extendPacket0 0x8, extendPacket0 0x7f80⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x144⟩,
    ⟨extendPacket0 0x30, extendPacket0 0x150⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x2220⟩,
    ⟨extendPacket0 0xc2, extendPacket0 0x1202⟩], [
    ⟨16, [
      ⟨extendPacket0 0x11, extendPacket0 0x1, extendPacket0 0x1441⟩,
      ⟨extendPacket0 0x31, extendPacket0 0x9, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x21, extendPacket0 0x11, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0x1, extendPacket0 0x19, extendPacket0 0x55⟩], [
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨0, 4, extendPacket0 0x4408⟩,
      ⟨3, 4, extendPacket0 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8, extendPacket0 0x4, extendPacket0 0x2a80⟩,
      ⟨extendPacket0 0x3c, extendPacket0 0x26, extendPacket0 0x2a8⟩,
      ⟨extendPacket0 0x14, extendPacket0 0x2a, extendPacket0 0x2828⟩], [
      ⟨0, 1, extendPacket0 0x362⟩,
      ⟨0, 2, extendPacket0 0x362⟩,
      ⟨1, 2, extendPacket0 0x888⟩,
      ⟨1, 3, extendPacket0 0xbea⟩,
      ⟨1, 5, extendPacket0 0x2a82⟩,
      ⟨2, 3, extendPacket0 0x2168⟩,
      ⟨2, 5, extendPacket0 0x20a0⟩,
      ⟨3, 5, extendPacket0 0x2aa⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x18, extendPacket0 0x1c, extendPacket0 0x780⟩,
      ⟨extendPacket0 0x5, extendPacket0 0x2b, extendPacket0 0x528⟩,
      ⟨extendPacket0 0x1c, extendPacket0 0x2e, extendPacket0 0x2a8⟩], [
      ⟨0, 1, extendPacket0 0x51c⟩,
      ⟨0, 2, extendPacket0 0x67e⟩,
      ⟨0, 4, extendPacket0 0x140a⟩,
      ⟨0, 5, extendPacket0 0x7b6⟩,
      ⟨1, 2, extendPacket0 0x2aa⟩,
      ⟨1, 4, extendPacket0 0x1221⟩,
      ⟨2, 4, extendPacket0 0x1c8⟩,
      ⟨2, 5, extendPacket0 0x2aa⟩]⟩]⟩

theorem packet0_ok : packet0.valid 4 5358 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5358 ledger0.rates packet0 = true)

def block0 : Section.Block 4 5358 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩

theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true

def packets : List (Section.Scores.Priced 4 5358) := [⟨block0, ⟨paid0⟩⟩]

def signedGate := Section.Scores.guard packets

theorem signedGate_ok : Pivot.Spaces.Safe 4 5358 signedGate :=
  Section.Scores.safe patterns4 packets

def route := Pivot.Spaces.alternate blockGate signedGate

theorem route_ok : Pivot.Spaces.Safe 4 5358 route :=
  Pivot.Spaces.Safe.alternate blockGate_ok signedGate_ok

def tickets : Array (Pivot.Ticket 4 5358) := #[]

def prices := Pivot.Spaces.alternate route (Pivot.paidMask tickets)

def guard := prices

theorem guard_ok : Pivot.Spaces.Safe 4 5358 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns4 tickets)


end Representatives
end Levine.ChartWalshPrice.SignedPivot4_5358
