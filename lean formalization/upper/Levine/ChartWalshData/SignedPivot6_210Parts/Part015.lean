import Levine.ChartWalshData.SignedPivot6_210Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot6_210

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 6 210 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 10 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 10 1 [0x36103f1, 0x3c203c2, 0x35402e4], 7, ![
    ⟨extendPacket0 0x3080288, extendPacket0 0x62806880⟩,
    ⟨extendPacket0 0x1b000d1, extendPacket0 0xa145611⟩,
    ⟨extendPacket0 0xd101b0, extendPacket0 0x56110a14⟩,
    ⟨extendPacket0 0x7201d2, extendPacket0 0x66326c22⟩,
    ⟨extendPacket0 0x3e40240, extendPacket0 0x66281440⟩,
    ⟨extendPacket0 0x24003c4, extendPacket0 0x14406638⟩,
    ⟨extendPacket0 0x3000280, extendPacket0 0x1d001700⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1b00103, extendPacket0 0x2000a, extendPacket0 0xa142222⟩,
      ⟨extendPacket0 0x3d0062, extendPacket0 0x15000c, extendPacket0 0x40a12222⟩,
      ⟨extendPacket0 0x18d0103, extendPacket0 0x17000a, extendPacket0 0x2d0000⟩,
      ⟨extendPacket0 0x9e0103, extendPacket0 0x19000a, extendPacket0 0x40920000⟩,
      ⟨extendPacket0 0x2260103, extendPacket0 0x1a000a, extendPacket0 0xa0a0000⟩], [
      ⟨0, 1, extendPacket0 0x4204280c⟩,
      ⟨0, 2, extendPacket0 0x628e6001⟩,
      ⟨0, 3, extendPacket0 0x40b60000⟩,
      ⟨0, 4, extendPacket0 0x2a0000⟩,
      ⟨1, 2, extendPacket0 0x474f4b00⟩,
      ⟨1, 3, extendPacket0 0xc72002a⟩,
      ⟨1, 4, extendPacket0 0x9040000⟩,
      ⟨2, 3, extendPacket0 0x20a0002a⟩,
      ⟨2, 4, extendPacket0 0x2a0000⟩,
      ⟨3, 4, extendPacket0 0x2980000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_210
