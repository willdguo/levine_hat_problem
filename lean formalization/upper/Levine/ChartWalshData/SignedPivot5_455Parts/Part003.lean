import Levine.ChartWalshData.SignedPivot5_455Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_455

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 455 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 455 ledger0.rates packet1 = true)

def block1 : Section.Block 5 455 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩

theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true

def extendPacket2 := widen 9 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 9 1 [0x13300b9], 8, ![
    ⟨extendPacket2 0x1b100d2, extendPacket2 0x39416002⟩,
    ⟨extendPacket2 0x1e401e4, extendPacket2 0x14081408⟩,
    ⟨extendPacket2 0x8801b1, extendPacket2 0x79803941⟩,
    ⟨extendPacket2 0xd20190, extendPacket2 0x60026c04⟩,
    ⟨extendPacket2 0x19001a0, extendPacket2 0x6c046c10⟩,
    ⟨extendPacket2 0x400040, extendPacket2 0x600060⟩,
    ⟨extendPacket2 0x800088, extendPacket2 0x6007980⟩,
    ⟨extendPacket2 0x1a00100, extendPacket2 0x6c106a00⟩], [
    ⟨16, [
      ⟨extendPacket2 0x880087, extendPacket2 0x40007, extendPacket2 0x19804803⟩,
      ⟨extendPacket2 0xf00a6, extendPacket2 0xf000b, extendPacket2 0x4831806⟩,
      ⟨extendPacket2 0x210021, extendPacket2 0x11000c, extendPacket2 0x5055005⟩,
      ⟨extendPacket2 0xa60087, extendPacket2 0x1a0007, extendPacket2 0x18060000⟩], [
      ⟨0, 1, extendPacket2 0x8956001⟩,
      ⟨0, 2, extendPacket2 0x2983521f⟩,
      ⟨0, 3, extendPacket2 0x48034296⟩,
      ⟨0, 4, extendPacket2 0x69150000⟩,
      ⟨1, 2, extendPacket2 0x16953c97⟩,
      ⟨1, 3, extendPacket2 0x16950a95⟩,
      ⟨1, 4, extendPacket2 0x16950000⟩,
      ⟨2, 3, extendPacket2 0x20974c1f⟩,
      ⟨3, 4, extendPacket2 0x20970000⟩]⟩]⟩

theorem packet2_ok : packet2.valid 5 455 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 455 ledger0.rates packet2 = true)

def block2 : Section.Block 5 455 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩

theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true

def extendPacket3 := widen 9 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 9 0 [0x137], 8, ![
    ⟨extendPacket3 0x1b1, extendPacket3 0x3941⟩,
    ⟨extendPacket3 0xd2, extendPacket3 0x6002⟩,
    ⟨extendPacket3 0x88, extendPacket3 0x7980⟩,
    ⟨extendPacket3 0x190, extendPacket3 0x6c04⟩,
    ⟨extendPacket3 0x64, extendPacket3 0x7808⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x60⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x600⟩,
    ⟨extendPacket3 0x1a0, extendPacket3 0x6c10⟩], [
    ⟨8, [
      ⟨extendPacket3 0x1eb, extendPacket3 0x7, extendPacket3 0x20c1⟩,
      ⟨extendPacket3 0x3e, extendPacket3 0x16, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0x107, extendPacket3 0x13, extendPacket3 0x4b⟩], [
      ⟨0, 1, extendPacket3 0x211e⟩,
      ⟨0, 2, extendPacket3 0x68fd⟩,
      ⟨0, 4, extendPacket3 0x68fd⟩,
      ⟨1, 2, extendPacket3 0x211e⟩,
      ⟨2, 4, extendPacket3 0x89d⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x1f, extendPacket3 0x1f, extendPacket3 0x4b⟩,
      ⟨extendPacket3 0x18f, extendPacket3 0x17, extendPacket3 0x4b⟩], [
      ⟨0, 1, extendPacket3 0x689c⟩,
      ⟨0, 3, extendPacket3 0x70e9⟩,
      ⟨1, 3, extendPacket3 0x2802⟩,
      ⟨3, 4, extendPacket3 0x1089⟩]⟩]⟩

theorem packet3_ok : packet3.valid 5 455 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 455 ledger0.rates packet3 = true)

def block3 : Section.Block 5 455 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩

theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true

def extendPacket4 := widen 9 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 9 0 [], 9, ![
    ⟨extendPacket4 0x1b1, extendPacket4 0x3941⟩,
    ⟨extendPacket4 0xd2, extendPacket4 0x6002⟩,
    ⟨extendPacket4 0x64, extendPacket4 0x7808⟩,
    ⟨extendPacket4 0x88, extendPacket4 0x7980⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x4⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x10⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x60⟩,
    ⟨extendPacket4 0x100, extendPacket4 0x6a00⟩,
    ⟨extendPacket4 0x180, extendPacket4 0x6c00⟩], [
    ⟨8, [
      ⟨extendPacket4 0x4a, extendPacket4 0x1a, extendPacket4 0x186⟩,
      ⟨extendPacket4 0xcc, extendPacket4 0x2c, extendPacket4 0x198⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0x2e, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x92, extendPacket4 0x42, extendPacket4 0x6060⟩,
      ⟨extendPacket4 0x179, extendPacket4 0x49, extendPacket4 0x40a1⟩,
      ⟨extendPacket4 0x82, extendPacket4 0x52, extendPacket4 0x66⟩,
      ⟨extendPacket4 0xa, extendPacket4 0x5a, extendPacket4 0x66⟩,
      ⟨extendPacket4 0x7, extendPacket4 0x87, extendPacket4 0x4803⟩,
      ⟨extendPacket4 0x29, extendPacket4 0x99, extendPacket4 0x285⟩,
      ⟨extendPacket4 0x154, extendPacket4 0xb4, extendPacket4 0x120c⟩,
      ⟨extendPacket4 0xf, extendPacket4 0x10f, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x11, extendPacket4 0x121, extendPacket4 0x1111⟩,
      ⟨extendPacket4 0x162, extendPacket4 0x132, extendPacket4 0xc12⟩,
      ⟨extendPacket4 0x153, extendPacket4 0x33, extendPacket4 0x55⟩,
      ⟨extendPacket4 0x1e5, extendPacket4 0x35, extendPacket4 0x55⟩,
      ⟨extendPacket4 0x109, extendPacket4 0x39, extendPacket4 0x55⟩], [
      ⟨0, 1, extendPacket4 0x6ee9⟩,
      ⟨0, 2, extendPacket4 0x3663⟩,
      ⟨0, 3, extendPacket4 0x4982⟩,
      ⟨0, 4, extendPacket4 0x1fe0⟩,
      ⟨0, 5, extendPacket4 0x29e2⟩,
      ⟨0, 6, extendPacket4 0x276b⟩,
      ⟨0, 7, extendPacket4 0x1e00⟩,
      ⟨0, 8, extendPacket4 0xf08⟩,
      ⟨1, 3, extendPacket4 0x268b⟩,
      ⟨1, 5, extendPacket4 0x468a⟩,
      ⟨1, 6, extendPacket4 0x61⟩,
      ⟨1, 7, extendPacket4 0x4803⟩,
      ⟨2, 3, extendPacket4 0xe89⟩,
      ⟨2, 4, extendPacket4 0xe89⟩,
      ⟨2, 7, extendPacket4 0xe89⟩,
      ⟨2, 8, extendPacket4 0x1e00⟩,
      ⟨3, 6, extendPacket4 0x181⟩,
      ⟨3, 7, extendPacket4 0xe89⟩,
      ⟨3, 8, extendPacket4 0xe89⟩,
      ⟨4, 8, extendPacket4 0xe89⟩,
      ⟨5, 7, extendPacket4 0xe89⟩,
      ⟨5, 8, extendPacket4 0xe89⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xc2, extendPacket4 0x12, extendPacket4 0x6006⟩,
      ⟨extendPacket4 0xa6, extendPacket4 0x16, extendPacket4 0x1806⟩,
      ⟨extendPacket4 0x44, extendPacket4 0x24, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0x86, extendPacket4 0x36, extendPacket4 0x1e⟩,
      ⟨extendPacket4 0x174, extendPacket4 0x94, extendPacket4 0x120c⟩,
      ⟨extendPacket4 0x43, extendPacket4 0xa3, extendPacket4 0x1111⟩,
      ⟨extendPacket4 0x1e2, extendPacket4 0xb2, extendPacket4 0xa14⟩,
      ⟨extendPacket4 0x31, extendPacket4 0x101, extendPacket4 0x1441⟩,
      ⟨extendPacket4 0x21, extendPacket4 0x111, extendPacket4 0x505⟩,
      ⟨extendPacket4 0x172, extendPacket4 0x122, extendPacket4 0xc12⟩,
      ⟨extendPacket4 0x1d4, extendPacket4 0x134, extendPacket4 0x1414⟩,
      ⟨extendPacket4 0x181, extendPacket4 0x31, extendPacket4 0x55⟩], [
      ⟨0, 1, extendPacket4 0x6f09⟩,
      ⟨0, 4, extendPacket4 0x37e2⟩,
      ⟨0, 5, extendPacket4 0x1fe0⟩,
      ⟨0, 7, extendPacket4 0x181⟩,
      ⟨0, 8, extendPacket4 0x7168⟩,
      ⟨1, 2, extendPacket4 0x6e88⟩,
      ⟨1, 4, extendPacket4 0x468a⟩,
      ⟨1, 5, extendPacket4 0x6001⟩,
      ⟨1, 7, extendPacket4 0xe89⟩,
      ⟨1, 8, extendPacket4 0x268b⟩,
      ⟨2, 5, extendPacket4 0xe89⟩,
      ⟨2, 7, extendPacket4 0xe89⟩,
      ⟨2, 8, extendPacket4 0x1e00⟩,
      ⟨5, 7, extendPacket4 0xe89⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x64, extendPacket4 0x4, extendPacket4 0x7800⟩,
      ⟨extendPacket4 0x1d5, extendPacket4 0x5, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0x88, extendPacket4 0x8, extendPacket4 0x1980⟩,
      ⟨extendPacket4 0x3e, extendPacket4 0xe, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x107, extendPacket4 0x7, extendPacket4 0x4b⟩], [
      ⟨0, 1, extendPacket4 0x46eb⟩,
      ⟨0, 2, extendPacket4 0x1108⟩,
      ⟨0, 3, extendPacket4 0x1108⟩,
      ⟨1, 3, extendPacket4 0x268b⟩,
      ⟨2, 3, extendPacket4 0xe89⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x1eb, extendPacket4 0xb, extendPacket4 0x20c1⟩,
      ⟨extendPacket4 0x2e, extendPacket4 0x1e, extendPacket4 0x208a⟩,
      ⟨extendPacket4 0x18f, extendPacket4 0xf, extendPacket4 0x4b⟩], [
      ⟨0, 1, extendPacket4 0x468a⟩,
      ⟨0, 2, extendPacket4 0x276b⟩,
      ⟨0, 3, extendPacket4 0x468a⟩,
      ⟨0, 4, extendPacket4 0xf08⟩,
      ⟨1, 4, extendPacket4 0x268b⟩,
      ⟨2, 3, extendPacket4 0x181⟩,
      ⟨2, 4, extendPacket4 0xe89⟩,
      ⟨3, 4, extendPacket4 0x181⟩]⟩]⟩

theorem packet4_ok : packet4.valid 5 455 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 455 ledger0.rates packet4 = true)

def block4 : Section.Block 5 455 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩

theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true

def packets : List (Section.Scores.Priced 5 455) := [⟨block0, ⟨paid0⟩⟩, ⟨block1, ⟨paid1⟩⟩, ⟨block2, ⟨paid2⟩⟩, ⟨block3, ⟨paid3⟩⟩, ⟨block4, ⟨paid4⟩⟩]

def signedGate := Section.Scores.guard packets

theorem signedGate_ok : Pivot.Spaces.Safe 5 455 signedGate :=
  Section.Scores.safe patterns5 packets

def route := Pivot.Spaces.alternate blockGate signedGate

theorem route_ok : Pivot.Spaces.Safe 5 455 route :=
  Pivot.Spaces.Safe.alternate blockGate_ok signedGate_ok

def tickets : Array (Pivot.Ticket 5 455) := #[]

def prices := Pivot.Spaces.alternate route (Pivot.paidMask tickets)

def guard := prices

theorem guard_ok : Pivot.Spaces.Safe 5 455 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns5 tickets)


end Representatives
end Levine.ChartWalshPrice.SignedPivot5_455
