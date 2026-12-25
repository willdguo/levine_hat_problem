import Levine.ChartWalshData.SignedPivot5_3601Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_3601

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3601 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 9 0 [0xd2, 0x1e9], 7, ![
    ⟨extendPacket0 0x74, extendPacket0 0x7b28⟩,
    ⟨extendPacket0 0x171, extendPacket0 0xe01⟩,
    ⟨extendPacket0 0x62, extendPacket0 0x6522⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x604⟩,
    ⟨extendPacket0 0x150, extendPacket0 0x5b10⟩,
    ⟨extendPacket0 0x120, extendPacket0 0x5840⟩,
    ⟨extendPacket0 0x1c8, extendPacket0 0x2180⟩], [
    ⟨16, [
      ⟨extendPacket0 0x16, extendPacket0 0x5, extendPacket0 0x1e00⟩,
      ⟨extendPacket0 0x21, extendPacket0 0x12, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x37, extendPacket0 0x17, extendPacket0 0x4b00⟩], [
      ⟨0, 1, extendPacket0 0x1db6⟩,
      ⟨0, 2, extendPacket0 0x5385⟩,
      ⟨0, 4, extendPacket0 0x1801⟩,
      ⟨1, 2, extendPacket0 0x630⟩,
      ⟨1, 4, extendPacket0 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x25, extendPacket0 0x23, extendPacket0 0x2121⟩,
      ⟨extendPacket0 0x33, extendPacket0 0x26, extendPacket0 0x2121⟩], [
      ⟨0, 1, extendPacket0 0x407⟩,
      ⟨0, 2, extendPacket0 0x2720⟩,
      ⟨1, 2, extendPacket0 0x21d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3601
