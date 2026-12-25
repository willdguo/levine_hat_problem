import Levine.ChartWalshData.SignedPivot4_238Parts.Part040

namespace Levine.ChartWalshPrice.SignedPivot4_238

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 8 0 [0x93, 0xc], 6, ![
    ⟨extendPacket6 0x31, extendPacket6 0x5541⟩,
    ⟨extendPacket6 0x6c, extendPacket6 0x4c8⟩,
    ⟨extendPacket6 0x52, extendPacket6 0x6542⟩,
    ⟨extendPacket6 0x20, extendPacket6 0x10⟩,
    ⟨extendPacket6 0x40, extendPacket6 0x320⟩,
    ⟨extendPacket6 0xd0, extendPacket6 0xa44⟩], [
    ⟨8, [
      ⟨extendPacket6 0x4c, extendPacket6 0xa, extendPacket6 0x4c8⟩,
      ⟨extendPacket6 0x1e, extendPacket6 0xe, extendPacket6 0x6180⟩,
      ⟨extendPacket6 0x12, extendPacket6 0x14, extendPacket6 0x2222⟩,
      ⟨extendPacket6 0xc, extendPacket6 0x1a, extendPacket6 0x78⟩,
      ⟨extendPacket6 0x5e, extendPacket6 0x1e, extendPacket6 0x4092⟩,
      ⟨extendPacket6 0xbc, extendPacket6 0x22, extendPacket6 0xc0c⟩,
      ⟨extendPacket6 0x9c, extendPacket6 0x2a, extendPacket6 0xa14⟩,
      ⟨extendPacket6 0xce, extendPacket6 0x2e, extendPacket6 0x198⟩], [
      ⟨0, 3, extendPacket6 0x444⟩,
      ⟨0, 4, extendPacket6 0x404c⟩,
      ⟨1, 2, extendPacket6 0x208a⟩,
      ⟨1, 3, extendPacket6 0x4f⟩,
      ⟨1, 4, extendPacket6 0x2ac⟩,
      ⟨1, 5, extendPacket6 0x483⟩,
      ⟨2, 3, extendPacket6 0x2002⟩,
      ⟨2, 4, extendPacket6 0x2269⟩,
      ⟨3, 4, extendPacket6 0x224⟩,
      ⟨3, 5, extendPacket6 0x804⟩,
      ⟨4, 5, extendPacket6 0x348⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x11, extendPacket6 0x9, extendPacket6 0x5500⟩,
      ⟨extendPacket6 0x60, extendPacket6 0x18, extendPacket6 0x330⟩,
      ⟨extendPacket6 0xf0, extendPacket6 0x28, extendPacket6 0xa14⟩,
      ⟨extendPacket6 0x90, extendPacket6 0x30, extendPacket6 0x924⟩,
      ⟨extendPacket6 0x51, extendPacket6 0x19, extendPacket6 0x4411⟩,
      ⟨extendPacket6 0xc1, extendPacket6 0x29, extendPacket6 0x1111⟩], [
      ⟨0, 4, extendPacket6 0x4447⟩,
      ⟨0, 5, extendPacket6 0x1001⟩,
      ⟨3, 4, extendPacket6 0x123⟩,
      ⟨3, 5, extendPacket6 0x804⟩,
      ⟨4, 5, extendPacket6 0xa6f⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x31, extendPacket6 0x1, extendPacket6 0x4141⟩,
      ⟨extendPacket6 0x6c, extendPacket6 0x2, extendPacket6 0x4c8⟩,
      ⟨extendPacket6 0x2c, extendPacket6 0x12, extendPacket6 0x780⟩,
      ⟨extendPacket6 0x8d, extendPacket6 0x23, extendPacket6 0x4209⟩], [
      ⟨0, 1, extendPacket6 0x416f⟩,
      ⟨0, 4, extendPacket6 0x70c⟩,
      ⟨0, 5, extendPacket6 0x452b⟩,
      ⟨1, 4, extendPacket6 0xc7⟩,
      ⟨1, 5, extendPacket6 0x40b⟩,
      ⟨4, 5, extendPacket6 0x348⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x3e, extendPacket6 0x6, extendPacket6 0x208a⟩,
      ⟨extendPacket6 0xf, extendPacket6 0x7, extendPacket6 0x483⟩,
      ⟨extendPacket6 0x1d, extendPacket6 0x13, extendPacket6 0x4209⟩,
      ⟨extendPacket6 0x82, extendPacket6 0x24, extendPacket6 0x6600⟩], [
      ⟨0, 1, extendPacket6 0x45ec⟩,
      ⟨0, 2, extendPacket6 0x416f⟩,
      ⟨0, 4, extendPacket6 0x434b⟩,
      ⟨0, 5, extendPacket6 0x4408⟩,
      ⟨1, 2, extendPacket6 0x204d⟩,
      ⟨1, 4, extendPacket6 0x348⟩,
      ⟨2, 4, extendPacket6 0x348⟩,
      ⟨2, 5, extendPacket6 0x2121⟩,
      ⟨4, 5, extendPacket6 0x348⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_238
