import Levine.ChartWalshData.SignedPivot4_4330Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot4_4330

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 8 0 [0x63], 7, ![
    ⟨extendPacket3 0x31, extendPacket3 0x5401⟩,
    ⟨extendPacket3 0x94, extendPacket3 0x4048⟩,
    ⟨extendPacket3 0x8, extendPacket3 0x7f80⟩,
    ⟨extendPacket3 0x60, extendPacket3 0x504⟩,
    ⟨extendPacket3 0xa2, extendPacket3 0x5f02⟩,
    ⟨extendPacket3 0x70, extendPacket3 0x510⟩,
    ⟨extendPacket3 0xe0, extendPacket3 0x3d20⟩], [
    ⟨16, [
      ⟨extendPacket3 0xa5, extendPacket3 0x3, extendPacket3 0x1441⟩,
      ⟨extendPacket3 0xf, extendPacket3 0x17, extendPacket3 0x4c8⟩,
      ⟨extendPacket3 0x18, extendPacket3 0x2c, extendPacket3 0x7800⟩,
      ⟨extendPacket3 0x17, extendPacket3 0x3b, extendPacket3 0x4803⟩,
      ⟨extendPacket3 0xba, extendPacket3 0x3c, extendPacket3 0x2094⟩,
      ⟨extendPacket3 0x2e, extendPacket3 0x3e, extendPacket3 0x1e⟩], [
      ⟨0, 1, extendPacket3 0x5028⟩,
      ⟨0, 2, extendPacket3 0x1cb6⟩,
      ⟨0, 3, extendPacket3 0x408b⟩,
      ⟨0, 4, extendPacket3 0x4b7⟩,
      ⟨0, 5, extendPacket3 0x408b⟩,
      ⟨1, 2, extendPacket3 0x49d7⟩,
      ⟨1, 3, extendPacket3 0x413d⟩,
      ⟨1, 4, extendPacket3 0x4175⟩,
      ⟨1, 5, extendPacket3 0x413d⟩,
      ⟨2, 3, extendPacket3 0x10a3⟩,
      ⟨2, 4, extendPacket3 0x2802⟩,
      ⟨2, 5, extendPacket3 0x10a3⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x93, extendPacket3 0x11, extendPacket3 0x303⟩,
      ⟨extendPacket3 0x14, extendPacket3 0x4a, extendPacket3 0x6060⟩,
      ⟨extendPacket3 0x1c, extendPacket3 0x4e, extendPacket3 0x1e0⟩,
      ⟨extendPacket3 0x2d, extendPacket3 0x4f, extendPacket3 0x285⟩,
      ⟨extendPacket3 0x22, extendPacket3 0x58, extendPacket3 0x6006⟩], [
      ⟨0, 1, extendPacket3 0x4b7⟩,
      ⟨0, 2, extendPacket3 0x408b⟩,
      ⟨0, 3, extendPacket3 0x4b7⟩,
      ⟨0, 4, extendPacket3 0x408b⟩,
      ⟨0, 6, extendPacket3 0x501⟩,
      ⟨1, 2, extendPacket3 0x6656⟩,
      ⟨1, 3, extendPacket3 0x1b6⟩,
      ⟨2, 3, extendPacket3 0x635⟩,
      ⟨2, 4, extendPacket3 0x334⟩,
      ⟨2, 6, extendPacket3 0x635⟩,
      ⟨3, 4, extendPacket3 0x1b6⟩,
      ⟨4, 6, extendPacket3 0x2116⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x51, extendPacket3 0x9, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x7, extendPacket3 0x13, extendPacket3 0x410a⟩,
      ⟨extendPacket3 0x41, extendPacket3 0x21, extendPacket3 0x1111⟩,
      ⟨extendPacket3 0x26, extendPacket3 0x3a, extendPacket3 0x1e⟩], [
      ⟨0, 1, extendPacket3 0x443c⟩,
      ⟨0, 3, extendPacket3 0x1115⟩,
      ⟨0, 4, extendPacket3 0x458a⟩,
      ⟨0, 5, extendPacket3 0x549f⟩,
      ⟨1, 2, extendPacket3 0x501⟩,
      ⟨1, 3, extendPacket3 0x413d⟩,
      ⟨1, 5, extendPacket3 0x413d⟩,
      ⟨2, 4, extendPacket3 0x501⟩,
      ⟨2, 5, extendPacket3 0x501⟩,
      ⟨3, 4, extendPacket3 0x1b6⟩,
      ⟨3, 5, extendPacket3 0x1b6⟩,
      ⟨4, 5, extendPacket3 0x1b6⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x8, extendPacket3 0x4, extendPacket3 0x5280⟩,
      ⟨extendPacket3 0x21, extendPacket3 0x29, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x29, extendPacket3 0x2d, extendPacket3 0x285⟩], [
      ⟨0, 2, extendPacket3 0x57ab⟩,
      ⟨0, 3, extendPacket3 0x458a⟩,
      ⟨0, 5, extendPacket3 0x5028⟩,
      ⟨2, 3, extendPacket3 0x1696⟩,
      ⟨2, 5, extendPacket3 0x282⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1f, extendPacket3 0x3f, extendPacket3 0x2409⟩,
      ⟨extendPacket3 0x25, extendPacket3 0x4b, extendPacket3 0x2409⟩], [
      ⟨0, 2, extendPacket3 0x413d⟩,
      ⟨0, 4, extendPacket3 0x413d⟩,
      ⟨0, 5, extendPacket3 0x5529⟩,
      ⟨0, 6, extendPacket3 0x501⟩,
      ⟨1, 2, extendPacket3 0x413d⟩,
      ⟨1, 4, extendPacket3 0x413d⟩,
      ⟨1, 5, extendPacket3 0x408b⟩,
      ⟨1, 6, extendPacket3 0x408b⟩,
      ⟨2, 4, extendPacket3 0x501⟩,
      ⟨2, 5, extendPacket3 0x3003⟩,
      ⟨2, 6, extendPacket3 0x631f⟩,
      ⟨4, 6, extendPacket3 0x2394⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0xc, extendPacket3 0x66, extendPacket3 0x780⟩,
      ⟨extendPacket3 0xf4, extendPacket3 0xa, extendPacket3 0x4444⟩,
      ⟨extendPacket3 0xc5, extendPacket3 0xb, extendPacket3 0x1144⟩,
      ⟨extendPacket3 0x68, extendPacket3 0xc, extendPacket3 0x5280⟩], [
      ⟨0, 1, extendPacket3 0x5060⟩,
      ⟨0, 2, extendPacket3 0x5028⟩,
      ⟨0, 3, extendPacket3 0x1b6⟩,
      ⟨1, 2, extendPacket3 0x282⟩,
      ⟨2, 3, extendPacket3 0x783⟩,
      ⟨2, 5, extendPacket3 0x783⟩,
      ⟨2, 6, extendPacket3 0x783⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x42, extendPacket3 0x50, extendPacket3 0x2222⟩,
      ⟨extendPacket3 0x2a, extendPacket3 0x5c, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x39, extendPacket3 0x5, extendPacket3 0x2a80⟩], [
      ⟨0, 2, extendPacket3 0x2a80⟩,
      ⟨2, 3, extendPacket3 0x282⟩,
      ⟨2, 4, extendPacket3 0xb96⟩,
      ⟨2, 6, extendPacket3 0x29b4⟩,
      ⟨3, 4, extendPacket3 0x282⟩,
      ⟨3, 6, extendPacket3 0x8a2⟩,
      ⟨4, 6, extendPacket3 0x2394⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x13, extendPacket3 0x59, extendPacket3 0x1122⟩,
      ⟨extendPacket3 0x1b, extendPacket3 0x5d, extendPacket3 0x8a2⟩,
      ⟨extendPacket3 0x9c, extendPacket3 0x6, extendPacket3 0x1980⟩], [
      ⟨0, 1, extendPacket3 0x1414⟩,
      ⟨0, 2, extendPacket3 0x1cb6⟩,
      ⟨0, 3, extendPacket3 0x15a2⟩,
      ⟨0, 4, extendPacket3 0x1414⟩,
      ⟨0, 6, extendPacket3 0x1414⟩,
      ⟨1, 2, extendPacket3 0xda3⟩,
      ⟨2, 3, extendPacket3 0xda3⟩,
      ⟨2, 4, extendPacket3 0xda3⟩,
      ⟨2, 6, extendPacket3 0xda3⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x4, extendPacket3 0x62, extendPacket3 0x1818⟩,
      ⟨extendPacket3 0x3, extendPacket3 0x71, extendPacket3 0x1111⟩,
      ⟨extendPacket3 0xad, extendPacket3 0x7, extendPacket3 0x909⟩], [
      ⟨0, 1, extendPacket3 0x549f⟩,
      ⟨0, 2, extendPacket3 0x4829⟩,
      ⟨0, 4, extendPacket3 0x1115⟩,
      ⟨0, 5, extendPacket3 0x413d⟩,
      ⟨0, 6, extendPacket3 0x408b⟩,
      ⟨1, 2, extendPacket3 0x443c⟩,
      ⟨1, 5, extendPacket3 0x413d⟩,
      ⟨1, 6, extendPacket3 0x408b⟩,
      ⟨2, 5, extendPacket3 0xa20⟩,
      ⟨2, 6, extendPacket3 0x914⟩,
      ⟨4, 5, extendPacket3 0x334⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4330
