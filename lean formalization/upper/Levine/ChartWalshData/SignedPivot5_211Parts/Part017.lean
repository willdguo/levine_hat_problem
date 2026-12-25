import Levine.ChartWalshData.SignedPivot5_211Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot5_211

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 211 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0x7c007c007c007c0134003c014601f2, 0xfa00b5], 3, ![
    ⟨extendPacket0 0x100010001000100010173000101a2, extendPacket0 0x555555555555555555552b6755557b56⟩,
    ⟨extendPacket0 0x103010301030103010600270088013a, extendPacket0 0x2b332b332b332b33061e4b5b7aa001f2⟩,
    ⟨extendPacket0 0xf900f900f900f9004801cf01f001d0, extendPacket0 0x2fa12fa12fa12fa17fc029ab1d741d64⟩], [
    ⟨8, [
      ⟨extendPacket0 0x10001000100010107002700880072, extendPacket0 0x10001000100010003000200020005, extendPacket0 0x5500550055005500420909092a806600⟩,
      ⟨extendPacket0 0x102010201020102004801cf00890148, extendPacket0 0x30003000300030004000400030007, extendPacket0 0x4444444444444444660009092a806600⟩,
      ⟨extendPacket0 0x1fb01fb01fb01fb014f002700880072, extendPacket0 0x70007000700070007000200020005, extendPacket0 0x11441144114411442409000000000000⟩], [
      ⟨0, 1, extendPacket0 0x5a085a085a085a0846a01ca832c06328⟩,
      ⟨0, 2, extendPacket0 0x1a5e1a5e1a5e1a5e60015a08588a01ab⟩,
      ⟨1, 2, extendPacket0 0x45544554455445542208032950430502⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_211
