import Levine.ChartWalshData.SignedPivot4_203Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot4_203

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 8 2 [0x2700b300730077, 0x98009c006c001b], 6, ![
    ⟨extendPacket4 0xb100b100f100f1, extendPacket4 0x3141314130213021⟩,
    ⟨extendPacket4 0xf200e400ec0092, extendPacket4 0x3121d0862880262⟩,
    ⟨extendPacket4 0x90005a009200d8, extendPacket4 0x6404188202621ae4⟩,
    ⟨extendPacket4 0x64009000d80024, extendPacket4 0x790864041ae47868⟩,
    ⟨extendPacket4 0x40004000600060, extendPacket4 0x160016001700170⟩,
    ⟨extendPacket4 0x8800a800800080, extendPacket4 0x1b801b9064006400⟩], [
    ⟨16, [
      ⟨extendPacket4 0x21002e001d0029, extendPacket4 0x5000e00030005, extendPacket4 0x5005410a42092805⟩,
      ⟨extendPacket4 0xd5001500290024, extendPacket4 0x9001300090008, extendPacket4 0x484809090a412828⟩,
      ⟨extendPacket4 0x6003b0034000d, extendPacket4 0xe001d000a000d, extendPacket4 0x180648034848002d⟩,
      ⟨extendPacket4 0x22002e001d0029, extendPacket4 0x16000e00030005, extendPacket4 0x66000000000000⟩,
      ⟨extendPacket4 0x5002e001d0029, extendPacket4 0x1d000e00030005, extendPacket4 0x2d000000000000⟩], [
      ⟨0, 1, extendPacket4 0x10e82d4b443f0000⟩,
      ⟨0, 2, extendPacket4 0x6060092300002c3a⟩,
      ⟨0, 3, extendPacket4 0x786145312c5b2409⟩,
      ⟨0, 4, extendPacket4 0x61000000000000⟩,
      ⟨1, 2, extendPacket4 0x81a00610000⟩,
      ⟨1, 3, extendPacket4 0x923681b6a0b0000⟩,
      ⟨1, 4, extendPacket4 0x1ab0d4e00000000⟩,
      ⟨2, 3, extendPacket4 0x688900000000080c⟩,
      ⟨2, 4, extendPacket4 0x81a00000000⟩,
      ⟨3, 4, extendPacket4 0x1ab440800000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x27000f00030003, extendPacket4 0xb000700150013, extendPacket4 0x303144121120303⟩,
      ⟨extendPacket4 0x30021001e0027, extendPacket4 0x1300090016001b, extendPacket4 0x303144121120303⟩], [
      ⟨0, 1, extendPacket4 0x386526300000⟩,
      ⟨0, 2, extendPacket4 0x1959020e0000⟩,
      ⟨0, 3, extendPacket4 0x61114300000061⟩,
      ⟨0, 4, extendPacket4 0x108900000110106c⟩,
      ⟨1, 2, extendPacket4 0x53500370000⟩,
      ⟨1, 3, extendPacket4 0x282253000000206⟩,
      ⟨1, 4, extendPacket4 0x282000001100000⟩,
      ⟨2, 4, extendPacket4 0x1801⟩,
      ⟨3, 4, extendPacket4 0x1143000000000923⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_203
