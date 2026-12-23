import Levine.ChartWalshData.SignedPivot3_984Parts.Part025

namespace Levine.ChartWalshPrice.SignedPivot3_984

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 7 0 [], 7, ![
    ⟨extendPacket3 0x31, extendPacket3 0x5001⟩,
    ⟨extendPacket3 0x52, extendPacket3 0x7432⟩,
    ⟨extendPacket3 0x44, extendPacket3 0x6a38⟩,
    ⟨extendPacket3 0x68, extendPacket3 0x6880⟩,
    ⟨extendPacket3 0x10, extendPacket3 0x14⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x1240⟩,
    ⟨extendPacket3 0x60, extendPacket3 0x1700⟩], [
    ⟨16, [
      ⟨extendPacket3 0x16, extendPacket3 0x6, extendPacket3 0x140a⟩,
      ⟨extendPacket3 0x2c, extendPacket3 0xc, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0x1d, extendPacket3 0xd, extendPacket3 0x5280⟩,
      ⟨extendPacket3 0x42, extendPacket3 0x12, extendPacket3 0x4422⟩], [
      ⟨0, 1, extendPacket3 0x51c8⟩,
      ⟨0, 2, extendPacket3 0x5280⟩,
      ⟨0, 3, extendPacket3 0x51c8⟩,
      ⟨0, 4, extendPacket3 0x51c8⟩,
      ⟨1, 2, extendPacket3 0x146b⟩,
      ⟨1, 3, extendPacket3 0x34⟩,
      ⟨1, 4, extendPacket3 0x146b⟩,
      ⟨2, 3, extendPacket3 0x1e⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x3c, extendPacket3 0x1c, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0x19, extendPacket3 0x29, extendPacket3 0x2a80⟩,
      ⟨extendPacket3 0x2, extendPacket3 0x32, extendPacket3 0x6060⟩,
      ⟨extendPacket3 0x14, extendPacket3 0x34, extendPacket3 0x4848⟩], [
      ⟨0, 1, extendPacket3 0x2094⟩,
      ⟨0, 2, extendPacket3 0x356⟩,
      ⟨0, 3, extendPacket3 0x888⟩,
      ⟨1, 2, extendPacket3 0x4b61⟩,
      ⟨1, 3, extendPacket3 0x2828⟩,
      ⟨1, 4, extendPacket3 0x20a0⟩,
      ⟨1, 5, extendPacket3 0x37c⟩,
      ⟨2, 3, extendPacket3 0x888⟩,
      ⟨2, 4, extendPacket3 0x362⟩,
      ⟨2, 5, extendPacket3 0xbde⟩,
      ⟨3, 4, extendPacket3 0x888⟩,
      ⟨3, 5, extendPacket3 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x4d, extendPacket3 0x3d, extendPacket3 0x40a1⟩,
      ⟨extendPacket3 0x47, extendPacket3 0x47, extendPacket3 0x909⟩,
      ⟨extendPacket3 0x8, extendPacket3 0x48, extendPacket3 0x4c80⟩,
      ⟨extendPacket3 0x4c, extendPacket3 0x4c, extendPacket3 0x528⟩], [
      ⟨0, 1, extendPacket3 0x40a1⟩,
      ⟨0, 2, extendPacket3 0x348⟩,
      ⟨0, 3, extendPacket3 0x19cb⟩,
      ⟨0, 4, extendPacket3 0x408b⟩,
      ⟨0, 5, extendPacket3 0x408b⟩,
      ⟨0, 6, extendPacket3 0x43c3⟩,
      ⟨1, 2, extendPacket3 0x4e49⟩,
      ⟨1, 3, extendPacket3 0x115d⟩,
      ⟨1, 5, extendPacket3 0x34⟩,
      ⟨1, 6, extendPacket3 0x37c⟩,
      ⟨2, 3, extendPacket3 0xbde⟩,
      ⟨2, 4, extendPacket3 0x8a2⟩,
      ⟨2, 5, extendPacket3 0x896⟩,
      ⟨2, 6, extendPacket3 0x896⟩,
      ⟨3, 4, extendPacket3 0x888⟩,
      ⟨3, 5, extendPacket3 0x888⟩,
      ⟨3, 6, extendPacket3 0xbc0⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x21, extendPacket3 0x11, extendPacket3 0x5005⟩,
      ⟨extendPacket3 0x6, extendPacket3 0x16, extendPacket3 0x1806⟩,
      ⟨extendPacket3 0x1b, extendPacket3 0x1b, extendPacket3 0x4803⟩], [
      ⟨0, 1, extendPacket3 0x1143⟩,
      ⟨0, 2, extendPacket3 0x51d6⟩,
      ⟨0, 3, extendPacket3 0x4803⟩,
      ⟨0, 4, extendPacket3 0x1e⟩,
      ⟨1, 2, extendPacket3 0x6897⟩,
      ⟨1, 3, extendPacket3 0x2802⟩,
      ⟨1, 4, extendPacket3 0x34⟩,
      ⟨2, 3, extendPacket3 0x2802⟩,
      ⟨2, 4, extendPacket3 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x44, extendPacket3 0x4, extendPacket3 0x6018⟩,
      ⟨extendPacket3 0x49, extendPacket3 0x19, extendPacket3 0x2094⟩,
      ⟨extendPacket3 0xd, extendPacket3 0x1d, extendPacket3 0x408c⟩], [
      ⟨0, 1, extendPacket3 0x2094⟩,
      ⟨0, 2, extendPacket3 0x888⟩,
      ⟨0, 3, extendPacket3 0x5940⟩,
      ⟨0, 4, extendPacket3 0x51c8⟩,
      ⟨1, 3, extendPacket3 0x115d⟩,
      ⟨1, 4, extendPacket3 0x31c9⟩,
      ⟨2, 3, extendPacket3 0x208a⟩,
      ⟨2, 4, extendPacket3 0x1e⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x46, extendPacket3 0x36, extendPacket3 0x1e⟩,
      ⟨extendPacket3 0x9, extendPacket3 0x39, extendPacket3 0x55⟩,
      ⟨extendPacket3 0x1f, extendPacket3 0x3f, extendPacket3 0x4b⟩], [
      ⟨0, 1, extendPacket3 0x408b⟩,
      ⟨0, 2, extendPacket3 0x408b⟩,
      ⟨0, 4, extendPacket3 0x1e⟩,
      ⟨1, 2, extendPacket3 0x5280⟩,
      ⟨1, 3, extendPacket3 0x1e⟩,
      ⟨1, 4, extendPacket3 0x34⟩,
      ⟨1, 5, extendPacket3 0x348⟩,
      ⟨2, 3, extendPacket3 0x1e⟩,
      ⟨2, 4, extendPacket3 0x34⟩,
      ⟨2, 5, extendPacket3 0x1143⟩,
      ⟨3, 4, extendPacket3 0x1e⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xb, extendPacket3 0xb, extendPacket3 0x483⟩,
      ⟨extendPacket3 0x4f, extendPacket3 0xf, extendPacket3 0x483⟩], [
      ⟨0, 2, extendPacket3 0x1143⟩,
      ⟨1, 2, extendPacket3 0x3c43⟩,
      ⟨1, 3, extendPacket3 0x281c⟩,
      ⟨2, 3, extendPacket3 0x2094⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x12, extendPacket3 0x22, extendPacket3 0x6060⟩,
      ⟨extendPacket3 0x4, extendPacket3 0x24, extendPacket3 0x6060⟩], [
      ⟨1, 2, extendPacket3 0x7220⟩,
      ⟨1, 5, extendPacket3 0x348⟩,
      ⟨2, 5, extendPacket3 0x1143⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x4b, extendPacket3 0x2b, extendPacket3 0x483⟩,
      ⟨extendPacket3 0xf, extendPacket3 0x2f, extendPacket3 0x483⟩], [
      ⟨0, 2, extendPacket3 0x1143⟩,
      ⟨1, 2, extendPacket3 0x3c43⟩,
      ⟨1, 3, extendPacket3 0x281c⟩,
      ⟨2, 3, extendPacket3 0x2094⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x3, extendPacket3 0x43, extendPacket3 0x2121⟩,
      ⟨extendPacket3 0x15, extendPacket3 0x45, extendPacket3 0x2121⟩], [
      ⟨0, 1, extendPacket3 0x4095⟩,
      ⟨0, 2, extendPacket3 0x4095⟩,
      ⟨1, 2, extendPacket3 0x6661⟩,
      ⟨1, 6, extendPacket3 0x348⟩,
      ⟨2, 6, extendPacket3 0x502⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x13, extendPacket3 0x53, extendPacket3 0x2121⟩,
      ⟨extendPacket3 0x5, extendPacket3 0x55, extendPacket3 0x2121⟩], [
      ⟨0, 1, extendPacket3 0x4095⟩,
      ⟨0, 2, extendPacket3 0x4095⟩,
      ⟨1, 2, extendPacket3 0x6661⟩,
      ⟨1, 6, extendPacket3 0x348⟩,
      ⟨2, 6, extendPacket3 0x502⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_984
