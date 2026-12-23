import Levine.ChartWalshData.SignedPivot3_1145Parts.Part039

namespace Levine.ChartWalshPrice.SignedPivot3_1145

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 7 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 7 0 [0x4e], 6, ![
    ⟨extendPacket7 0x11, extendPacket7 0x5561⟩,
    ⟨extendPacket7 0x42, extendPacket7 0x7e22⟩,
    ⟨extendPacket7 0x54, extendPacket7 0x6008⟩,
    ⟨extendPacket7 0x20, extendPacket7 0x144⟩,
    ⟨extendPacket7 0x30, extendPacket7 0x170⟩,
    ⟨extendPacket7 0x68, extendPacket7 0x6680⟩], [
    ⟨16, [
      ⟨extendPacket7 0x11, extendPacket7 0x1, extendPacket7 0x5500⟩,
      ⟨extendPacket7 0x16, extendPacket7 0x6, extendPacket7 0x1e00⟩,
      ⟨extendPacket7 0x7, extendPacket7 0x7, extendPacket7 0x303⟩,
      ⟨extendPacket7 0x1, extendPacket7 0x19, extendPacket7 0x5005⟩,
      ⟨extendPacket7 0xa, extendPacket7 0x2a, extendPacket7 0x1806⟩], [
      ⟨0, 1, extendPacket7 0x727⟩,
      ⟨0, 2, extendPacket7 0x1595⟩,
      ⟨0, 3, extendPacket7 0x40ed⟩,
      ⟨0, 4, extendPacket7 0x546d⟩,
      ⟨0, 5, extendPacket7 0x1056⟩,
      ⟨1, 2, extendPacket7 0x802⟩,
      ⟨1, 3, extendPacket7 0x857⟩,
      ⟨1, 4, extendPacket7 0x4e5⟩,
      ⟨1, 5, extendPacket7 0x802⟩,
      ⟨3, 4, extendPacket7 0x66⟩,
      ⟨3, 5, extendPacket7 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x21, extendPacket7 0x11, extendPacket7 0x4411⟩,
      ⟨extendPacket7 0x6, extendPacket7 0x1e, extendPacket7 0x1414⟩,
      ⟨extendPacket7 0xd, extendPacket7 0x2d, extendPacket7 0x5005⟩], [
      ⟨0, 1, extendPacket7 0x3688⟩,
      ⟨0, 2, extendPacket7 0x64b1⟩,
      ⟨0, 3, extendPacket7 0x445d⟩,
      ⟨0, 4, extendPacket7 0x50dd⟩,
      ⟨0, 5, extendPacket7 0x525f⟩,
      ⟨1, 3, extendPacket7 0x55⟩,
      ⟨1, 4, extendPacket7 0x55⟩,
      ⟨2, 4, extendPacket7 0x33⟩,
      ⟨3, 4, extendPacket7 0x55⟩,
      ⟨3, 5, extendPacket7 0x55⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x1b, extendPacket7 0x2b, extendPacket7 0x4803⟩,
      ⟨extendPacket7 0x1c, extendPacket7 0x2c, extendPacket7 0x780⟩,
      ⟨extendPacket7 0x1a, extendPacket7 0x32, extendPacket7 0x1980⟩,
      ⟨extendPacket7 0x31, extendPacket7 0x9, extendPacket7 0x5005⟩,
      ⟨extendPacket7 0x62, extendPacket7 0xa, extendPacket7 0x606⟩], [
      ⟨0, 1, extendPacket7 0x5d2f⟩,
      ⟨0, 2, extendPacket7 0x596⟩,
      ⟨0, 3, extendPacket7 0x1116⟩,
      ⟨0, 4, extendPacket7 0x15a6⟩,
      ⟨0, 5, extendPacket7 0x540b⟩,
      ⟨1, 3, extendPacket7 0xad5⟩,
      ⟨1, 4, extendPacket7 0xe65⟩,
      ⟨1, 5, extendPacket7 0x282⟩,
      ⟨2, 5, extendPacket7 0x282⟩,
      ⟨3, 5, extendPacket7 0x282⟩,
      ⟨4, 5, extendPacket7 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x2a, extendPacket7 0x22, extendPacket7 0x8a2⟩,
      ⟨extendPacket7 0xb, extendPacket7 0x33, extendPacket7 0x4cb3⟩,
      ⟨extendPacket7 0xc, extendPacket7 0x34, extendPacket7 0x618⟩,
      ⟨extendPacket7 0x42, extendPacket7 0x2, extendPacket7 0x6600⟩,
      ⟨extendPacket7 0x65, extendPacket7 0xd, extendPacket7 0x2409⟩], [
      ⟨0, 1, extendPacket7 0x857⟩,
      ⟨0, 2, extendPacket7 0x20b9⟩,
      ⟨0, 3, extendPacket7 0x483⟩,
      ⟨0, 4, extendPacket7 0x443b⟩,
      ⟨0, 5, extendPacket7 0x408b⟩,
      ⟨1, 4, extendPacket7 0x2c5e⟩,
      ⟨1, 5, extendPacket7 0x2208⟩,
      ⟨2, 3, extendPacket7 0x208a⟩,
      ⟨2, 4, extendPacket7 0x20b9⟩,
      ⟨2, 5, extendPacket7 0x2208⟩,
      ⟨4, 5, extendPacket7 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x1d, extendPacket7 0x35, extendPacket7 0x4209⟩,
      ⟨extendPacket7 0x73, extendPacket7 0xb, extendPacket7 0x2805⟩,
      ⟨extendPacket7 0x74, extendPacket7 0xc, extendPacket7 0x210c⟩,
      ⟨extendPacket7 0x72, extendPacket7 0x12, extendPacket7 0x4b00⟩], [
      ⟨0, 1, extendPacket7 0x6925⟩,
      ⟨0, 2, extendPacket7 0x41cb⟩,
      ⟨0, 3, extendPacket7 0x115⟩,
      ⟨0, 4, extendPacket7 0x5a5⟩,
      ⟨0, 5, extendPacket7 0x4209⟩,
      ⟨1, 3, extendPacket7 0x28dd⟩,
      ⟨1, 4, extendPacket7 0x2c6d⟩,
      ⟨1, 5, extendPacket7 0x2208⟩,
      ⟨2, 3, extendPacket7 0x20df⟩,
      ⟨2, 4, extendPacket7 0x208a⟩,
      ⟨2, 5, extendPacket7 0x2208⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x17, extendPacket7 0x1f, extendPacket7 0x4209⟩,
      ⟨extendPacket7 0x68, extendPacket7 0x20, extendPacket7 0x6600⟩,
      ⟨extendPacket7 0x45, extendPacket7 0x5, extendPacket7 0x2409⟩], [
      ⟨0, 1, extendPacket7 0x4209⟩,
      ⟨0, 2, extendPacket7 0x6482⟩,
      ⟨0, 3, extendPacket7 0x408b⟩,
      ⟨0, 4, extendPacket7 0x408b⟩,
      ⟨0, 5, extendPacket7 0x4408⟩,
      ⟨1, 2, extendPacket7 0x2208⟩,
      ⟨1, 3, extendPacket7 0x2208⟩,
      ⟨1, 4, extendPacket7 0x2208⟩,
      ⟨1, 5, extendPacket7 0x2208⟩,
      ⟨2, 3, extendPacket7 0x208a⟩,
      ⟨2, 4, extendPacket7 0x208a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1145
