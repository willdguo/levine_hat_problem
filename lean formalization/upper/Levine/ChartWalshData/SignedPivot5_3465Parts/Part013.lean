import Levine.ChartWalshData.SignedPivot5_3465Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot5_3465

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 9 1 [0x5500d6], 8, ![
    ⟨extendPacket3 0xa201b1, extendPacket3 0x60224101⟩,
    ⟨extendPacket3 0x1b10162, extendPacket3 0x41017502⟩,
    ⟨extendPacket3 0x880008, extendPacket3 0x79807f80⟩,
    ⟨extendPacket3 0x1800100, extendPacket3 0x14041204⟩,
    ⟨extendPacket3 0x3401f4, extendPacket3 0x78286d08⟩,
    ⟨extendPacket3 0x500190, extendPacket3 0x1301410⟩,
    ⟨extendPacket3 0x8001c0, extendPacket3 0x6001520⟩,
    ⟨extendPacket3 0x1a00120, extendPacket3 0x14401240⟩], [
    ⟨16, [
      ⟨extendPacket3 0x8800d3, extendPacket3 0x40003, extendPacket3 0x78003003⟩,
      ⟨extendPacket3 0x2a012f, extendPacket3 0x50017, extendPacket3 0x8a22409⟩,
      ⟨extendPacket3 0x1220196, extendPacket3 0x9001a, extendPacket3 0x24240a0a⟩,
      ⟨extendPacket3 0x310027, extendPacket3 0xa001b, extendPacket3 0x50054b00⟩,
      ⟨extendPacket3 0x1b0021, extendPacket3 0xf0021, extendPacket3 0x4835500⟩], [
      ⟨0, 1, extendPacket3 0x211b459a⟩,
      ⟨0, 2, extendPacket3 0x39650f5d⟩,
      ⟨0, 3, extendPacket3 0x70f74120⟩,
      ⟨0, 4, extendPacket3 0x408b⟩,
      ⟨0, 5, extendPacket3 0x4120⟩,
      ⟨1, 2, extendPacket3 0x70cd2430⟩,
      ⟨1, 3, extendPacket3 0x64401ab⟩,
      ⟨1, 4, extendPacket3 0x34c6⟩,
      ⟨1, 5, extendPacket3 0x144c⟩,
      ⟨2, 3, extendPacket3 0x16880000⟩,
      ⟨2, 4, extendPacket3 0x115d⟩,
      ⟨3, 4, extendPacket3 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1130008, extendPacket3 0x30004, extendPacket3 0x21212d00⟩,
      ⟨extendPacket3 0x1af0045, extendPacket3 0x170011, extendPacket3 0x208a2409⟩,
      ⟨extendPacket3 0x50127, extendPacket3 0x1a0013, extendPacket3 0x5050909⟩,
      ⟨extendPacket3 0x8d0008, extendPacket3 0x1e0004, extendPacket3 0x2d0000⟩,
      ⟨extendPacket3 0x2f0008, extendPacket3 0x1f0004, extendPacket3 0x4830000⟩], [
      ⟨0, 1, extendPacket3 0x2121⟩,
      ⟨0, 2, extendPacket3 0x39650c32⟩,
      ⟨0, 3, extendPacket3 0x56030000⟩,
      ⟨0, 4, extendPacket3 0x28380000⟩,
      ⟨1, 2, extendPacket3 0x2430⟩,
      ⟨1, 3, extendPacket3 0x408b0000⟩,
      ⟨1, 4, extendPacket3 0x1912cb8⟩,
      ⟨2, 3, extendPacket3 0x7d50000⟩,
      ⟨2, 4, extendPacket3 0x923⟩,
      ⟨3, 4, extendPacket3 0x3a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x116002f, extendPacket3 0x19001f, extendPacket3 0xc0c0483⟩,
      ⟨extendPacket3 0x80029, extendPacket3 0x440025, extendPacket3 0x34800891⟩,
      ⟨extendPacket3 0x130106, extendPacket3 0x4b0032, extendPacket3 0x33000c12⟩,
      ⟨extendPacket3 0x12a002f, extendPacket3 0x4d001f, extendPacket3 0x1860000⟩,
      ⟨extendPacket3 0x16002f, extendPacket3 0x51001f, extendPacket3 0xa0a0000⟩], [
      ⟨0, 1, extendPacket3 0x20b001ab⟩,
      ⟨0, 2, extendPacket3 0x68b30c32⟩,
      ⟨0, 3, extendPacket3 0x360201ab⟩,
      ⟨0, 4, extendPacket3 0x48030511⟩,
      ⟨0, 5, extendPacket3 0x511⟩,
      ⟨0, 6, extendPacket3 0x40b10000⟩,
      ⟨1, 2, extendPacket3 0x411a01ab⟩,
      ⟨1, 3, extendPacket3 0x168804ba⟩,
      ⟨1, 4, extendPacket3 0x41201cc4⟩,
      ⟨1, 5, extendPacket3 0x4ba⟩,
      ⟨1, 6, extendPacket3 0x475e0000⟩,
      ⟨2, 3, extendPacket3 0xecc01ab⟩,
      ⟨2, 4, extendPacket3 0x116719d5⟩,
      ⟨2, 5, extendPacket3 0x4ba⟩,
      ⟨2, 6, extendPacket3 0x9190000⟩,
      ⟨3, 4, extendPacket3 0x10cc0000⟩,
      ⟨3, 6, extendPacket3 0x6440000⟩,
      ⟨4, 5, extendPacket3 0x511⟩,
      ⟨4, 6, extendPacket3 0x67e0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x34006c, extendPacket3 0x100034, extendPacket3 0x28280618⟩,
      ⟨extendPacket3 0x1270006, extendPacket3 0x13003a, extendPacket3 0x48030618⟩,
      ⟨extendPacket3 0x1e006c, extendPacket3 0x150034, extendPacket3 0x208a0000⟩,
      ⟨extendPacket3 0x10d006c, extendPacket3 0x160034, extendPacket3 0x40a10000⟩], [
      ⟨0, 1, extendPacket3 0x603b0000⟩,
      ⟨0, 2, extendPacket3 0x208a0000⟩,
      ⟨0, 4, extendPacket3 0x8880000⟩,
      ⟨1, 2, extendPacket3 0x6889115d⟩,
      ⟨1, 3, extendPacket3 0x1399⟩,
      ⟨1, 4, extendPacket3 0x115d⟩,
      ⟨1, 5, extendPacket3 0x511⟩,
      ⟨2, 3, extendPacket3 0x1232⟩,
      ⟨2, 4, extendPacket3 0x3a115d⟩,
      ⟨2, 5, extendPacket3 0x511⟩,
      ⟨3, 4, extendPacket3 0x1ab⟩,
      ⟨3, 5, extendPacket3 0x4ba⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3465

namespace Levine.ChartWalshPrice.SignedPivot5_3465

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 5 3465 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3465 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3465

namespace Levine.ChartWalshPrice.SignedPivot5_3465

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 5 3465 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3465
