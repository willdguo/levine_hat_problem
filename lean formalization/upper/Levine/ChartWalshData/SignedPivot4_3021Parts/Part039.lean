import Levine.ChartWalshData.SignedPivot4_3021Parts.Part038

namespace Levine.ChartWalshPrice.SignedPivot4_3021

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket6 0x11, extendPacket6 0x5541⟩,
    ⟨extendPacket6 0x62, extendPacket6 0x6502⟩,
    ⟨extendPacket6 0xb4, extendPacket6 0x5108⟩,
    ⟨extendPacket6 0xc8, extendPacket6 0x5580⟩,
    ⟨extendPacket6 0x80, extendPacket6 0x2904⟩,
    ⟨extendPacket6 0x20, extendPacket6 0x60⟩,
    ⟨extendPacket6 0x90, extendPacket6 0x2910⟩,
    ⟨extendPacket6 0xc0, extendPacket6 0x2a00⟩], [
    ⟨16, [
      ⟨extendPacket6 0x73, extendPacket6 0x3, extendPacket6 0x3003⟩,
      ⟨extendPacket6 0xc8, extendPacket6 0x8, extendPacket6 0x5500⟩,
      ⟨extendPacket6 0x25, extendPacket6 0x15, extendPacket6 0x2d00⟩,
      ⟨extendPacket6 0x47, extendPacket6 0x17, extendPacket6 0x4803⟩], [
      ⟨0, 1, extendPacket6 0x7214⟩,
      ⟨0, 2, extendPacket6 0x4597⟩,
      ⟨0, 3, extendPacket6 0x551e⟩,
      ⟨0, 4, extendPacket6 0x6781⟩,
      ⟨1, 2, extendPacket6 0x2216⟩,
      ⟨1, 4, extendPacket6 0x2802⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x42, extendPacket6 0x22, extendPacket6 0x2442⟩,
      ⟨extendPacket6 0x5c, extendPacket6 0x2c, extendPacket6 0x4c8⟩,
      ⟨extendPacket6 0x4d, extendPacket6 0x2d, extendPacket6 0x1089⟩,
      ⟨extendPacket6 0x2f, extendPacket6 0x2f, extendPacket6 0x3003⟩], [
      ⟨0, 1, extendPacket6 0x276b⟩,
      ⟨0, 2, extendPacket6 0x1fe⟩,
      ⟨0, 3, extendPacket6 0x4e2⟩,
      ⟨1, 2, extendPacket6 0x3783⟩,
      ⟨1, 3, extendPacket6 0x2216⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x53, extendPacket6 0x23, extendPacket6 0x3003⟩,
      ⟨extendPacket6 0x14, extendPacket6 0x34, extendPacket6 0x1860⟩,
      ⟨extendPacket6 0x5, extendPacket6 0x35, extendPacket6 0x2805⟩,
      ⟨extendPacket6 0xa, extendPacket6 0x3a, extendPacket6 0x66⟩], [
      ⟨0, 1, extendPacket6 0x19f⟩,
      ⟨0, 2, extendPacket6 0x1595⟩,
      ⟨0, 4, extendPacket6 0xe97⟩,
      ⟨1, 2, extendPacket6 0x2695⟩,
      ⟨1, 3, extendPacket6 0x1116⟩,
      ⟨1, 4, extendPacket6 0x2216⟩,
      ⟨1, 5, extendPacket6 0x61⟩,
      ⟨2, 4, extendPacket6 0x1116⟩,
      ⟨2, 5, extendPacket6 0x61⟩,
      ⟨3, 4, extendPacket6 0x51c⟩,
      ⟨3, 5, extendPacket6 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1b, extendPacket6 0x3b, extendPacket6 0x4c80⟩,
      ⟨extendPacket6 0x24, extendPacket6 0x44, extendPacket6 0x7800⟩,
      ⟨extendPacket6 0x49, extendPacket6 0x49, extendPacket6 0x20c1⟩,
      ⟨extendPacket6 0x1, extendPacket6 0x51, extendPacket6 0x1441⟩], [
      ⟨0, 1, extendPacket6 0x7708⟩,
      ⟨0, 2, extendPacket6 0x5002⟩,
      ⟨0, 3, extendPacket6 0x4469⟩,
      ⟨0, 4, extendPacket6 0x4469⟩,
      ⟨0, 5, extendPacket6 0x4408⟩,
      ⟨0, 6, extendPacket6 0x4b00⟩,
      ⟨1, 2, extendPacket6 0x3300⟩,
      ⟨1, 3, extendPacket6 0x2389⟩,
      ⟨1, 4, extendPacket6 0xf08⟩,
      ⟨2, 4, extendPacket6 0x1b02⟩,
      ⟨3, 4, extendPacket6 0xb8b⟩,
      ⟨3, 5, extendPacket6 0x19f⟩,
      ⟨3, 6, extendPacket6 0x483⟩,
      ⟨4, 5, extendPacket6 0xb8b⟩,
      ⟨4, 6, extendPacket6 0xb8b⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x11, extendPacket6 0x1, extendPacket6 0x1441⟩,
      ⟨extendPacket6 0xd6, extendPacket6 0x6, extendPacket6 0x140a⟩,
      ⟨extendPacket6 0xf, extendPacket6 0xf, extendPacket6 0x4b⟩], [
      ⟨0, 1, extendPacket6 0x146b⟩,
      ⟨0, 2, extendPacket6 0x146b⟩,
      ⟨0, 3, extendPacket6 0x61⟩,
      ⟨1, 2, extendPacket6 0x1595⟩,
      ⟨1, 3, extendPacket6 0x1116⟩,
      ⟨2, 3, extendPacket6 0x51c⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1e, extendPacket6 0xe, extendPacket6 0x6180⟩,
      ⟨extendPacket6 0x48, extendPacket6 0x18, extendPacket6 0x7800⟩,
      ⟨extendPacket6 0x2a, extendPacket6 0x1a, extendPacket6 0x1980⟩], [
      ⟨0, 1, extendPacket6 0x7214⟩,
      ⟨0, 2, extendPacket6 0x4114⟩,
      ⟨0, 4, extendPacket6 0x6302⟩,
      ⟨1, 2, extendPacket6 0x2695⟩,
      ⟨1, 4, extendPacket6 0x2c81⟩,
      ⟨2, 3, extendPacket6 0x483⟩,
      ⟨3, 4, extendPacket6 0x483⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0xc9, extendPacket6 0x59, extendPacket6 0x55⟩,
      ⟨extendPacket6 0xe, extendPacket6 0x5e, extendPacket6 0x1e⟩,
      ⟨extendPacket6 0x1f, extendPacket6 0x5f, extendPacket6 0x4b⟩], [
      ⟨0, 1, extendPacket6 0x1177⟩,
      ⟨0, 2, extendPacket6 0x57d⟩,
      ⟨0, 4, extendPacket6 0x51c⟩,
      ⟨0, 6, extendPacket6 0x51c⟩,
      ⟨1, 2, extendPacket6 0x1595⟩,
      ⟨1, 4, extendPacket6 0x51c⟩,
      ⟨1, 6, extendPacket6 0x51c⟩,
      ⟨2, 4, extendPacket6 0xa14⟩,
      ⟨2, 6, extendPacket6 0xa14⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3021
