import Levine.ChartWalshData.SignedPivot4_399Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_399

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 399 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 399 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_399


namespace Levine.ChartWalshPrice.SignedPivot4_399

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 399 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_399


namespace Levine.ChartWalshPrice.SignedPivot4_399

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_399


namespace Levine.ChartWalshPrice.SignedPivot4_399

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0x320073006e007d], 7, ![
    ⟨extendPacket2 0x710071007100d2, extendPacket2 0x5421542154217122⟩,
    ⟨extendPacket2 0x44006400d20071, extendPacket2 0x7938790871225421⟩,
    ⟨extendPacket2 0x88008800ec00ec, extendPacket2 0x6980698010881088⟩,
    ⟨extendPacket2 0xd2009200100098, extendPacket2 0x7122706200046984⟩,
    ⟨extendPacket2 0x30005000a800a8, extendPacket2 0x34014469b069b0⟩,
    ⟨extendPacket2 0x40006000c800c8, extendPacket2 0x140017068c068c0⟩,
    ⟨extendPacket2 0x80008000800080, extendPacket2 0x1600160016001600⟩], [
    ⟨16, [
      ⟨extendPacket2 0x880021003e004a, extendPacket2 0x4001100060009, extendPacket2 0x61800505410a1806⟩,
      ⟨extendPacket2 0x1b00450044000e, extendPacket2 0x1d00130014001d, extendPacket2 0x330c214830408c⟩,
      ⟨extendPacket2 0x2e004a0035001a, extendPacket2 0x1e001c00150021, extendPacket2 0x208a08a2090910c2⟩,
      ⟨extendPacket2 0x31002e001b0024, extendPacket2 0x21001e001b0024, extendPacket2 0x4141018600334848⟩,
      ⟨extendPacket2 0x40021003e004a, extendPacket2 0x22001100060009, extendPacket2 0x78000000000000⟩], [
      ⟨0, 1, extendPacket2 0x1d67c83526b0000⟩,
      ⟨0, 2, extendPacket2 0x4141531c120b00dc⟩,
      ⟨0, 3, extendPacket2 0x2f32e400335a3b⟩,
      ⟨0, 4, extendPacket2 0x120b00565b1a5280⟩,
      ⟨0, 5, extendPacket2 0x4141000000004057⟩,
      ⟨1, 2, extendPacket2 0x1f95b94120b0000⟩,
      ⟨1, 3, extendPacket2 0x281e1ae600330000⟩,
      ⟨1, 4, extendPacket2 0x3378005601120000⟩,
      ⟨1, 5, extendPacket2 0x1f9000000000000⟩,
      ⟨2, 3, extendPacket2 0x8880065000000dc⟩,
      ⟨2, 4, extendPacket2 0x1ca00561238120b⟩,
      ⟨2, 5, extendPacket2 0x1a5f⟩,
      ⟨3, 4, extendPacket2 0x19c003300ef⟩,
      ⟨3, 5, extendPacket2 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x440015002e003e, extendPacket2 0x20003000e0005, extendPacket2 0x28282409410a410a⟩,
      ⟨extendPacket2 0x3500e3001a0005, extendPacket2 0x300090022000e, extendPacket2 0x2409244209420909⟩,
      ⟨extendPacket2 0x5a000f0024000b, extendPacket2 0xc000f00240013, extendPacket2 0x8a2004b48484803⟩,
      ⟨extendPacket2 0x2b0015002e003e, extendPacket2 0xd0003000e0005, extendPacket2 0x483000000000000⟩], [
      ⟨0, 1, extendPacket2 0x268b06325258526f⟩,
      ⟨0, 2, extendPacket2 0x7cb120b12e0526f⟩,
      ⟨0, 3, extendPacket2 0x7cb060152580971⟩,
      ⟨0, 4, extendPacket2 0x526f⟩,
      ⟨0, 5, extendPacket2 0x52800000⟩,
      ⟨1, 2, extendPacket2 0x942120b132a120b⟩,
      ⟨1, 3, extendPacket2 0x1e520ef011201f9⟩,
      ⟨1, 4, extendPacket2 0x88800ef⟩,
      ⟨1, 5, extendPacket2 0x1ca0000⟩,
      ⟨2, 3, extendPacket2 0x96d0056120b0888⟩,
      ⟨2, 4, extendPacket2 0x12e4⟩,
      ⟨2, 5, extendPacket2 0x1a5b0000⟩,
      ⟨3, 4, extendPacket2 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1a0088000a0044, extendPacket2 0x2c0004002a0014, extendPacket2 0x1980618018606018⟩,
      ⟨extendPacket2 0x2f001a00340035, extendPacket2 0x2f000c002c0016, extendPacket2 0x4c8198030482409⟩,
      ⟨extendPacket2 0x1003400450041, extendPacket2 0x310012002d001a, extendPacket2 0x5500780028284411⟩,
      ⟨extendPacket2 0x340088000a0044, extendPacket2 0x320004002a0014, extendPacket2 0x4848000000000000⟩], [
      ⟨0, 1, extendPacket2 0x468a41243378731c⟩,
      ⟨0, 2, extendPacket2 0x15c0531c12385280⟩,
      ⟨0, 3, extendPacket2 0x15c00000000040b8⟩,
      ⟨0, 4, extendPacket2 0x140a528009420000⟩,
      ⟨0, 5, extendPacket2 0x1ca000000000000⟩,
      ⟨1, 2, extendPacket2 0x888280200001439⟩,
      ⟨1, 3, extendPacket2 0x8881ab0000007cb⟩,
      ⟨1, 4, extendPacket2 0x8882802088800dc⟩,
      ⟨1, 5, extendPacket2 0x8a7000000d80000⟩,
      ⟨2, 3, extendPacket2 0x19c00000000⟩,
      ⟨2, 4, extendPacket2 0x33⟩,
      ⟨2, 5, extendPacket2 0x942000008500000⟩,
      ⟨3, 4, extendPacket2 0x33⟩,
      ⟨3, 5, extendPacket2 0x1e5000000000000⟩,
      ⟨4, 5, extendPacket2 0x1ca000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1e003b004f004f, extendPacket2 0xe001d00070007, extendPacket2 0x60184c8004830483⟩,
      ⟨extendPacket2 0x410011000b003b, extendPacket2 0x1100210013000b, extendPacket2 0x4411441104830483⟩,
      ⟨extendPacket2 0x5000b004f004f, extendPacket2 0x13002d00070007, extendPacket2 0x2409089100000000⟩], [
      ⟨0, 1, extendPacket2 0x268b13a412380000⟩,
      ⟨0, 2, extendPacket2 0x472514e10116⟩,
      ⟨0, 3, extendPacket2 0x40a454810000120b⟩,
      ⟨0, 4, extendPacket2 0x40b8468a14e10000⟩,
      ⟨0, 5, extendPacket2 0x468a00000000⟩,
      ⟨1, 2, extendPacket2 0x601d000012d30601⟩,
      ⟨1, 3, extendPacket2 0x20b913c100000601⟩,
      ⟨1, 4, extendPacket2 0x20b9094200eb0000⟩,
      ⟨1, 5, extendPacket2 0x92700000000⟩,
      ⟨2, 3, extendPacket2 0x65000013c1⟩,
      ⟨2, 4, extendPacket2 0x1ca12e00000⟩,
      ⟨2, 5, extendPacket2 0x19c00000000⟩,
      ⟨3, 5, extendPacket2 0x19c00000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_399
