import Levine.ChartWalshData.SignedPivot4_5076Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_5076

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
  ⟨fill 0xe2, fill 0x7902⟩,
  ⟨fill 0x74, fill 0x7308⟩,
  ⟨fill 0x88, fill 0x6b80⟩], [
  ⟨0, 1, fill 0xb95⟩,
  ⟨0, 2, fill 0x173d⟩,
  ⟨1, 2, fill 0x1d37⟩]⟩

theorem noGraph : casesByBlock.test 4 5076 0 blocks = true := by kernel_check_true

def blockGate (a b : ℕ) := decide (a < 1) && (lane 8 a blocks == b)

theorem blockGate_ok : Pivot.Spaces.Safe 4 5076 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph

open LocalDoubleCut.Polar.Batch

def exterior0 : PhysicalCutMasks.Exterior.Certificate :=
  ⟨0x100010001000100010001000100010001000100010001000100010001, 0x38000000400000003800000018000000300000002800000030000000280000003000000028000000300000002800000028000000300000002800000030000000380000004000000030000000280000003800000018000000300000002800000030000000280000002800000030000000300000002800000028000000300000004000000040000000300000003000000030000000300000003000000030000000400000001000000030000000300000003000000030000000300000003000000030000000400000002800000028000000280000002800000030000000200000003000000020000000280000002800000028000000280000003000000020000000300000003800000040000000280000003800000030000000380000003000000038000000300000003800000030000000300000003800000018000000280000003000000038000000380000003000000040000000280000003800000030000000380000003000000030000000380000003800000030000000180000002800000030000000300000003000000030000000300000003000000030000000300000004000000020000000300000003000000030000000300000002000000020000000300000004000000038000000380000003800000038000000400000003000000040000000300000003800000038000000380000003800000030000000100000004000000038000000380000001800000030000000280000002800000030000000280000003000000030000000280000002800000030000000300000002800000040000000380000003000000028000000380000001800000028000000300000002800000030000000280000003000000030000000280000003000000028000000400000003000000028000000280000002800000028000000200000003000000030000000200000002800000028000000280000002800000030000000200000004000000040000000300000003000000030000000300000003000000030000000300000003000000030000000300000003000000030000000400000001000000038000000300000004000000028000000380000003000000030000000380000003000000038000000380000003000000030000000380000002800000018000000380000003000000038000000300000004000000028000000300000003800000030000000380000003000000038000000380000003000000028000000180000004000000030000000380000003800000038000000380000003000000040000000400000003000000038000000380000003800000038000000300000001000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000040000000400000004000000000⟩

def planes0 : List ℕ := [0x0, 0x0, 0x0, 0xb55a9d6600003c3c5aa7669b00003c3c76995ea53c3c00009967a55b3c3c0000, 0xbaa5ae993f7f8282cffef3feff3cbd7f79666d5a41823ffdcffdf3fd7e7f0000, 0xafffbbff3f3fbfffdffdf7fdff7fbd7e6fff7bff7fff3ffcdffef7fe7e7e0000, 0x40004000c08040002000080000804280800080008000c002200008008180fffe]

theorem exterior0_ok : ChartWalshPrice.shape 4 (fastColumn 4 5076) exterior0 = true :=
  by kernel_check_true

theorem planes0_ok : Section.scoreCheck 4 exterior0 planes0 = true :=
  by kernel_check_true

def rate0_0 : Section.Common := Section.Common.byCols 4 16 ![0x200000000000000002000200000000000000080000000000000000, 0x40000000000000000000080000000000000000, 0x0, 0x40000000000000000000000000000000000080, 0x200000000000000000000000000000000000100000000000000000, 0x0, 0x2000200000000000000100000000000000080, 0x10000800, 0x200000000000000002000200000000000000000000000010800080, 0x40000000000000000000000000000010800080, 0x10000800, 0x40000000000000040000000000000000000000000000000800800, 0x240000000000000000000000000000000000180000000000000000, 0x40000000000000000000000000000000000080000000000000000, 0x40000000000000002000200000000000000100000000000800800]

theorem rate0_0_ok : Section.Common.valid 4 5076 exterior0 rate0_0 = true :=
  Section.Common.valid_of_parallel patterns4 exterior0_ok
    (by kernel_check_true : Section.Common.parallel 4 5076 exterior0 rate0_0 = true)

