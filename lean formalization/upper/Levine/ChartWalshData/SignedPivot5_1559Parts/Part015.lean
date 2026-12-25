import Levine.ChartWalshData.SignedPivot5_1559Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_1559

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1559 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0x5100f2, 0x1b201a9], 7, ![
    ⟨extendPacket0 0x12400a4, extendPacket0 0x50087a18⟩,
    ⟨extendPacket0 0x801f1, extendPacket0 0x7f807e01⟩,
    ⟨extendPacket0 0x3100b2, extendPacket0 0x55016402⟩,
    ⟨extendPacket0 0x1720190, extendPacket0 0x4f022a14⟩,
    ⟨extendPacket0 0x700068, extendPacket0 0x1447ec0⟩,
    ⟨extendPacket0 0xa000c8, extendPacket0 0x2607ca0⟩,
    ⟨extendPacket0 0x18001c0, extendPacket0 0x2a102b00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x80061, extendPacket0 0x2000a, extendPacket0 0x78004411⟩,
      ⟨extendPacket0 0x6701f8, extendPacket0 0xd0018, extendPacket0 0x48034444⟩,
      ⟨extendPacket0 0x6f0009, extendPacket0 0xf001a, extendPacket0 0x30030055⟩], [
      ⟨0, 1, extendPacket0 0x28024414⟩,
      ⟨0, 2, extendPacket0 0x50020000⟩,
      ⟨0, 4, extendPacket0 0x4414⟩,
      ⟨1, 2, extendPacket0 0x2b370000⟩,
      ⟨1, 3, extendPacket0 0x690e001c⟩,
      ⟨1, 4, extendPacket0 0x463⟩,
      ⟨2, 3, extendPacket0 0x13bc0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3901f1, extendPacket0 0x60002, extendPacket0 0x2a801e00⟩,
      ⟨extendPacket0 0x5e0016, extendPacket0 0xb0005, extendPacket0 0x208a1e00⟩,
      ⟨extendPacket0 0x2601f1, extendPacket0 0x190002, extendPacket0 0xa0a0000⟩], [
      ⟨0, 1, extendPacket0 0x6bbc3b26⟩,
      ⟨0, 2, extendPacket0 0x3f45⟩,
      ⟨0, 3, extendPacket0 0x51850000⟩,
      ⟨0, 4, extendPacket0 0x10890000⟩,
      ⟨1, 2, extendPacket0 0x2ab0250c⟩,
      ⟨1, 3, extendPacket0 0x7ab20000⟩,
      ⟨1, 4, extendPacket0 0x181b0000⟩,
      ⟨3, 4, extendPacket0 0x2b20000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1559
