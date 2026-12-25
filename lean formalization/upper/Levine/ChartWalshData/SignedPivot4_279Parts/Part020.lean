import Levine.ChartWalshData.SignedPivot4_279Parts.Part019

namespace Levine.ChartWalshPrice.SignedPivot4_279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x35003500e20061, 0x59005900590012], 3, ![
    ⟨extendPacket1 0x2000200040004, extendPacket1 0x6666666678787878⟩,
    ⟨extendPacket1 0x24002400220021, extendPacket1 0x7868786866765545⟩,
    ⟨extendPacket1 0x45004500430041, extendPacket1 0x2e6d2e6d30735615⟩], [
    ⟨16, [
      ⟨extendPacket1 0x2000200220021, extendPacket1 0x1000100020002, extendPacket1 0x6006600606060505⟩,
      ⟨extendPacket1 0x24002400260025, extendPacket1 0x2000200030003, extendPacket1 0x7800780006060505⟩,
      ⟨extendPacket1 0x26002600220021, extendPacket1 0x3000300020002, extendPacket1 0x1806180600000000⟩], [
      ⟨0, 1, extendPacket1 0x78da78da17944594⟩,
      ⟨0, 2, extendPacket1 0x50d850d840164141⟩,
      ⟨1, 2, extendPacket1 0x40464046519840d8⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x45004500040004, extendPacket1 0x4000400010001, extendPacket1 0x2805280578007800⟩,
      ⟨extendPacket1 0x47004700610041, extendPacket1 0x5000500060004, extendPacket1 0x4803480350055005⟩,
      ⟨extendPacket1 0x61006100650045, extendPacket1 0x6000600070005, extendPacket1 0x5005500528052805⟩,
      ⟨extendPacket1 0x63006300040004, extendPacket1 0x7000700010001, extendPacket1 0x3003300300000000⟩], [
      ⟨0, 1, extendPacket1 0x78da78da68144697⟩,
      ⟨0, 2, extendPacket1 0x50d850d83c953dc2⟩,
      ⟨1, 2, extendPacket1 0x40464046519840d8⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_279