def rates0 : Section.Rates := [rate0_0]

theorem rates0_ok : rates0.all (Section.Common.valid 4 5076 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl

def ledger0 : Section.Ledger 4 5076 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0xd7, 0x99], 3, ![
    ⟨extendPacket0 0x6, extendPacket0 0x1e1e⟩,
    ⟨extendPacket0 0xb, extendPacket0 0x4cb3⟩,
    ⟨extendPacket0 0x11, extendPacket0 0x5541⟩], [
    ⟨16, [
      ⟨extendPacket0 0xb, extendPacket0 0x2, extendPacket0 0x4c80⟩,
      ⟨extendPacket0 0x17, extendPacket0 0x5, extendPacket0 0x4b00⟩,
      ⟨extendPacket0 0x1c, extendPacket0 0x7, extendPacket0 0x780⟩], [
      ⟨0, 1, extendPacket0 0x4a81⟩,
      ⟨0, 2, extendPacket0 0x2c33⟩,
      ⟨1, 2, extendPacket0 0x619e⟩]⟩]⟩

theorem packet0_ok : packet0.valid 4 5076 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5076 ledger0.rates packet0 = true)

def block0 : Section.Block 4 5076 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩

theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true

def extendPacket1 := widen 8 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 8 0 [0x4e], 7, ![
    ⟨extendPacket1 0x91, extendPacket1 0x4141⟩,
    ⟨extendPacket1 0xe2, extendPacket1 0x7902⟩,
    ⟨extendPacket1 0x74, extendPacket1 0x7308⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x144⟩,
    ⟨extendPacket1 0x30, extendPacket1 0x150⟩,
    ⟨extendPacket1 0xc8, extendPacket1 0x61a0⟩,
    ⟨extendPacket1 0x80, extendPacket1 0x1400⟩], [
    ⟨16, [
      ⟨extendPacket1 0x91, extendPacket1 0x1, extendPacket1 0x4141⟩,
      ⟨extendPacket1 0x96, extendPacket1 0x6, extendPacket1 0xa0a⟩,
      ⟨extendPacket1 0x7, extendPacket1 0x7, extendPacket1 0x348⟩,
      ⟨extendPacket1 0xd2, extendPacket1 0x12, extendPacket1 0x7800⟩,
      ⟨extendPacket1 0x43, extendPacket1 0x13, extendPacket1 0x3003⟩], [
      ⟨0, 1, extendPacket1 0x616b⟩,
      ⟨0, 2, extendPacket1 0x1768⟩,
      ⟨0, 4, extendPacket1 0x402b⟩,
      ⟨1, 2, extendPacket1 0x802⟩,
      ⟨1, 4, extendPacket1 0x802⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x44, extendPacket1 0x14, extendPacket1 0x5050⟩,
      ⟨extendPacket1 0xd5, extendPacket1 0x15, extendPacket1 0x1111⟩,
      ⟨extendPacket1 0x81, extendPacket1 0x19, extendPacket1 0x4141⟩], [
      ⟨0, 1, extendPacket1 0x1560⟩,
      ⟨0, 2, extendPacket1 0x4141⟩,
      ⟨0, 3, extendPacket1 0x4141⟩,
      ⟨0, 4, extendPacket1 0x4114⟩,
      ⟨1, 4, extendPacket1 0x4141⟩]⟩]⟩

theorem packet1_ok : packet1.valid 4 5076 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5076 ledger0.rates packet1 = true)

def block1 : Section.Block 4 5076 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩

theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true

def packets : List (Section.Scores.Priced 4 5076) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩]

def signedGate := Section.Scores.guard packets

theorem signedGate_ok : Pivot.Spaces.Safe 4 5076 signedGate :=
  Section.Scores.safe patterns4 packets

def route := Pivot.Spaces.alternate blockGate signedGate

theorem route_ok : Pivot.Spaces.Safe 4 5076 route :=
  Pivot.Spaces.Safe.alternate blockGate_ok signedGate_ok

def tickets : Array (Pivot.Ticket 4 5076) := #[]

def prices := Pivot.Spaces.alternate route (Pivot.paidMask tickets)

def guard := prices

theorem guard_ok : Pivot.Spaces.Safe 4 5076 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns4 tickets)


end Representatives
end Levine.ChartWalshPrice.SignedPivot4_5076
