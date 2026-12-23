import Levine.ChartWalshData.SignedPivot5_2474Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_2474

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2474 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 9 1 [0x1e400b4, 0xf901a9], 7, ![
    ⟨extendPacket0 0x7a0172, extendPacket0 0x18823f02⟩,
    ⟨extendPacket0 0x1390031, extendPacket0 0x72815501⟩,
    ⟨extendPacket0 0xd801d0, extendPacket0 0x5a847d04⟩,
    ⟨extendPacket0 0x4c0184, extendPacket0 0x6c80448⟩,
    ⟨extendPacket0 0xa000e0, extendPacket0 0x24602550⟩,
    ⟨extendPacket0 0xc000a0, extendPacket0 0x25002460⟩,
    ⟨extendPacket0 0x1e80108, extendPacket0 0x2d02780⟩], [
    ⟨16, [
      ⟨extendPacket0 0x4c0016, extendPacket0 0x80019, extendPacket0 0x4c80618⟩,
      ⟨extendPacket0 0x201c6, extendPacket0 0x15001d, extendPacket0 0x6060001e⟩,
      ⟨extendPacket0 0x1d50002, extendPacket0 0x1a0025, extendPacket0 0x50280606⟩,
      ⟨extendPacket0 0x180016, extendPacket0 0x240019, extendPacket0 0x34800000⟩], [
      ⟨0, 1, extendPacket0 0x71bc640c⟩,
      ⟨0, 2, extendPacket0 0x10984310⟩,
      ⟨0, 3, extendPacket0 0x180107d2⟩,
      ⟨0, 4, extendPacket0 0x10e007aa⟩,
      ⟨0, 5, extendPacket0 0x109807d2⟩,
      ⟨1, 2, extendPacket0 0x409a0000⟩,
      ⟨1, 3, extendPacket0 0x640c0550⟩,
      ⟨1, 4, extendPacket0 0x21be20ce⟩,
      ⟨1, 5, extendPacket0 0x24960000⟩,
      ⟨2, 3, extendPacket0 0xdb104bf⟩,
      ⟨2, 4, extendPacket0 0x780197⟩,
      ⟨2, 5, extendPacket0 0x197⟩,
      ⟨3, 4, extendPacket0 0x780000⟩,
      ⟨3, 5, extendPacket0 0x24960000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2474
