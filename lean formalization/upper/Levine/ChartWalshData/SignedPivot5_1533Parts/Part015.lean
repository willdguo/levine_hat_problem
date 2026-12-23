import Levine.ChartWalshData.SignedPivot5_1533Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_1533

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 1533 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x91009100610151, 0x1f601f601b401f6, 0x12a012a0048000a], 6, ![
    ⟨extendPacket0 0x1fa01fa0092007a, extendPacket0 0x66a266a2644218a2⟩,
    ⟨extendPacket0 0x39003901f80031, extendPacket0 0x2a812a8100c45501⟩,
    ⟨extendPacket0 0x2c002c00310024, extendPacket0 0x7a807a855017828⟩,
    ⟨extendPacket0 0x68006801040110, extendPacket0 0x7ec07ec004587c24⟩,
    ⟨extendPacket0 0x90009000e80140, extendPacket0 0x22402247ce07d30⟩,
    ⟨extendPacket0 0x1480148018001e0, extendPacket0 0x2b002b07e007f40⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1c301c30092004b, extendPacket0 0x3000300010003, extendPacket0 0x4803480324424803⟩,
      ⟨extendPacket0 0x2c002c01c90024, extendPacket0 0x4000400060004, extendPacket0 0x780078044447800⟩,
      ⟨extendPacket0 0x1ef01ef0196006f, extendPacket0 0x7000700090007, extendPacket0 0x303030360183003⟩,
      ⟨extendPacket0 0x680068006e004b, extendPacket0 0x80008000b0003, extendPacket0 0x4c804c80001e0000⟩], [
      ⟨0, 1, extendPacket0 0x4a5c4a5c4287585c⟩,
      ⟨0, 2, extendPacket0 0x5420542506c2802⟩,
      ⟨0, 3, extendPacket0 0x4408440824670000⟩,
      ⟨0, 4, extendPacket0 0x12850000⟩,
      ⟨1, 2, extendPacket0 0x1d301d3006e6001⟩,
      ⟨1, 3, extendPacket0 0x89a089a065d0000⟩,
      ⟨2, 3, extendPacket0 0x44660000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1533
