import Levine.ChartWalshData.SignedPivot4_1888Parts.Part036

namespace Levine.ChartWalshPrice.SignedPivot4_1888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 2 0

def packet5 : Section.Packet :=
  ⟨2, masks 8 2 [0xf1003100d400d4, 0xe400e400680039], 3, ![
    ⟨extendPacket5 0x2000200010002, extendPacket5 0x6666666655556666⟩,
    ⟨extendPacket5 0x11001100140015, extendPacket5 0x55515551787c2d29⟩,
    ⟨extendPacket5 0x25002500280021, extendPacket5 0x2d5d2d5d7ff05525⟩], [
    ⟨16, [
      ⟨extendPacket5 0x2000200010015, extendPacket5 0x1000100010002, extendPacket5 0x6060606014410909⟩,
      ⟨extendPacket5 0x11001100140017, extendPacket5 0x2000200020003, extendPacket5 0x4141414118600909⟩,
      ⟨extendPacket5 0x13001300150015, extendPacket5 0x3000300030002, extendPacket5 0x212121210c210000⟩], [
      ⟨0, 1, extendPacket5 0x412841285d435829⟩,
      ⟨0, 2, extendPacket5 0x50415041402e21a8⟩,
      ⟨1, 2, extendPacket5 0x6060606041056032⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x25002500280002, extendPacket5 0x4000400040001, extendPacket5 0x909090907806006⟩,
      ⟨extendPacket5 0x270027003c0021, extendPacket5 0x5000500060004, extendPacket5 0x303030307805005⟩,
      ⟨extendPacket5 0x36003600280023, extendPacket5 0x7000700040005, extendPacket5 0xa0a0a0a00003003⟩], [
      ⟨0, 1, extendPacket5 0x23ca23ca44a250a1⟩,
      ⟨0, 2, extendPacket5 0x58c958c9402e503e⟩,
      ⟨1, 2, extendPacket5 0x68e868e843876032⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1888
