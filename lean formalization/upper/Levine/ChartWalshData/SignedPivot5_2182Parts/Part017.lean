import Levine.ChartWalshData.SignedPivot5_2182Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot5_2182

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 2182 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0x1f601f601f601b6008600a100a30033, 0x5600f500b5], 3, ![
    ⟨extendPacket0 0x10001000100010001000600070007, extendPacket0 0x555555555555555555551e1e4b4b4b4b⟩,
    ⟨extendPacket0 0x600060006000800f5002100080083, extendPacket0 0x1e1e1e1e1e1e7f80387955057f802713⟩,
    ⟨extendPacket0 0x800080008001200ba004200130100, extendPacket0 0x7f807f807f8066620d92674633376600⟩], [
    ⟨16, [
      ⟨extendPacket0 0x700070007000800010027000f0007, extendPacket0 0x30003000300020001000300030001, extendPacket0 0x414141414141780014410a0a24424848⟩,
      ⟨extendPacket0 0xe000e000e001300f5004200140084, extendPacket0 0x60006000600050002000400050003, extendPacket0 0x410a410a410a30033048424260604848⟩,
      ⟨extendPacket0 0xf000f000f001b004f0044001b0007, extendPacket0 0x70007000700070006000500060001, extendPacket0 0x4b004b004b48032409484844220000⟩], [
      ⟨0, 1, extendPacket0 0x7aa07aa07aa7e0110d12b0c77570ecc⟩,
      ⟨0, 2, extendPacket0 0x474d474d474d168806595bce7fe21695⟩,
      ⟨1, 2, extendPacket0 0x544054405446c1e665810ae6f234209⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2182
