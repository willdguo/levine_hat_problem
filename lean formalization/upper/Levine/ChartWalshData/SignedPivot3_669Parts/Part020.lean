import Levine.ChartWalshData.SignedPivot3_669Parts.Part019

namespace Levine.ChartWalshPrice.SignedPivot3_669

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 7 0 [0x11], 6, ![
    ⟨extendPacket1 0x62, extendPacket1 0x7106⟩,
    ⟨extendPacket1 0x24, extendPacket1 0x7918⟩,
    ⟨extendPacket1 0x48, extendPacket1 0x6980⟩,
    ⟨extendPacket1 0x11, extendPacket1 0x5541⟩,
    ⟨extendPacket1 0x20, extendPacket1 0x160⟩,
    ⟨extendPacket1 0x40, extendPacket1 0x1600⟩], [
    ⟨16, [
      ⟨extendPacket1 0x48, extendPacket1 0x4, extendPacket1 0x6180⟩,
      ⟨extendPacket1 0xe, extendPacket1 0x7, extendPacket1 0x210c⟩,
      ⟨extendPacket1 0x11, extendPacket1 0x8, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x1f, extendPacket1 0xf, extendPacket1 0x483⟩,
      ⟨extendPacket1 0xa, extendPacket1 0x15, extendPacket1 0x1806⟩,
      ⟨extendPacket1 0x15, extendPacket1 0x1a, extendPacket1 0x909⟩], [
      ⟨0, 1, extendPacket1 0x29af⟩,
      ⟨0, 2, extendPacket1 0x5280⟩,
      ⟨0, 3, extendPacket1 0x740b⟩,
      ⟨0, 4, extendPacket1 0x6⟩,
      ⟨1, 2, extendPacket1 0x888⟩,
      ⟨1, 3, extendPacket1 0x26ea⟩,
      ⟨1, 4, extendPacket1 0x1ca⟩,
      ⟨2, 3, extendPacket1 0xe89⟩,
      ⟨3, 4, extendPacket1 0x120b⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1b, extendPacket1 0x1d, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0x51, extendPacket1 0x28, extendPacket1 0x4141⟩,
      ⟨extendPacket1 0x17, extendPacket1 0x2b, extendPacket1 0x303⟩,
      ⟨extendPacket1 0x19, extendPacket1 0x2c, extendPacket1 0xa41⟩], [
      ⟨0, 1, extendPacket1 0x923⟩,
      ⟨0, 2, extendPacket1 0x532b⟩,
      ⟨0, 3, extendPacket1 0x660⟩,
      ⟨0, 4, extendPacket1 0x534a⟩,
      ⟨0, 5, extendPacket1 0x468a⟩,
      ⟨1, 3, extendPacket1 0xf43⟩,
      ⟨1, 4, extendPacket1 0x942⟩,
      ⟨1, 5, extendPacket1 0xf22⟩,
      ⟨2, 3, extendPacket1 0x1d48⟩,
      ⟨2, 5, extendPacket1 0x601⟩,
      ⟨3, 4, extendPacket1 0x120b⟩,
      ⟨3, 5, extendPacket1 0x1ab⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x46, extendPacket1 0x3, extendPacket1 0x1e⟩,
      ⟨extendPacket1 0x2a, extendPacket1 0x5, extendPacket1 0x1806⟩,
      ⟨extendPacket1 0x4, extendPacket1 0x12, extendPacket1 0x1818⟩], [
      ⟨0, 1, extendPacket1 0x13be⟩,
      ⟨0, 2, extendPacket1 0x1b2e⟩,
      ⟨0, 3, extendPacket1 0x2140⟩,
      ⟨0, 4, extendPacket1 0x13c1⟩,
      ⟨1, 2, extendPacket1 0x923⟩,
      ⟨1, 3, extendPacket1 0x2140⟩,
      ⟨1, 4, extendPacket1 0x95a⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x6, extendPacket1 0x23, extendPacket1 0x1e00⟩,
      ⟨extendPacket1 0x8, extendPacket1 0x24, extendPacket1 0x1e00⟩], [
      ⟨0, 1, extendPacket1 0x13a0⟩,
      ⟨0, 2, extendPacket1 0x1b28⟩,
      ⟨0, 5, extendPacket1 0x601⟩,
      ⟨1, 2, extendPacket1 0x923⟩,
      ⟨1, 5, extendPacket1 0x601⟩,
      ⟨2, 5, extendPacket1 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x2, extendPacket1 0x31, extendPacket1 0x66⟩,
      ⟨extendPacket1 0xc, extendPacket1 0x36, extendPacket1 0x330⟩,
      ⟨extendPacket1 0x13, extendPacket1 0x39, extendPacket1 0x303⟩,
      ⟨extendPacket1 0x57, extendPacket1 0xb, extendPacket1 0x55⟩], [
      ⟨0, 1, extendPacket1 0x1b5⟩,
      ⟨0, 3, extendPacket1 0x32e6⟩,
      ⟨0, 4, extendPacket1 0x126c⟩,
      ⟨0, 5, extendPacket1 0x120d⟩,
      ⟨1, 2, extendPacket1 0x1213⟩,
      ⟨1, 3, extendPacket1 0x2fd1⟩,
      ⟨1, 4, extendPacket1 0x1b3⟩,
      ⟨1, 5, extendPacket1 0x7b2⟩,
      ⟨2, 3, extendPacket1 0x1d48⟩,
      ⟨2, 4, extendPacket1 0x61⟩,
      ⟨2, 5, extendPacket1 0x601⟩,
      ⟨3, 4, extendPacket1 0x13c1⟩,
      ⟨3, 5, extendPacket1 0x13c1⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_669
