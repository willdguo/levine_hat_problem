import Levine.ChartWalshData.SignedPivot4_803Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_803

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 803 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0xb300b300340034, 0xfc00fc007b0068], 3, ![
    ⟨extendPacket0 0x3000300030001, extendPacket0 0x3333333333335555⟩,
    ⟨extendPacket0 0xc000c00090002, extendPacket0 0x7f807f82ad56666⟩,
    ⟨extendPacket0 0x15001500150014, extendPacket0 0x2d292d292d29787c⟩], [
    ⟨16, [
      ⟨extendPacket0 0xf000f00030016, extendPacket0 0x3000300010006, extendPacket0 0x2442244222220a0a⟩,
      ⟨extendPacket0 0x160016000a0017, extendPacket0 0x5000500030007, extendPacket0 0x1e001e0008a20a0a⟩,
      ⟨extendPacket0 0x19001900150016, extendPacket0 0x6000600040006, extendPacket0 0x2a802a802d000000⟩,
      ⟨extendPacket0 0x1a001a001c0016, extendPacket0 0x7000700060006, extendPacket0 0x10c210c207800000⟩], [
      ⟨0, 1, extendPacket0 0x52805280268b621a⟩,
      ⟨0, 2, extendPacket0 0x280228024a816c0a⟩,
      ⟨1, 2, extendPacket0 0xc440c443da34491⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3000300160003, extendPacket0 0x1000100050003, extendPacket0 0x21212121140a2121⟩,
      ⟨extendPacket0 0x150015001f0015, extendPacket0 0x4000400070005, extendPacket0 0x21212121140a2121⟩], [
      ⟨0, 1, extendPacket0 0x68286828190b211d⟩,
      ⟨0, 2, extendPacket0 0x215921594a812785⟩,
      ⟨1, 2, extendPacket0 0x30343034070b2435⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_803
