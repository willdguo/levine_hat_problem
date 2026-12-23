import Levine.ChartWalshData.SignedPivot3_1331Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot3_1331

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 1331 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 7 0 [0x2c], 6, ![
    ⟨extendPacket0 0x11, extendPacket0 0x5501⟩,
    ⟨extendPacket0 0x52, extendPacket0 0x6002⟩,
    ⟨extendPacket0 0x4c, extendPacket0 0x1c8⟩,
    ⟨extendPacket0 0x68, extendPacket0 0x7884⟩,
    ⟨extendPacket0 0x38, extendPacket0 0x7ee0⟩,
    ⟨extendPacket0 0x78, extendPacket0 0x78d0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x11, extendPacket0 0x1, extendPacket0 0x5500⟩,
      ⟨extendPacket0 0x1, extendPacket0 0x29, extendPacket0 0x505⟩,
      ⟨extendPacket0 0xe, extendPacket0 0x2e, extendPacket0 0x6006⟩,
      ⟨extendPacket0 0x3, extendPacket0 0x33, extendPacket0 0x3003⟩], [
      ⟨0, 1, extendPacket0 0x510b⟩,
      ⟨0, 2, extendPacket0 0x50c6⟩,
      ⟨0, 3, extendPacket0 0x6595⟩,
      ⟨0, 4, extendPacket0 0x104d⟩,
      ⟨0, 5, extendPacket0 0x552a⟩,
      ⟨1, 2, extendPacket0 0x2147⟩,
      ⟨1, 3, extendPacket0 0x2036⟩,
      ⟨1, 4, extendPacket0 0x204e⟩,
      ⟨2, 3, extendPacket0 0x1035⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xf, extendPacket0 0x7, extendPacket0 0x4b⟩,
      ⟨extendPacket0 0x2, extendPacket0 0x1a, extendPacket0 0x66⟩,
      ⟨extendPacket0 0xd, extendPacket0 0x1d, extendPacket0 0x2d⟩], [
      ⟨0, 1, extendPacket0 0x213f⟩,
      ⟨0, 2, extendPacket0 0x50c6⟩,
      ⟨0, 3, extendPacket0 0x60bd⟩,
      ⟨0, 4, extendPacket0 0x4037⟩,
      ⟨1, 2, extendPacket0 0x413e⟩,
      ⟨1, 3, extendPacket0 0x4037⟩,
      ⟨1, 4, extendPacket0 0x4037⟩,
      ⟨2, 3, extendPacket0 0x104d⟩,
      ⟨2, 4, extendPacket0 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x5c, extendPacket0 0x2c, extendPacket0 0x198⟩,
      ⟨extendPacket0 0xc, extendPacket0 0x34, extendPacket0 0x198⟩], [
      ⟨0, 5, extendPacket0 0x528⟩,
      ⟨2, 3, extendPacket0 0x9f9⟩,
      ⟨2, 4, extendPacket0 0x1cd⟩,
      ⟨2, 5, extendPacket0 0x945⟩,
      ⟨3, 5, extendPacket0 0x78⟩,
      ⟨4, 5, extendPacket0 0x459⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x3a, extendPacket0 0xa, extendPacket0 0x1806⟩,
      ⟨extendPacket0 0x5d, extendPacket0 0x5, extendPacket0 0x1441⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0x6, extendPacket0 0x410a⟩,
      ⟨extendPacket0 0x79, extendPacket0 0x9, extendPacket0 0x505⟩,
      ⟨extendPacket0 0x24, extendPacket0 0xc, extendPacket0 0x4848⟩], [
      ⟨0, 1, extendPacket0 0x113c⟩,
      ⟨0, 2, extendPacket0 0x4567⟩,
      ⟨0, 3, extendPacket0 0x151d⟩,
      ⟨1, 2, extendPacket0 0x408b⟩,
      ⟨1, 3, extendPacket0 0x48bf⟩,
      ⟨2, 3, extendPacket0 0x1879⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x35, extendPacket0 0xd, extendPacket0 0x2805⟩,
      ⟨extendPacket0 0x76, extendPacket0 0xe, extendPacket0 0x1806⟩,
      ⟨extendPacket0 0x67, extendPacket0 0xf, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x38, extendPacket0 0x10, extendPacket0 0x7800⟩], [
      ⟨0, 1, extendPacket0 0x510b⟩,
      ⟨0, 2, extendPacket0 0x14d0⟩,
      ⟨0, 3, extendPacket0 0x31b6⟩,
      ⟨0, 4, extendPacket0 0x1144⟩,
      ⟨1, 2, extendPacket0 0x61b4⟩,
      ⟨1, 3, extendPacket0 0x60bd⟩,
      ⟨1, 4, extendPacket0 0x6001⟩,
      ⟨2, 3, extendPacket0 0x981⟩,
      ⟨2, 4, extendPacket0 0x594⟩,
      ⟨3, 4, extendPacket0 0x888⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x29, extendPacket0 0x11, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0x6a, extendPacket0 0x12, extendPacket0 0x10c2⟩,
      ⟨extendPacket0 0x7b, extendPacket0 0x13, extendPacket0 0x303⟩,
      ⟨extendPacket0 0x74, extendPacket0 0x14, extendPacket0 0x3300⟩], [
      ⟨0, 1, extendPacket0 0x3003⟩,
      ⟨0, 2, extendPacket0 0x5596⟩,
      ⟨0, 4, extendPacket0 0x258⟩,
      ⟨1, 2, extendPacket0 0x61b4⟩,
      ⟨1, 4, extendPacket0 0x258⟩,
      ⟨2, 4, extendPacket0 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x43, extendPacket0 0x3, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x68, extendPacket0 0x8, extendPacket0 0x7800⟩,
      ⟨extendPacket0 0x2b, extendPacket0 0xb, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x7034⟩,
      ⟨0, 3, extendPacket0 0x1801⟩,
      ⟨1, 3, extendPacket0 0x2802⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1331
