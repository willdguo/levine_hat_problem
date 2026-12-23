import Levine.ChartWalshData.SignedPivot3_1313Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot3_1313

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 1313 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 7 2 [0x76007600740072, 0x680068006a003c], 5, ![
    ⟨extendPacket0 0x59005900590059, extendPacket0 0x7aa17aa17aa17aa1⟩,
    ⟨extendPacket0 0x2a002a006a003c, extendPacket0 0x18c218c248e20688⟩,
    ⟨extendPacket0 0x6000600060002a, extendPacket0 0x51045104510418c2⟩,
    ⟨extendPacket0 0x38003800380030, extendPacket0 0x7ef07ef07ef00170⟩,
    ⟨extendPacket0 0x74007400740068, extendPacket0 0x2928292829282e84⟩], [
    ⟨16, [
      ⟨extendPacket0 0x10001000a000c, extendPacket0 0xd000d0006000a, extendPacket0 0x550055006602a8⟩,
      ⟨extendPacket0 0x70007000b000d, extendPacket0 0x130013000b0013, extendPacket0 0x4b004b003302a8⟩,
      ⟨extendPacket0 0x600060001000c, extendPacket0 0x1e001e000d000a, extendPacket0 0x1e001e00550000⟩], [
      ⟨0, 1, extendPacket0 0x101710171047040c⟩,
      ⟨0, 2, extendPacket0 0x10bd10bd101502d0⟩,
      ⟨0, 3, extendPacket0 0x390039102e026e⟩,
      ⟨0, 4, extendPacket0 0x10bd10bd00000630⟩,
      ⟨1, 2, extendPacket0 0x10d610d6102e0a85⟩,
      ⟨1, 3, extendPacket0 0x5200520052008f⟩,
      ⟨1, 4, extendPacket0 0xc100c100000888⟩,
      ⟨2, 3, extendPacket0 0x10150000⟩,
      ⟨2, 4, extendPacket0 0x102e102e00000000⟩,
      ⟨3, 4, extendPacket0 0x39003900000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x740074004d002a, extendPacket0 0x10001000150004, extendPacket0 0x28282828028510c2⟩,
      ⟨extendPacket0 0x38003800590001, extendPacket0 0x8000800010019, extendPacket0 0x7800780052801441⟩,
      ⟨extendPacket0 0x12001200330065, extendPacket0 0xa000a00030003, extendPacket0 0x4422442230032828⟩,
      ⟨extendPacket0 0x4b004b00320073, extendPacket0 0xb000b000e0005, extendPacket0 0x483048360062222⟩,
      ⟨extendPacket0 0x2d002d004d004f, extendPacket0 0x11001100150007, extendPacket0 0x1089108900002409⟩,
      ⟨extendPacket0 0x740074004d0069, extendPacket0 0x10001000150009, extendPacket0 0x2a80⟩], [
      ⟨0, 1, extendPacket0 0x40bf40bf123f0031⟩,
      ⟨0, 2, extendPacket0 0x32b512d3⟩,
      ⟨0, 3, extendPacket0 0x3caf3caf70203a83⟩,
      ⟨0, 4, extendPacket0 0x38bf38bf12971003⟩,
      ⟨1, 2, extendPacket0 0x40170e89⟩,
      ⟨1, 3, extendPacket0 0x22a0483⟩,
      ⟨1, 4, extendPacket0 0x483⟩,
      ⟨2, 3, extendPacket0 0x102e00ec⟩,
      ⟨2, 4, extendPacket0 0x101502d0⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x4d004d00520016, extendPacket0 0x150015000a0006, extendPacket0 0x285028512120a0a⟩,
      ⟨extendPacket0 0x4a004a0058001a, extendPacket0 0x60006000c000c, extendPacket0 0x186018602d01980⟩,
      ⟨extendPacket0 0x130013002d0043, extendPacket0 0x700070011000d, extendPacket0 0x303030310892112⟩,
      ⟨extendPacket0 0x4d004d00470026, extendPacket0 0x1500150013000e, extendPacket0 0x4b1212⟩,
      ⟨extendPacket0 0x4d004d0052007f, extendPacket0 0x150015000a000f, extendPacket0 0x208a⟩], [
      ⟨0, 1, extendPacket0 0x42974297426f30b8⟩,
      ⟨0, 2, extendPacket0 0x10c010c43a20000⟩,
      ⟨0, 3, extendPacket0 0x10860b1a⟩,
      ⟨0, 4, extendPacket0 0x1295129511220000⟩,
      ⟨1, 2, extendPacket0 0x4015401550500807⟩,
      ⟨1, 3, extendPacket0 0x5200be⟩,
      ⟨1, 4, extendPacket0 0xfa0000⟩,
      ⟨2, 3, extendPacket0 0x3b008f⟩,
      ⟨2, 4, extendPacket0 0x1017101700000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1313
