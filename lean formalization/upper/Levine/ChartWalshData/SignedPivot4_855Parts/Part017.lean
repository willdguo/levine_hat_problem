import Levine.ChartWalshData.SignedPivot4_855Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot4_855

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 855 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0xf00b500e100d6, 0x2a00d600e8], 3, ![
    ⟨extendPacket0 0x3000500060001, extendPacket0 0x33332d2d1e1e5555⟩,
    ⟨extendPacket0 0x5000a00080006, extendPacket0 0x2d2d19e67f801e1e⟩,
    ⟨extendPacket0 0x9001100120012, extendPacket0 0x2ad5555166626662⟩], [
    ⟨16, [
      ⟨extendPacket0 0x3000f000e0013, extendPacket0 0x1000300030005, extendPacket0 0x3300304861803030⟩,
      ⟨extendPacket0 0x5001400140014, extendPacket0 0x2000500050006, extendPacket0 0x2d00186078001818⟩,
      ⟨extendPacket0 0xa001b001a0015, extendPacket0 0x5000600060007, extendPacket0 0x198008a219802828⟩,
      ⟨extendPacket0 0xc001e000e0013, extendPacket0 0x6000700030005, extendPacket0 0x780208a00000000⟩], [
      ⟨0, 1, extendPacket0 0x2a804de23da31cfa⟩,
      ⟨0, 2, extendPacket0 0x128021e834800c92⟩,
      ⟨1, 2, extendPacket0 0xc80156875872471⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x6000500080006, extendPacket0 0x3000100020002, extendPacket0 0x1e00050561800a0a⟩,
      ⟨extendPacket0 0x9000a00120007, extendPacket0 0x4000200040003, extendPacket0 0x2a80114466000a0a⟩,
      ⟨extendPacket0 0xf0011001c0006, extendPacket0 0x7000400070002, extendPacket0 0x3480144107800000⟩], [
      ⟨0, 1, extendPacket0 0x2a80064423a30e68⟩,
      ⟨0, 2, extendPacket0 0x128005e134800c92⟩,
      ⟨1, 2, extendPacket0 0xc80156875870550⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_855
