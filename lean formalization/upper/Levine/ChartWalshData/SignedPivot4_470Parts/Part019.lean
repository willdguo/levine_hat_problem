import Levine.ChartWalshData.SignedPivot4_470Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot4_470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0x2d002d002d002d001d00a300c500e3, 0x1800000058], 3, ![
    ⟨extendPacket1 0x20002000200020002000300020003, extendPacket1 0x66666666666666666666333366663333⟩,
    ⟨extendPacket1 0x50005000500050005001800050018, extendPacket1 0x2d2d2d2d2d2d2d2d2d2d7f842d2d7f84⟩,
    ⟨extendPacket1 0x90009000900090009002100080021, extendPacket1 0x2ad52ad52ad52ad52ad555657f805565⟩], [
    ⟨16, [
      ⟨extendPacket1 0x20002000200020009001b0005001b, extendPacket1 0x10001000100010004000300020003, extendPacket1 0x660066006600660028054c802d004c80⟩,
      ⟨extendPacket1 0x7000700070007000b0021000a0022, extendPacket1 0x30003000300030005000400050005, extendPacket1 0x4b004b004b004b004803550019806600⟩,
      ⟨extendPacket1 0x9000900090009000e003a000f0039, extendPacket1 0x40004000400040007000700070006, extendPacket1 0x2a802a802a802a806006198034802a80⟩,
      ⟨extendPacket1 0xc000c000c000c0009001b0005001b, extendPacket1 0x60006000600060004000300020003, extendPacket1 0x7800780078007800000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x47404740474047404287454517002be4⟩,
      ⟨0, 2, extendPacket1 0x3c083c083c083c083c08308428380384⟩,
      ⟨1, 2, extendPacket1 0xbc00bc00bc00bc036027c831ff04fb0⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x50005000500050002000300020018, extendPacket1 0x20002000200020001000100010002, extendPacket1 0x2d002d002d002d006006330066005500⟩,
      ⟨extendPacket1 0xb000b000b000b0005001800080021, extendPacket1 0x50005000500050002000200040004, extendPacket1 0x4c804c804c804c802805198066005500⟩,
      ⟨extendPacket1 0xe000e000e000e0007003900020018, extendPacket1 0x70007000700070003000600010002, extendPacket1 0x618061806180618048032a8000000000⟩], [
      ⟨0, 1, extendPacket1 0x47404740474047404287236c23801468⟩,
      ⟨0, 2, extendPacket1 0x3c083c083c083c083c08308447383480⟩,
      ⟨1, 2, extendPacket1 0xbc00bc00bc00bc036021aaa2232652a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_470
