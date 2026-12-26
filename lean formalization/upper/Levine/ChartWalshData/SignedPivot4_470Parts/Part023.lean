import Levine.ChartWalshData.SignedPivot4_470Parts.Part022

namespace Levine.ChartWalshPrice.SignedPivot4_470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0xd5007500a300c5, 0xf8005800b800b8], 3, ![
    ⟨extendPacket2 0x2000200030002, extendPacket2 0x6666666633336666⟩,
    ⟨extendPacket2 0x5000500180041, extendPacket2 0x2d2d2d2d7f845405⟩,
    ⟨extendPacket2 0x19001900290089, extendPacket2 0x2ad12ad12ae51ad5⟩], [
    ⟨16, [
      ⟨extendPacket2 0x50005001b0089, extendPacket2 0x2000200030004, extendPacket2 0x2d002d004c800891⟩,
      ⟨extendPacket2 0x1b001b002a008b, extendPacket2 0x5000500050005, extendPacket2 0x4c804c8019800891⟩,
      ⟨extendPacket2 0x1e001e00310089, extendPacket2 0x7000700060004, extendPacket2 0x6180618055000000⟩], [
      ⟨0, 1, extendPacket2 0x474047407545015d⟩,
      ⟨0, 2, extendPacket2 0x3c083c0834040c9c⟩,
      ⟨1, 2, extendPacket2 0xbc00bc07c83046c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_470
