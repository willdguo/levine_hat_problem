import Levine.ChartWalshData.SignedPivot4_1121Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot4_1121

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1121 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0xf100f100f100c50077002100b400f5, 0x8e008e008e00ba0038003e009b00ba], 3, ![
    ⟨extendPacket0 0x60006000600050003000600030005, extendPacket0 0x1e1e1e1e1e1e2d2d33331e1e33332d2d⟩,
    ⟨extendPacket0 0x1100110011000a0077000a0015000a, extendPacket0 0x55515551555119e64e3f19e62d2919e6⟩,
    ⟨extendPacket0 0x21002100210012005e001200240013, extendPacket0 0x550555055505666264ba666278283337⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1100110011000a0003001400150016, extendPacket0 0x20002000200020001000500020005, extendPacket0 0x14411441144118603003780028280618⟩,
      ⟨extendPacket0 0x17001700170017002900180024001c, extendPacket0 0x30003000300050006000600040007, extendPacket0 0x48484848484848482805780028280618⟩,
      ⟨extendPacket0 0x2100210021001d002a001400150016, extendPacket0 0x40004000400070007000500020005, extendPacket0 0x55005500550050281806000000000000⟩,
      ⟨extendPacket0 0x2700270027000a0003001400150016, extendPacket0 0x50005000500020001000500020005, extendPacket0 0x9090909090900000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x58ed58ed58ed5a08189f3a437048553d⟩,
      ⟨0, 2, extendPacket0 0x19f819f819f81964321f60c725481964⟩,
      ⟨1, 2, extendPacket0 0x441744174417514423506217192e0b3d⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1121
