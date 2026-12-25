import Levine.ChartWalshData.SignedPivot4_3984Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_3984

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3984 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x43004300a200a2, 0x180018001c0018], 6, ![
    ⟨extendPacket0 0xf900f900b900b9, extendPacket0 0x7581758172817281⟩,
    ⟨extendPacket0 0x3c003c00ec00a4, extendPacket0 0x788078858b82038⟩,
    ⟨extendPacket0 0x80008000580058, extendPacket0 0x5824582478947894⟩,
    ⟨extendPacket0 0x98009800220022, extendPacket0 0x27b027b066026602⟩,
    ⟨extendPacket0 0x62006200400040, extendPacket0 0x6102610207000700⟩,
    ⟨extendPacket0 0xa000a000a000a0, extendPacket0 0x5840584058405840⟩], [
    ⟨16, [
      ⟨extendPacket0 0xe100e100e1001d, extendPacket0 0xd000d00050003, extendPacket0 0xa140a140a145280⟩,
      ⟨extendPacket0 0x9b009b000d0022, extendPacket0 0x11001100070008, extendPacket0 0x483048312216600⟩,
      ⟨extendPacket0 0x1b001b0077007a, extendPacket0 0x150015000b000c, extendPacket0 0x8a208a200331e00⟩,
      ⟨extendPacket0 0x30003007a0018, extendPacket0 0x190019000c0014, extendPacket0 0x33003318062a80⟩,
      ⟨extendPacket0 0x7a007a00e1001d, extendPacket0 0x1c001c00050003, extendPacket0 0x606060600000000⟩], [
      ⟨0, 1, extendPacket0 0x231023107b567094⟩,
      ⟨0, 2, extendPacket0 0x4b404b4031f33d0⟩,
      ⟨0, 3, extendPacket0 0x42d042d508f5500⟩,
      ⟨0, 4, extendPacket0 0x115e115e00000684⟩,
      ⟨1, 2, extendPacket0 0x20330000⟩,
      ⟨1, 3, extendPacket0 0x48a62310⟩,
      ⟨1, 4, extendPacket0 0x2310231000002013⟩,
      ⟨2, 3, extendPacket0 0x8700870031f0e59⟩,
      ⟨2, 4, extendPacket0 0x1835183500000858⟩,
      ⟨3, 4, extendPacket0 0x34003400000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3c003c00150005, extendPacket0 0x2000200130017, extendPacket0 0x78007802d002121⟩,
      ⟨extendPacket0 0x7900790018007f, extendPacket0 0x500050014001b, extendPacket0 0x2d002d002d002121⟩,
      ⟨extendPacket0 0x18001800150005, extendPacket0 0xc000c00130017, extendPacket0 0x2a802a8000000000⟩], [
      ⟨0, 1, extendPacket0 0x502050228c60386⟩,
      ⟨0, 2, extendPacket0 0xd720d72208a0303⟩,
      ⟨0, 3, extendPacket0 0x3062306200000601⟩,
      ⟨0, 4, extendPacket0 0x502260e⟩,
      ⟨1, 2, extendPacket0 0x281028108c120a2⟩,
      ⟨1, 3, extendPacket0 0x281028106012324⟩,
      ⟨1, 4, extendPacket0 0x3030000⟩,
      ⟨2, 3, extendPacket0 0x1801180106010000⟩,
      ⟨2, 4, extendPacket0 0x3030303⟩,
      ⟨3, 4, extendPacket0 0x230c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3984
