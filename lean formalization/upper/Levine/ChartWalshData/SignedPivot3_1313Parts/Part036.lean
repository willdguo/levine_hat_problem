import Levine.ChartWalshData.SignedPivot3_1313Parts.Part035

namespace Levine.ChartWalshPrice.SignedPivot3_1313

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 1 0

def packet5 : Section.Packet :=
  ⟨1, masks 7 1 [0x190027], 6, ![
    ⟨extendPacket5 0x220061, extendPacket5 0x67420451⟩,
    ⟨extendPacket5 0x3c0022, extendPacket5 0x6886742⟩,
    ⟨extendPacket5 0x110008, extendPacket5 0x55017f80⟩,
    ⟨extendPacket5 0x600010, extendPacket5 0x51040054⟩,
    ⟨extendPacket5 0x780034, extendPacket5 0x2ed07908⟩,
    ⟨extendPacket5 0x400040, extendPacket5 0x50205020⟩], [
    ⟨16, [
      ⟨extendPacket5 0xf000b, extendPacket5 0x70027, extendPacket5 0x48340a1⟩,
      ⟨extendPacket5 0x4d0005, extendPacket5 0xe0039, extendPacket5 0x285002d⟩,
      ⟨extendPacket5 0x6000d, extendPacket5 0x1b003d, extendPacket5 0x606408c⟩], [
      ⟨0, 1, extendPacket5 0x5840509⟩,
      ⟨0, 2, extendPacket5 0x107055b⟩,
      ⟨0, 3, extendPacket5 0x7060483⟩,
      ⟨0, 4, extendPacket5 0x7060047⟩,
      ⟨1, 2, extendPacket5 0x7061ce4⟩,
      ⟨1, 3, extendPacket5 0x2824429⟩,
      ⟨1, 4, extendPacket5 0x4865⟩,
      ⟨1, 5, extendPacket5 0x10a8⟩,
      ⟨2, 3, extendPacket5 0x10710bd⟩,
      ⟨2, 4, extendPacket5 0x10a8⟩,
      ⟨2, 5, extendPacket5 0x1122⟩,
      ⟨3, 4, extendPacket5 0x1070000⟩,
      ⟨3, 5, extendPacket5 0x10a8⟩,
      ⟨4, 5, extendPacket5 0x1122⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x440006, extendPacket5 0x12001a, extendPacket5 0x2850001e⟩,
      ⟨extendPacket5 0x9000e, extendPacket5 0x1c001e, extendPacket5 0xa14001e⟩,
      ⟨extendPacket5 0x20006, extendPacket5 0x29001a, extendPacket5 0x22440000⟩], [
      ⟨0, 1, extendPacket5 0x25c40000⟩,
      ⟨0, 2, extendPacket5 0x51c0000⟩,
      ⟨0, 3, extendPacket5 0x255c0000⟩,
      ⟨0, 4, extendPacket5 0x23c50000⟩,
      ⟨0, 5, extendPacket5 0x235d0000⟩,
      ⟨1, 2, extendPacket5 0x7060902⟩,
      ⟨1, 4, extendPacket5 0x8100b80⟩,
      ⟨2, 3, extendPacket5 0x51c0015⟩,
      ⟨2, 4, extendPacket5 0x8100308⟩,
      ⟨3, 4, extendPacket5 0x9170000⟩,
      ⟨3, 5, extendPacket5 0x1070000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xd0008, extendPacket5 0x2e0004, extendPacket5 0x50283300⟩,
      ⟨extendPacket5 0x40003, extendPacket5 0x320023, extendPacket5 0x50283300⟩], [
      ⟨0, 1, extendPacket5 0x2d02208⟩,
      ⟨0, 2, extendPacket5 0x52181122⟩,
      ⟨0, 3, extendPacket5 0x52180000⟩,
      ⟨0, 4, extendPacket5 0x42a50000⟩,
      ⟨1, 2, extendPacket5 0x21a6328⟩,
      ⟨1, 3, extendPacket5 0x21a0000⟩,
      ⟨1, 4, extendPacket5 0x2480000⟩,
      ⟨1, 5, extendPacket5 0x7380⟩,
      ⟨2, 5, extendPacket5 0x11225002⟩,
      ⟨3, 5, extendPacket5 0x11220000⟩,
      ⟨4, 5, extendPacket5 0x10250000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x330043, extendPacket5 0x50003, extendPacket5 0x30032112⟩,
      ⟨extendPacket5 0x420069, extendPacket5 0x90005, extendPacket5 0x24422a80⟩,
      ⟨extendPacket5 0x5c0053, extendPacket5 0xa000b, extendPacket5 0x52804242⟩,
      ⟨extendPacket5 0x530018, extendPacket5 0xd000c, extendPacket5 0x42421980⟩,
      ⟨extendPacket5 0x4b0055, extendPacket5 0x150011, extendPacket5 0x4835050⟩], [
      ⟨0, 1, extendPacket5 0x44a40000⟩,
      ⟨0, 2, extendPacket5 0x637a19aa⟩,
      ⟨0, 3, extendPacket5 0x37310000⟩,
      ⟨0, 4, extendPacket5 0x7060052⟩,
      ⟨1, 2, extendPacket5 0x14a62208⟩,
      ⟨1, 3, extendPacket5 0x282427a⟩,
      ⟨1, 4, extendPacket5 0x2824120⟩,
      ⟨2, 3, extendPacket5 0x112219aa⟩,
      ⟨2, 4, extendPacket5 0x1071122⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0xb004d, extendPacket5 0x35001d, extendPacket5 0x4830285⟩,
      ⟨extendPacket5 0x220022, extendPacket5 0x10002, extendPacket5 0x66006600⟩,
      ⟨extendPacket5 0x1e004b, extendPacket5 0x30007, extendPacket5 0x208a0483⟩,
      ⟨extendPacket5 0x2d0032, extendPacket5 0x6000a, extendPacket5 0x42096006⟩], [
      ⟨0, 1, extendPacket5 0x642e034f⟩,
      ⟨0, 2, extendPacket5 0x4027051c⟩,
      ⟨0, 3, extendPacket5 0x47⟩,
      ⟨0, 4, extendPacket5 0x7060015⟩,
      ⟨0, 5, extendPacket5 0x7060000⟩,
      ⟨1, 2, extendPacket5 0x6990282⟩,
      ⟨1, 3, extendPacket5 0x636f⟩,
      ⟨1, 4, extendPacket5 0x2820000⟩,
      ⟨1, 5, extendPacket5 0x2820000⟩,
      ⟨2, 3, extendPacket5 0x19f⟩,
      ⟨2, 4, extendPacket5 0x1070282⟩,
      ⟨2, 5, extendPacket5 0x1070000⟩,
      ⟨3, 4, extendPacket5 0x15⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x7e0079, extendPacket5 0xb000d, extendPacket5 0x208a2a80⟩,
      ⟨extendPacket5 0x780016, extendPacket5 0x100012, extendPacket5 0x2a800a0a⟩,
      ⟨extendPacket5 0x66001e, extendPacket5 0x130016, extendPacket5 0xa0a208a⟩], [
      ⟨0, 1, extendPacket5 0x22902208⟩,
      ⟨0, 2, extendPacket5 0x888⟩,
      ⟨0, 3, extendPacket5 0x20120000⟩,
      ⟨0, 4, extendPacket5 0x28020000⟩,
      ⟨1, 2, extendPacket5 0x282⟩,
      ⟨1, 3, extendPacket5 0x982208⟩,
      ⟨1, 4, extendPacket5 0x8882a80⟩,
      ⟨2, 3, extendPacket5 0x888⟩,
      ⟨2, 4, extendPacket5 0x888⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1313
