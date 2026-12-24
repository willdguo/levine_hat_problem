import Levine.ChartWalshData.SignedPivot4_4650Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_4650

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 4650 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4650 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4650


namespace Levine.ChartWalshPrice.SignedPivot4_4650

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 4650 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4650


namespace Levine.ChartWalshPrice.SignedPivot4_4650

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4650


namespace Levine.ChartWalshPrice.SignedPivot4_4650

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0x14001400c20012], 7, ![
    ⟨extendPacket2 0xa100a1003100a1, extendPacket2 0x2411241154012411⟩,
    ⟨extendPacket2 0xe200e200f40024, extendPacket2 0x1922192207287938⟩,
    ⟨extendPacket2 0x48004800080048, extendPacket2 0x718071807f807180⟩,
    ⟨extendPacket2 0x80008000c00072, extendPacket2 0x700470047e046932⟩,
    ⟨extendPacket2 0x20002000200020, extendPacket2 0x140014001400140⟩,
    ⟨extendPacket2 0x40004000a20040, extendPacket2 0xe000e0017220e00⟩,
    ⟨extendPacket2 0xb400b400d00080, extendPacket2 0x92809287e107004⟩], [
    ⟨16, [
      ⟨extendPacket2 0x48004800080024, extendPacket2 0x4000400040002, extendPacket2 0x618061802a807800⟩,
      ⟨extendPacket2 0x21002100f10048, extendPacket2 0x9000900090004, extendPacket2 0x5005500528056180⟩,
      ⟨extendPacket2 0x2a002a000d0008, extendPacket2 0xe000e000f0024, extendPacket2 0x1806180602851980⟩,
      ⟨extendPacket2 0x3000300080024, extendPacket2 0x23002300040002, extendPacket2 0x3003300300000000⟩,
      ⟨extendPacket2 0x8000800080024, extendPacket2 0x24002400040002, extendPacket2 0x1980198000000000⟩], [
      ⟨0, 1, extendPacket2 0x7cb07cb06012744⟩,
      ⟨0, 2, extendPacket2 0x414e414e2c9f215e⟩,
      ⟨0, 3, extendPacket2 0x2085208500000000⟩,
      ⟨0, 5, extendPacket2 0x2085208500000000⟩,
      ⟨1, 2, extendPacket2 0x300330030e955a13⟩,
      ⟨1, 3, extendPacket2 0x1b461b4608940000⟩,
      ⟨1, 5, extendPacket2 0xc0b0c0b00001c87⟩,
      ⟨2, 3, extendPacket2 0x714d714d2a9e0000⟩,
      ⟨2, 5, extendPacket2 0x1ca01ca000001ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xe200e200050004, extendPacket2 0x20002000b0012, extendPacket2 0x1122112228285028⟩,
      ⟨extendPacket2 0xb000b0028002c, extendPacket2 0x7000700140026, extendPacket2 0xc120c122a8002a8⟩,
      ⟨extendPacket2 0xc200c2001c0028, extendPacket2 0x120012001e0034, extendPacket2 0x1860186002a85280⟩,
      ⟨extendPacket2 0x1000100050004, extendPacket2 0x190019000b0012, extendPacket2 0x550055000000000⟩], [
      ⟨0, 1, extendPacket2 0xc1a0c1a002a2744⟩,
      ⟨0, 2, extendPacket2 0x61006102800215e⟩,
      ⟨0, 3, extendPacket2 0x610061000000000⟩,
      ⟨0, 4, extendPacket2 0x7da07da0000061a⟩,
      ⟨1, 2, extendPacket2 0xa0a0a0a20be70bc⟩,
      ⟨1, 3, extendPacket2 0xbc00000⟩,
      ⟨1, 4, extendPacket2 0x1b6c1b6c002a10bd⟩,
      ⟨1, 5, extendPacket2 0x5629⟩,
      ⟨2, 3, extendPacket2 0x29ca0000⟩,
      ⟨2, 4, extendPacket2 0x2800108c⟩,
      ⟨3, 4, extendPacket2 0x1ca01ca00000000⟩,
      ⟨4, 5, extendPacket2 0x601⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4650
