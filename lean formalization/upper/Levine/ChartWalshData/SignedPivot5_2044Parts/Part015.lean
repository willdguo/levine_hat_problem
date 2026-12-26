import Levine.ChartWalshData.SignedPivot5_2044Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_2044

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2044 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x3f003f00740053], 3, ![
    ⟨extendPacket0 0x3000300010003, extendPacket0 0x3333333355553333⟩,
    ⟨extendPacket0 0x9000900830004, extendPacket0 0x2ad52ad535337878⟩,
    ⟨extendPacket0 0x11001101f40008, extendPacket0 0x55515551670c7f80⟩], [
    ⟨16, [
      ⟨extendPacket0 0x11001100010007, extendPacket0 0x4000400010003, extendPacket0 0x1111111100554803⟩,
      ⟨extendPacket0 0x1800180083000b, extendPacket0 0x6000600020005, extendPacket0 0x1980198000334c80⟩,
      ⟨extendPacket0 0x1b001b0082000f, extendPacket0 0x7000700030007, extendPacket0 0x891089100660483⟩], [
      ⟨0, 1, extendPacket0 0x58d858d821731e00⟩,
      ⟨0, 2, extendPacket0 0x204d204d2121182f⟩,
      ⟨1, 2, extendPacket0 0x2121212101c55ea5⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2044
