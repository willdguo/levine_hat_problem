import Levine.ChartWalshData.SignedPivot4_697Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot4_697

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0xd600f200a10071, 0xaa00a900f20022], 3, ![
    ⟨extendPacket1 0x1000400fc0004, extendPacket1 0x5555787856bc7878⟩,
    ⟨extendPacket1 0x14001200ba00cd, extendPacket1 0x787c6662498203bd⟩,
    ⟨extendPacket1 0x26002300d300d8, extendPacket1 0x1e4e336362272e94⟩], [
    ⟨16, [
      ⟨extendPacket1 0x1001200460004, extendPacket1 0x1000200030001, extendPacket1 0x55004422140a5050⟩,
      ⟨extendPacket1 0x140023002f0011, extendPacket1 0x2000400050007, extendPacket1 0x50281122140a5050⟩,
      ⟨extendPacket1 0x15003100460004, extendPacket1 0x3000600030001, extendPacket1 0x528550000000000⟩], [
      ⟨0, 1, extendPacket1 0x5160102736485c40⟩,
      ⟨0, 2, extendPacket1 0x60c844a61cc8504b⟩,
      ⟨1, 2, extendPacket1 0x44c1051e0282181a⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x26000400fc00cd, extendPacket1 0x4000100010002, extendPacket1 0x1e002828422402a8⟩,
      ⟨extendPacket1 0x27003500d300dc, extendPacket1 0x5000700040005, extendPacket1 0x4b002828422402a8⟩,
      ⟨extendPacket1 0x32000400fc00cd, extendPacket1 0x6000100010002, extendPacket1 0x4422000000000000⟩,
      ⟨extendPacket1 0x33000400fc00cd, extendPacket1 0x7000100010002, extendPacket1 0x1122000000000000⟩], [
      ⟨0, 1, extendPacket1 0x59e818af42270ebc⟩,
      ⟨0, 2, extendPacket1 0x624a4c2e02e60035⟩,
      ⟨1, 2, extendPacket1 0x44c1701046a41a98⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_697
