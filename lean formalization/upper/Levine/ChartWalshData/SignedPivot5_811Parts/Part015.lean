import Levine.ChartWalshData.SignedPivot5_811Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_811

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 811 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x61006101f101f1, 0x1b401b401b40192, 0xaa00aa00aa01b4], 6, ![
    ⟨extendPacket0 0x92009200920008, extendPacket0 0x6c226c226c227f80⟩,
    ⟨extendPacket0 0x110011000790151, extendPacket0 0x640464042b813011⟩,
    ⟨extendPacket0 0x1b101b1011001b2, extendPacket0 0x3b013b0164040832⟩,
    ⟨extendPacket0 0x6c006c006c0064, extendPacket0 0x6a806a806a87928⟩,
    ⟨extendPacket0 0xe000e001280110, extendPacket0 0xb100b101b906404⟩,
    ⟨extendPacket0 0x188018801880180, extendPacket0 0x11c011c011c06e40⟩], [
    ⟨16, [
      ⟨extendPacket0 0x33003300150008, extendPacket0 0x70007000a0001, extendPacket0 0x1221122109097800⟩,
      ⟨extendPacket0 0x1ee01ee00870041, extendPacket0 0xb000b000b0012, extendPacket0 0x6060606410a5005⟩,
      ⟨extendPacket0 0x1c301c301c30049, extendPacket0 0x15001500130013, extendPacket0 0x4422442248032805⟩,
      ⟨extendPacket0 0x41004100150008, extendPacket0 0x160016000a0001, extendPacket0 0x5005500500000000⟩], [
      ⟨0, 1, extendPacket0 0x4006400601515c4b⟩,
      ⟨0, 2, extendPacket0 0x106b106b00000000⟩,
      ⟨0, 3, extendPacket0 0x813081340df0000⟩,
      ⟨0, 4, extendPacket0 0x2a002a68cb4806⟩,
      ⟨1, 2, extendPacket0 0x40e040e00000000⟩,
      ⟨1, 3, extendPacket0 0x424042408130000⟩,
      ⟨1, 4, extendPacket0 0x40e040e20073480⟩,
      ⟨2, 3, extendPacket0 0xa200a2000000000⟩,
      ⟨2, 4, extendPacket0 0x1041104100000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_811
