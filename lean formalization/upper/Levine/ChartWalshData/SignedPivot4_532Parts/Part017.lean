import Levine.ChartWalshData.SignedPivot4_532Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot4_532

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 532 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x77001200f10023, 0x5900f90012005d], 3, ![
    ⟨extendPacket0 0x17001700040007, extendPacket0 0x4b4f4b4f78784b4b⟩,
    ⟨extendPacket0 0xe800e800cc00cf, extendPacket0 0x6ba06ba013e820db⟩,
    ⟨extendPacket0 0xdd00de00db00db, extendPacket0 0x46b9758a58a758a7⟩], [
    ⟨16, [
      ⟨extendPacket0 0xe800e800170014, extendPacket0 0x2000200060006, extendPacket0 0x4b004b0003033030⟩,
      ⟨extendPacket0 0x35003600130013, extendPacket0 0x6000600070007, extendPacket0 0x2d001e0003033030⟩,
      ⟨extendPacket0 0x22002100170014, extendPacket0 0x7000700060006, extendPacket0 0x6600550000000000⟩], [
      ⟨0, 1, extendPacket0 0x2208059857822896⟩,
      ⟨0, 2, extendPacket0 0x55005ca0158b34e2⟩,
      ⟨1, 2, extendPacket0 0xa0a034850180942⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x17001700040007, extendPacket0 0x1000100010001, extendPacket0 0x4b0a4128284b00⟩,
      ⟨extendPacket0 0xff00c900cc00c8, extendPacket0 0x3000500020003, extendPacket0 0x4b0a4102a84b00⟩,
      ⟨extendPacket0 0x17001700c80007, extendPacket0 0x1000100030001, extendPacket0 0x2a800000⟩], [
      ⟨0, 1, extendPacket0 0x12735098220853a6⟩,
      ⟨0, 2, extendPacket0 0x2a2048e101a8208a⟩,
      ⟨1, 2, extendPacket0 0xa0a42090c380a0a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_532
