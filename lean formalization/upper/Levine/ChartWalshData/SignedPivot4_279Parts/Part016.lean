import Levine.ChartWalshData.SignedPivot4_279Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot4_279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 279 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x120012001200120012003200210032, 0x34003400340034002d0024001200c4], 3, ![
    ⟨extendPacket0 0x10001000100010005000100040001, extendPacket0 0x55555555555555552d2d555578785555⟩,
    ⟨extendPacket0 0x800080008000800ed006f00080022, extendPacket0 0x7f807f807f807f8015bd379b7f806676⟩,
    ⟨extendPacket0 0x16001600160016003a000900120044, extendPacket0 0x1e1a1e1a1e1a1e1a19f22ad566627b38⟩], [
    ⟨16, [
      ⟨extendPacket0 0x160016001600160005000100160022, extendPacket0 0x40004000400040001000100050002, extendPacket0 0x18181818181818182828500518182222⟩,
      ⟨extendPacket0 0x17001700170017003a0009001a0023, extendPacket0 0x50005000500050004000400060003, extendPacket0 0x48034803480348031860280519802222⟩,
      ⟨extendPacket0 0x1e001e001e001e003f0008001e0022, extendPacket0 0x60006000600060005000500070002, extendPacket0 0x60186018601860183048780001980000⟩,
      ⟨extendPacket0 0x1f001f001f001f0005000100160022, extendPacket0 0x70007000700070001000100050002, extendPacket0 0x30033003300330030000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x740b740b740b740b1b0228253bba61a2⟩,
      ⟨0, 2, extendPacket0 0x4c804c804c804c8069695c042b014242⟩,
      ⟨1, 2, extendPacket0 0x441b441b441b441b2b01440528284141⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_279
