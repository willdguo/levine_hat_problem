import Levine.ChartWalshData.SignedPivot4_688Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot4_688

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 688 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x750075007500750063006100960094, 0x19001900190019009c009400fa00f8], 3, ![
    ⟨extendPacket0 0x20002000200020003000200010001, extendPacket0 0x66666666666666663333666655555555⟩,
    ⟨extendPacket0 0x11001100110011001400140012001c, extendPacket0 0x5551555155515551787c787c666207fc⟩,
    ⟨extendPacket0 0x240024002400240021002100260028, extendPacket0 0x7828782878287828550555051e4e7fd0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x130013001300130003000200260028, extendPacket0 0x30003000300030001000100040004, extendPacket0 0x2222222222222222330066000a0a2a80⟩,
      ⟨extendPacket0 0x240024002400240021002100270029, extendPacket0 0x40004000400040004000400050005, extendPacket0 0x2828282828282828550055000a0a2a80⟩,
      ⟨extendPacket0 0x260026002600260022002300260028, extendPacket0 0x50005000500050005000500040004, extendPacket0 0xa0a0a0a0a0a0a0a6600330000000000⟩], [
      ⟨0, 1, extendPacket0 0x720a720a720a720a5481140516881e00⟩,
      ⟨0, 2, extendPacket0 0x7a6b7a6b7a6b7a6b07c8471c6c0a2c8e⟩,
      ⟨1, 2, extendPacket0 0x42664266426642663003240654811405⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x2000200020002001700160012001c, extendPacket0 0x10001000100010003000300020002, extendPacket0 0x66006600660066000a0a0a0a66000780⟩,
      ⟨extendPacket0 0x35003500350035003600370013001d, extendPacket0 0x60006000600060007000700030003, extendPacket0 0x2d002d002d002d000a0a0a0a33005280⟩,
      ⟨extendPacket0 0x370037003700370017001600340034, extendPacket0 0x70007000700070003000300060006, extendPacket0 0x4b004b004b004b000000000078007800⟩,
      ⟨extendPacket0 0x20002000200020017001600350035, extendPacket0 0x10001000100010003000300070007, extendPacket0 0x2d002d00⟩], [
      ⟨0, 1, extendPacket0 0x27202720272027201485140516881e00⟩,
      ⟨0, 2, extendPacket0 0x2e512e512e512e51320e328e392079a4⟩,
      ⟨1, 2, extendPacket0 0x4266426642664266388b2c8e54811405⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_688
