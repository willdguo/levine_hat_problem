import Levine.ChartWalshData.SignedPivot4_984Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot4_984

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 8 2 [0xb200b200f200b1, 0xac00ac001c00ac], 3, ![
    ⟨extendPacket4 0x1000100010002, extendPacket4 0x5555555555556666⟩,
    ⟨extendPacket4 0x12001200160011, extendPacket4 0x666266621e1a5551⟩,
    ⟨extendPacket4 0x26002600220025, extendPacket4 0x1e4e1e4e66362d7d⟩], [
    ⟨16, [
      ⟨extendPacket4 0x1000100010002, extendPacket4 0x1000100010001, extendPacket4 0x4444444414144444⟩,
      ⟨extendPacket4 0x12001200160011, extendPacket4 0x2000200020002, extendPacket4 0x4242424212124141⟩,
      ⟨extendPacket4 0x26002600220025, extendPacket4 0x4000400040004, extendPacket4 0x606060606060505⟩], [
      ⟨0, 1, extendPacket4 0x4006400610064005⟩,
      ⟨0, 2, extendPacket4 0x4446444614164445⟩,
      ⟨1, 2, extendPacket4 0x42d642d612d643c5⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x13001300170013, extendPacket4 0x3000300030003, extendPacket4 0x303030303030303⟩,
      ⟨extendPacket4 0x27002700230027, extendPacket4 0x5000500050005, extendPacket4 0x303030303030303⟩], [
      ⟨0, 1, extendPacket4 0x34d034d2395025e⟩,
      ⟨0, 2, extendPacket4 0x63c163c1131952d2⟩,
      ⟨1, 2, extendPacket4 0x42d642d612d643c5⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_984
