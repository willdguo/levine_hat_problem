import Levine.ChartWalshData.SignedPivot3_1145Parts.Part035

namespace Levine.ChartWalshPrice.SignedPivot3_1145

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 7 0 [0x2b], 6, ![
    ⟨extendPacket6 0x71, extendPacket6 0x4c61⟩,
    ⟨extendPacket6 0x54, extendPacket6 0x6008⟩,
    ⟨extendPacket6 0x22, extendPacket6 0x6722⟩,
    ⟨extendPacket6 0x40, extendPacket6 0x1844⟩,
    ⟨extendPacket6 0x50, extendPacket6 0x1870⟩,
    ⟨extendPacket6 0x68, extendPacket6 0x6680⟩], [
    ⟨16, [
      ⟨extendPacket6 0x14, extendPacket6 0xa, extendPacket6 0x3048⟩,
      ⟨extendPacket6 0x21, extendPacket6 0x11, extendPacket6 0x4411⟩,
      ⟨extendPacket6 0x68, extendPacket6 0x20, extendPacket6 0x6600⟩,
      ⟨extendPacket6 0x1e, extendPacket6 0x26, extendPacket6 0x410a⟩,
      ⟨extendPacket6 0xa, extendPacket6 0x2c, extendPacket6 0x186⟩,
      ⟨extendPacket6 0x1d, extendPacket6 0x33, extendPacket6 0x5280⟩,
      ⟨extendPacket6 0x9, extendPacket6 0x39, extendPacket6 0x55⟩], [
      ⟨0, 1, extendPacket6 0x6054⟩,
      ⟨0, 2, extendPacket6 0x26b8⟩,
      ⟨0, 3, extendPacket6 0x1027⟩,
      ⟨0, 4, extendPacket6 0x66⟩,
      ⟨0, 5, extendPacket6 0x408b⟩,
      ⟨1, 2, extendPacket6 0x430b⟩,
      ⟨1, 3, extendPacket6 0x208a⟩,
      ⟨1, 5, extendPacket6 0x208a⟩,
      ⟨2, 3, extendPacket6 0x3e6⟩,
      ⟨2, 4, extendPacket6 0x4e5⟩,
      ⟨2, 5, extendPacket6 0x4b0⟩,
      ⟨3, 4, extendPacket6 0x1014⟩,
      ⟨3, 5, extendPacket6 0x12c3⟩,
      ⟨4, 5, extendPacket6 0x2b1⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x13, extendPacket6 0xd, extendPacket6 0x3300⟩,
      ⟨extendPacket6 0x50, extendPacket6 0x10, extendPacket6 0x1860⟩,
      ⟨extendPacket6 0x17, extendPacket6 0x1f, extendPacket6 0x909⟩,
      ⟨extendPacket6 0x19, extendPacket6 0x21, extendPacket6 0x20c1⟩,
      ⟨extendPacket6 0xd, extendPacket6 0x2b, extendPacket6 0x2a8⟩], [
      ⟨0, 1, extendPacket6 0x815⟩,
      ⟨0, 2, extendPacket6 0xe41⟩,
      ⟨0, 3, extendPacket6 0x48cb⟩,
      ⟨0, 4, extendPacket6 0x542f⟩,
      ⟨0, 5, extendPacket6 0x667⟩,
      ⟨1, 2, extendPacket6 0x2339⟩,
      ⟨1, 3, extendPacket6 0x6001⟩,
      ⟨1, 4, extendPacket6 0x408b⟩,
      ⟨1, 5, extendPacket6 0x208a⟩,
      ⟨2, 3, extendPacket6 0x12f0⟩,
      ⟨2, 4, extendPacket6 0x581⟩,
      ⟨2, 5, extendPacket6 0x601⟩,
      ⟨3, 4, extendPacket6 0x1041⟩,
      ⟨3, 5, extendPacket6 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x7, extendPacket6 0x7, extendPacket6 0x4b⟩,
      ⟨extendPacket6 0x4, extendPacket6 0x12, extendPacket6 0x78⟩,
      ⟨extendPacket6 0x3, extendPacket6 0x15, extendPacket6 0x33⟩], [
      ⟨0, 1, extendPacket6 0x408b⟩,
      ⟨0, 2, extendPacket6 0x40b8⟩,
      ⟨0, 4, extendPacket6 0x445d⟩,
      ⟨1, 2, extendPacket6 0x408b⟩,
      ⟨1, 4, extendPacket6 0x40b8⟩,
      ⟨2, 4, extendPacket6 0x4d6⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x5a, extendPacket6 0x3c, extendPacket6 0x186⟩,
      ⟨extendPacket6 0xe, extendPacket6 0x3e, extendPacket6 0x408c⟩,
      ⟨extendPacket6 0x25, extendPacket6 0x3, extendPacket6 0x2409⟩,
      ⟨extendPacket6 0x22, extendPacket6 0x4, extendPacket6 0x6600⟩,
      ⟨extendPacket6 0x53, extendPacket6 0x5, extendPacket6 0x303⟩], [
      ⟨0, 1, extendPacket6 0x246f⟩,
      ⟨0, 2, extendPacket6 0x703⟩,
      ⟨1, 2, extendPacket6 0x20b9⟩,
      ⟨1, 3, extendPacket6 0x40de⟩,
      ⟨1, 4, extendPacket6 0x408b⟩,
      ⟨1, 5, extendPacket6 0x408b⟩,
      ⟨2, 3, extendPacket6 0x102⟩,
      ⟨2, 4, extendPacket6 0x102⟩,
      ⟨2, 5, extendPacket6 0x102⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x1a, extendPacket6 0x34, extendPacket6 0x942⟩,
      ⟨extendPacket6 0x71, extendPacket6 0x1, extendPacket6 0xc21⟩,
      ⟨extendPacket6 0x76, extendPacket6 0x6, extendPacket6 0x528⟩,
      ⟨extendPacket6 0x65, extendPacket6 0xb, extendPacket6 0x2d⟩,
      ⟨extendPacket6 0x62, extendPacket6 0xc, extendPacket6 0x66⟩], [
      ⟨0, 1, extendPacket6 0x445d⟩,
      ⟨0, 2, extendPacket6 0x4c48⟩,
      ⟨0, 3, extendPacket6 0x40ed⟩,
      ⟨0, 4, extendPacket6 0x840⟩,
      ⟨0, 5, extendPacket6 0x840⟩,
      ⟨1, 2, extendPacket6 0x4189⟩,
      ⟨1, 3, extendPacket6 0x40de⟩,
      ⟨2, 3, extendPacket6 0x66⟩,
      ⟨2, 4, extendPacket6 0x102⟩,
      ⟨2, 5, extendPacket6 0x102⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x47, extendPacket6 0xf, extendPacket6 0x4209⟩,
      ⟨extendPacket6 0x75, extendPacket6 0x13, extendPacket6 0x2409⟩,
      ⟨extendPacket6 0x72, extendPacket6 0x14, extendPacket6 0x6600⟩], [
      ⟨0, 1, extendPacket6 0x6482⟩,
      ⟨0, 2, extendPacket6 0x601⟩,
      ⟨0, 3, extendPacket6 0x33⟩,
      ⟨0, 4, extendPacket6 0x483⟩,
      ⟨1, 2, extendPacket6 0x2208⟩,
      ⟨1, 3, extendPacket6 0x408b⟩,
      ⟨1, 4, extendPacket6 0x408b⟩,
      ⟨2, 3, extendPacket6 0x2b1⟩,
      ⟨2, 4, extendPacket6 0x601⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1145
