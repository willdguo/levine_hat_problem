import Levine.ChartWalshData.SignedPivot3_1145Parts.Part031

namespace Levine.ChartWalshPrice.SignedPivot3_1145

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 7 0 [0x2a], 6, ![
    ⟨extendPacket5 0x11, extendPacket5 0x5561⟩,
    ⟨extendPacket5 0x54, extendPacket5 0x6008⟩,
    ⟨extendPacket5 0x22, extendPacket5 0x6722⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x1844⟩,
    ⟨extendPacket5 0x50, extendPacket5 0x1870⟩,
    ⟨extendPacket5 0x68, extendPacket5 0x6680⟩], [
    ⟨16, [
      ⟨extendPacket5 0x4, extendPacket5 0x12, extendPacket5 0x2850⟩,
      ⟨extendPacket5 0x15, extendPacket5 0x13, extendPacket5 0x909⟩,
      ⟨extendPacket5 0x1, extendPacket5 0x19, extendPacket5 0x55⟩,
      ⟨extendPacket5 0x1e, extendPacket5 0x26, extendPacket5 0x208a⟩,
      ⟨extendPacket5 0xa, extendPacket5 0x2c, extendPacket5 0x186⟩], [
      ⟨0, 1, extendPacket5 0x21ef⟩,
      ⟨0, 2, extendPacket5 0x21dc⟩,
      ⟨0, 3, extendPacket5 0x917⟩,
      ⟨0, 4, extendPacket5 0x156⟩,
      ⟨0, 5, extendPacket5 0x156⟩,
      ⟨1, 2, extendPacket5 0x208a⟩,
      ⟨1, 4, extendPacket5 0x20b9⟩,
      ⟨1, 5, extendPacket5 0x208a⟩,
      ⟨2, 3, extendPacket5 0x2d7⟩,
      ⟨3, 4, extendPacket5 0x55⟩,
      ⟨3, 5, extendPacket5 0x2d7⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x11, extendPacket5 0x1, extendPacket5 0x5500⟩,
      ⟨extendPacket5 0x14, extendPacket5 0xa, extendPacket5 0x4848⟩,
      ⟨extendPacket5 0x5, extendPacket5 0xb, extendPacket5 0x528⟩,
      ⟨extendPacket5 0x50, extendPacket5 0x10, extendPacket5 0x1860⟩], [
      ⟨0, 1, extendPacket5 0x4538⟩,
      ⟨0, 3, extendPacket5 0x4538⟩,
      ⟨0, 4, extendPacket5 0x1026⟩,
      ⟨1, 3, extendPacket5 0x841⟩,
      ⟨3, 4, extendPacket5 0x841⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0xf, extendPacket5 0x27, extendPacket5 0x4c8⟩,
      ⟨extendPacket5 0x1a, extendPacket5 0x34, extendPacket5 0x942⟩,
      ⟨extendPacket5 0xb, extendPacket5 0x35, extendPacket5 0x8a2⟩,
      ⟨extendPacket5 0x76, extendPacket5 0x6, extendPacket5 0x528⟩], [
      ⟨0, 1, extendPacket5 0x41ee⟩,
      ⟨0, 2, extendPacket5 0x66⟩,
      ⟨0, 4, extendPacket5 0x942⟩,
      ⟨0, 5, extendPacket5 0x4538⟩,
      ⟨1, 5, extendPacket5 0x408b⟩,
      ⟨2, 4, extendPacket5 0x2e4⟩,
      ⟨4, 5, extendPacket5 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x1b, extendPacket5 0x2d, extendPacket5 0x483⟩,
      ⟨extendPacket5 0x5a, extendPacket5 0x3c, extendPacket5 0x186⟩,
      ⟨extendPacket5 0x51, extendPacket5 0x9, extendPacket5 0x505⟩], [
      ⟨0, 2, extendPacket5 0x5b3⟩,
      ⟨0, 3, extendPacket5 0x66⟩,
      ⟨0, 4, extendPacket5 0x66⟩,
      ⟨0, 5, extendPacket5 0x5d5⟩,
      ⟨2, 3, extendPacket5 0x55⟩,
      ⟨2, 4, extendPacket5 0x3e7⟩,
      ⟨3, 4, extendPacket5 0x66⟩,
      ⟨3, 5, extendPacket5 0x55⟩,
      ⟨4, 5, extendPacket5 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x68, extendPacket5 0x20, extendPacket5 0x6600⟩,
      ⟨extendPacket5 0xe, extendPacket5 0x3e, extendPacket5 0x6006⟩,
      ⟨extendPacket5 0x62, extendPacket5 0xc, extendPacket5 0x606⟩], [
      ⟨0, 1, extendPacket5 0x66⟩,
      ⟨0, 3, extendPacket5 0xcc2⟩,
      ⟨0, 4, extendPacket5 0x942⟩,
      ⟨0, 5, extendPacket5 0x66⟩,
      ⟨1, 2, extendPacket5 0x6032⟩,
      ⟨1, 3, extendPacket5 0x6054⟩,
      ⟨1, 4, extendPacket5 0x6001⟩,
      ⟨2, 3, extendPacket5 0x2b1⟩,
      ⟨2, 4, extendPacket5 0x103⟩,
      ⟨2, 5, extendPacket5 0x632⟩,
      ⟨3, 4, extendPacket5 0x66⟩,
      ⟨3, 5, extendPacket5 0x55⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x45, extendPacket5 0x3, extendPacket5 0x2409⟩,
      ⟨extendPacket5 0x22, extendPacket5 0x4, extendPacket5 0x6600⟩,
      ⟨extendPacket5 0x27, extendPacket5 0xf, extendPacket5 0x4209⟩], [
      ⟨0, 1, extendPacket5 0x6482⟩,
      ⟨0, 2, extendPacket5 0x601⟩,
      ⟨0, 3, extendPacket5 0x33⟩,
      ⟨1, 2, extendPacket5 0x2208⟩,
      ⟨1, 3, extendPacket5 0x408b⟩,
      ⟨2, 3, extendPacket5 0x2b1⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0x1f, extendPacket5 0x3f, extendPacket5 0x4b⟩,
      ⟨extendPacket5 0x67, extendPacket5 0x7, extendPacket5 0x4b⟩], [
      ⟨0, 1, extendPacket5 0x6032⟩,
      ⟨0, 2, extendPacket5 0x2208⟩,
      ⟨0, 3, extendPacket5 0x48f9⟩,
      ⟨0, 4, extendPacket5 0x49c9⟩,
      ⟨0, 5, extendPacket5 0x426f⟩,
      ⟨1, 2, extendPacket5 0x2b1⟩,
      ⟨1, 3, extendPacket5 0x408b⟩,
      ⟨1, 4, extendPacket5 0x408b⟩,
      ⟨1, 5, extendPacket5 0x4209⟩,
      ⟨2, 3, extendPacket5 0x33⟩,
      ⟨2, 4, extendPacket5 0x103⟩,
      ⟨2, 5, extendPacket5 0x33⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1145
