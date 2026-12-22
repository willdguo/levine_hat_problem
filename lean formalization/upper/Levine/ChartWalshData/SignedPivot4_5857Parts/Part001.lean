import Levine.ChartWalshData.SignedPivot4_5857Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_5857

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

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0xb4, fill 0x348⟩,
  ⟨fill 0x88, fill 0x780⟩,
  ⟨fill 0x60, fill 0x650⟩], [
  ⟨0, 1, fill 0x654⟩,
  ⟨0, 2, fill 0x780⟩,
  ⟨1, 2, fill 0x348⟩]⟩

theorem noGraph : casesByBlock.test 4 5857 0 blocks = true := by kernel_check_true

def blockGate (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

theorem blockGate_ok : Pivot.Spaces.Safe 4 5857 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph

open LocalDoubleCut.Polar.Batch

def exterior0 : PhysicalCutMasks.Exterior.Certificate :=
  ⟨0x100010001000100010001000100010001000100010001000100010001, 0x38000000400000003000000038000000380000003000000030000000280000003800000030000000300000002800000038000000180000003000000038000000300000003800000038000000300000003000000038000000280000002000000030000000280000003800000020000000300000002800000028000000300000003000000038000000380000003000000030000000280000003800000020000000300000003800000028000000200000003000000028000000280000003000000038000000300000004000000038000000380000003000000030000000280000003800000030000000300000002800000038000000300000001800000038000000400000003000000030000000300000003000000030000000300000002000000030000000300000003000000020000000200000003000000030000000300000004000000030000000300000004000000040000000300000003000000010000000300000003000000030000000300000003000000030000000300000003000000040000000300000003000000040000000300000003000000030000000300000004000000030000000300000001000000030000000300000003000000030000000300000003000000030000000400000003000000030000000300000002000000030000000300000003000000020000000300000003000000030000000200000003800000040000000300000002800000038000000300000003000000038000000380000003000000030000000380000003800000018000000300000002800000030000000380000003800000020000000300000003800000028000000300000003000000028000000380000003000000030000000280000002800000020000000300000003800000038000000200000003000000028000000380000003000000030000000380000002800000030000000300000002800000028000000200000003800000030000000400000002800000038000000300000003000000038000000380000003000000030000000380000003800000030000000180000002800000040000000300000003000000020000000300000003000000030000000300000003000000030000000300000003000000020000000300000003000000020000000400000003000000030000000300000004000000030000000300000003000000030000000300000003000000040000000300000003000000030000000100000004000000030000000300000003000000030000000300000003000000040000000400000003000000030000000300000003000000030000000300000001000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000000⟩

def planes0 : List ℕ := [0x0, 0x0, 0x0, 0x999d66666666999b0000000000000000999d66666666999b0000000000000000, 0xbeeffca9fac9deef7ee767ff6f7feeeeaffeedb8ebd8cffe6ff677ef7e7f0000, 0xbffbffffffffdffd7fff66ff6f6fefffbffbffffffffdffd7fff77ee7e7e0000, 0x400000000000200080009800908010004000000000002000800088108180fffe]

theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 5857) exterior0 = true :=
  by kernel_check_true

theorem planes0_ok : Section.scoreCheck 4 exterior0 planes0 = true :=
  by kernel_check_true

def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x8880000000000000000000000000000080a0a0000, 0x88800000000000000000000000000000808080000, 0x0, 0x0, 0x20000000000000000000000000000000200000000, 0x404, 0x20000000000000000000000000000000202020404, 0x8800000000000000000000000000000002000400, 0x20400, 0x0, 0x8800000000000000000000000000000000000000, 0xa0000000000000000000000000000000008000100, 0xa00080100, 0x20000000000000000000000000000000802080104, 0x80000000000000000000000000000000208020104]

theorem rate0_0_ok : Section.Common.valid 4 5857 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5857 exterior0 rate0_0 = true)

def rates0 : Section.Rates := [rate0_0]

theorem rates0_ok : rates0.all (Section.Common.valid 4 5857 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl

def ledger0 : Section.Ledger 4 5857 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0x710051, 0x1c0072], 3, ![
    ⟨extendPacket0 0x20004, extendPacket0 0x66667878⟩,
    ⟨extendPacket0 0x82009b, extendPacket0 0x1e663487⟩,
    ⟨extendPacket0 0x2300e9, extendPacket0 0x30375485⟩], [
    ⟨16, [
      ⟨extendPacket0 0x23009b, extendPacket0 0x40002, extendPacket0 0x30030483⟩,
      ⟨extendPacket0 0x21009f, extendPacket0 0x50003, extendPacket0 0x50500483⟩,
      ⟨extendPacket0 0xa1009b, extendPacket0 0x60002, extendPacket0 0x28500000⟩,
      ⟨extendPacket0 0xa3009b, extendPacket0 0x70002, extendPacket0 0x48030000⟩], [
      ⟨0, 1, extendPacket0 0x487b5782⟩,
      ⟨0, 2, extendPacket0 0x18793003⟩,
      ⟨1, 2, extendPacket0 0x60797800⟩]⟩]⟩

theorem packet0_ok : packet0.valid 4 5857 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5857 ledger0.rates packet0 = true)

def block0 : Section.Block 4 5857 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩

theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true

def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x51], 3, ![
    ⟨extendPacket1 0x2, extendPacket1 0x6666⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0x11, extendPacket1 0x5561⟩], [
    ⟨16, [
      ⟨extendPacket1 0x2, extendPacket1 0x1, extendPacket1 0x6060⟩,
      ⟨extendPacket1 0xa, extendPacket1 0x3, extendPacket1 0x1e0⟩,
      ⟨extendPacket1 0x11, extendPacket1 0x4, extendPacket1 0x4141⟩,
      ⟨extendPacket1 0x19, extendPacket1 0x6, extendPacket1 0x20c1⟩], [
      ⟨0, 1, extendPacket1 0x64a9⟩,
      ⟨0, 2, extendPacket1 0x780⟩,
      ⟨1, 2, extendPacket1 0x6781⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x8, extendPacket1 0x2, extendPacket1 0x7800⟩,
      ⟨extendPacket1 0x13, extendPacket1 0x5, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x1b, extendPacket1 0x7, extendPacket1 0x4803⟩], [
      ⟨0, 1, extendPacket1 0x2802⟩,
      ⟨0, 2, extendPacket1 0x7800⟩,
      ⟨1, 2, extendPacket1 0x1801⟩]⟩]⟩

theorem packet1_ok : packet1.valid 4 5857 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5857 ledger0.rates packet1 = true)

def block1 : Section.Block 4 5857 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩

theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true

def packets : List (Section.Scores.Priced 4 5857) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩]

def signedGate := Section.Scores.guard packets

theorem signedGate_ok : Pivot.Spaces.Safe 4 5857 signedGate :=
  Section.Scores.safe patterns4 packets

def route := Pivot.Spaces.alternate blockGate signedGate

theorem route_ok : Pivot.Spaces.Safe 4 5857 route :=
  Pivot.Spaces.Safe.alternate blockGate_ok signedGate_ok

def tickets : Array (Pivot.Ticket 4 5857) := #[]

def prices := Pivot.Spaces.alternate route (Pivot.paidMask tickets)

def guard := prices

theorem guard_ok : Pivot.Spaces.Safe 4 5857 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns4 tickets)


end Representatives
end Levine.ChartWalshPrice.SignedPivot4_5857
