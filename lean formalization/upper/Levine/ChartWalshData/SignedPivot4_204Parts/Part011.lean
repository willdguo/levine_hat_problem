import Levine.ChartWalshData.SignedPivot4_204Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 0 0

def packet7 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket7 0xf1, extendPacket7 0x3e41⟩,
    ⟨extendPacket7 0x92, extendPacket7 0xc02⟩,
    ⟨extendPacket7 0xa4, extendPacket7 0x1208⟩,
    ⟨extendPacket7 0xc8, extendPacket7 0x1480⟩,
    ⟨extendPacket7 0x10, extendPacket7 0x4⟩,
    ⟨extendPacket7 0x20, extendPacket7 0x10⟩,
    ⟨extendPacket7 0x80, extendPacket7 0x6a60⟩,
    ⟨extendPacket7 0xc0, extendPacket7 0x6b00⟩], [
    ⟨16, [
      ⟨extendPacket7 0xb4, extendPacket7 0x14, extendPacket7 0x120c⟩,
      ⟨extendPacket7 0x26, extendPacket7 0x16, extendPacket7 0xc0c⟩,
      ⟨extendPacket7 0x1f, extendPacket7 0x1f, extendPacket7 0x4c8⟩,
      ⟨extendPacket7 0xb2, extendPacket7 0x22, extendPacket7 0xc12⟩,
      ⟨extendPacket7 0x19, extendPacket7 0x29, extendPacket7 0x891⟩,
      ⟨extendPacket7 0xa2, extendPacket7 0x32, extendPacket7 0xc12⟩,
      ⟨extendPacket7 0x94, extendPacket7 0x34, extendPacket7 0x120c⟩,
      ⟨extendPacket7 0x9, extendPacket7 0x39, extendPacket7 0x55⟩,
      ⟨extendPacket7 0x12, extendPacket7 0x42, extendPacket7 0x6600⟩,
      ⟨extendPacket7 0x7, extendPacket7 0x87, extendPacket7 0x303⟩,
      ⟨extendPacket7 0x21, extendPacket7 0x91, extendPacket7 0x505⟩,
      ⟨extendPacket7 0x2e, extendPacket7 0x9e, extendPacket7 0x6006⟩], [
      ⟨0, 1, extendPacket7 0xa6b⟩,
      ⟨0, 2, extendPacket7 0x268b⟩,
      ⟨0, 3, extendPacket7 0x2b4a⟩,
      ⟨0, 4, extendPacket7 0x26ea⟩,
      ⟨0, 5, extendPacket7 0x1d48⟩,
      ⟨0, 6, extendPacket7 0x6482⟩,
      ⟨0, 7, extendPacket7 0x6482⟩,
      ⟨1, 3, extendPacket7 0x483⟩,
      ⟨1, 7, extendPacket7 0x329⟩,
      ⟨2, 3, extendPacket7 0x7aa⟩,
      ⟨2, 5, extendPacket7 0x329⟩,
      ⟨2, 6, extendPacket7 0x4141⟩,
      ⟨2, 7, extendPacket7 0x923⟩,
      ⟨3, 4, extendPacket7 0x483⟩,
      ⟨3, 5, extendPacket7 0x483⟩,
      ⟨3, 6, extendPacket7 0x4141⟩,
      ⟨4, 6, extendPacket7 0x4141⟩,
      ⟨4, 7, extendPacket7 0x329⟩,
      ⟨6, 7, extendPacket7 0x4209⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x2b, extendPacket7 0x4b, extendPacket7 0x483⟩,
      ⟨extendPacket7 0x34, extendPacket7 0x54, extendPacket7 0x6060⟩,
      ⟨extendPacket7 0xd, extendPacket7 0x5d, extendPacket7 0x2a8⟩,
      ⟨extendPacket7 0x22, extendPacket7 0x72, extendPacket7 0x66⟩,
      ⟨extendPacket7 0x2d, extendPacket7 0x7d, extendPacket7 0x2d⟩,
      ⟨extendPacket7 0x27, extendPacket7 0xa7, extendPacket7 0x303⟩,
      ⟨extendPacket7 0x1, extendPacket7 0xb1, extendPacket7 0x505⟩,
      ⟨extendPacket7 0xe, extendPacket7 0xbe, extendPacket7 0x6006⟩], [
      ⟨0, 1, extendPacket7 0x2140⟩,
      ⟨0, 2, extendPacket7 0xda0⟩,
      ⟨0, 3, extendPacket7 0x2b4a⟩,
      ⟨0, 5, extendPacket7 0x2121⟩,
      ⟨0, 6, extendPacket7 0x6482⟩,
      ⟨0, 7, extendPacket7 0x6482⟩,
      ⟨1, 3, extendPacket7 0xda0⟩,
      ⟨1, 5, extendPacket7 0x483⟩,
      ⟨1, 6, extendPacket7 0x4120⟩,
      ⟨1, 7, extendPacket7 0x329⟩,
      ⟨2, 3, extendPacket7 0x483⟩,
      ⟨2, 5, extendPacket7 0x329⟩,
      ⟨2, 6, extendPacket7 0x61⟩,
      ⟨2, 7, extendPacket7 0x923⟩,
      ⟨3, 4, extendPacket7 0x483⟩,
      ⟨3, 6, extendPacket7 0x4141⟩,
      ⟨4, 7, extendPacket7 0x329⟩,
      ⟨5, 6, extendPacket7 0x4141⟩,
      ⟨6, 7, extendPacket7 0x4209⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x36, extendPacket7 0x6, extendPacket7 0xa0a⟩,
      ⟨extendPacket7 0xc7, extendPacket7 0x7, extendPacket7 0x4b⟩,
      ⟨extendPacket7 0x39, extendPacket7 0x9, extendPacket7 0x20c1⟩,
      ⟨extendPacket7 0xc0, extendPacket7 0x80, extendPacket7 0x4b00⟩,
      ⟨extendPacket7 0x8, extendPacket7 0x88, extendPacket7 0x6180⟩], [
      ⟨0, 1, extendPacket7 0x1723⟩,
      ⟨0, 2, extendPacket7 0xa6b⟩,
      ⟨0, 3, extendPacket7 0xe89⟩,
      ⟨0, 6, extendPacket7 0x4c80⟩,
      ⟨0, 7, extendPacket7 0x6e88⟩,
      ⟨1, 3, extendPacket7 0x1d29⟩,
      ⟨1, 6, extendPacket7 0xdc1⟩,
      ⟨3, 6, extendPacket7 0x4141⟩,
      ⟨3, 7, extendPacket7 0x7aa⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x16, extendPacket7 0x26, extendPacket7 0x1e00⟩,
      ⟨extendPacket7 0x2f, extendPacket7 0x2f, extendPacket7 0x483⟩,
      ⟨extendPacket7 0x24, extendPacket7 0x44, extendPacket7 0x7800⟩,
      ⟨extendPacket7 0x17, extendPacket7 0x97, extendPacket7 0x303⟩,
      ⟨extendPacket7 0x28, extendPacket7 0xa8, extendPacket7 0x6180⟩], [
      ⟨0, 1, extendPacket7 0x348⟩,
      ⟨0, 2, extendPacket7 0x2ce0⟩,
      ⟨0, 3, extendPacket7 0x2fc9⟩,
      ⟨0, 4, extendPacket7 0x483⟩,
      ⟨0, 5, extendPacket7 0x3c69⟩,
      ⟨0, 6, extendPacket7 0x3602⟩,
      ⟨0, 7, extendPacket7 0x2121⟩,
      ⟨1, 3, extendPacket7 0x19aa⟩,
      ⟨1, 4, extendPacket7 0x483⟩,
      ⟨1, 5, extendPacket7 0x483⟩,
      ⟨1, 6, extendPacket7 0xdc1⟩,
      ⟨1, 7, extendPacket7 0x7aa⟩,
      ⟨2, 3, extendPacket7 0x483⟩,
      ⟨2, 6, extendPacket7 0x4141⟩,
      ⟨2, 7, extendPacket7 0x923⟩,
      ⟨3, 6, extendPacket7 0x4141⟩,
      ⟨3, 7, extendPacket7 0x7aa⟩,
      ⟨4, 7, extendPacket7 0x329⟩,
      ⟨5, 6, extendPacket7 0x4141⟩,
      ⟨5, 7, extendPacket7 0x329⟩,
      ⟨6, 7, extendPacket7 0x4209⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x1d, extendPacket7 0x4d, extendPacket7 0x5280⟩,
      ⟨extendPacket7 0x2, extendPacket7 0x52, extendPacket7 0x6600⟩,
      ⟨extendPacket7 0x11, extendPacket7 0xa1, extendPacket7 0x5500⟩,
      ⟨extendPacket7 0x38, extendPacket7 0xb8, extendPacket7 0x6180⟩], [
      ⟨0, 1, extendPacket7 0x2fa8⟩,
      ⟨0, 2, extendPacket7 0x1742⟩,
      ⟨0, 3, extendPacket7 0x31a8⟩,
      ⟨0, 5, extendPacket7 0x31a8⟩,
      ⟨0, 6, extendPacket7 0x3c08⟩,
      ⟨0, 7, extendPacket7 0x31a8⟩,
      ⟨1, 6, extendPacket7 0x4c80⟩,
      ⟨2, 3, extendPacket7 0x483⟩,
      ⟨2, 6, extendPacket7 0x4141⟩,
      ⟨3, 4, extendPacket7 0x483⟩,
      ⟨3, 5, extendPacket7 0x483⟩,
      ⟨3, 6, extendPacket7 0x483⟩,
      ⟨3, 7, extendPacket7 0x7aa⟩,
      ⟨4, 7, extendPacket7 0x329⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x3b, extendPacket7 0x5b, extendPacket7 0x4803⟩,
      ⟨extendPacket7 0x32, extendPacket7 0x62, extendPacket7 0x6060⟩,
      ⟨extendPacket7 0x4, extendPacket7 0x64, extendPacket7 0x1860⟩,
      ⟨extendPacket7 0x23, extendPacket7 0xc3, extendPacket7 0x3003⟩], [
      ⟨0, 1, extendPacket7 0xda0⟩,
      ⟨0, 2, extendPacket7 0xda0⟩,
      ⟨0, 3, extendPacket7 0x1e61⟩,
      ⟨0, 4, extendPacket7 0xdc1⟩,
      ⟨0, 5, extendPacket7 0x38ea⟩,
      ⟨0, 7, extendPacket7 0x740b⟩,
      ⟨1, 3, extendPacket7 0x140a⟩,
      ⟨1, 4, extendPacket7 0x483⟩,
      ⟨1, 6, extendPacket7 0x61⟩,
      ⟨1, 7, extendPacket7 0x483⟩,
      ⟨2, 3, extendPacket7 0x1723⟩,
      ⟨2, 6, extendPacket7 0x61⟩,
      ⟨3, 6, extendPacket7 0x4141⟩,
      ⟨4, 6, extendPacket7 0x4141⟩,
      ⟨5, 6, extendPacket7 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xb, extendPacket7 0x6b, extendPacket7 0x4c80⟩,
      ⟨extendPacket7 0x3d, extendPacket7 0x6d, extendPacket7 0x1089⟩,
      ⟨extendPacket7 0x14, extendPacket7 0x74, extendPacket7 0x7800⟩,
      ⟨extendPacket7 0x15, extendPacket7 0xc5, extendPacket7 0x2409⟩], [
      ⟨0, 2, extendPacket7 0x1742⟩,
      ⟨0, 3, extendPacket7 0x61⟩,
      ⟨0, 4, extendPacket7 0x38ea⟩,
      ⟨0, 5, extendPacket7 0x268b⟩,
      ⟨0, 6, extendPacket7 0x4c80⟩,
      ⟨0, 7, extendPacket7 0x268b⟩,
      ⟨1, 3, extendPacket7 0xda0⟩,
      ⟨1, 6, extendPacket7 0x4c80⟩,
      ⟨2, 3, extendPacket7 0x1089⟩,
      ⟨2, 5, extendPacket7 0x329⟩,
      ⟨2, 6, extendPacket7 0x4141⟩,
      ⟨2, 7, extendPacket7 0xa0a⟩,
      ⟨3, 6, extendPacket7 0x4141⟩,
      ⟨4, 6, extendPacket7 0x4141⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x29, extendPacket7 0x19, extendPacket7 0x20c1⟩,
      ⟨extendPacket7 0x31, extendPacket7 0x81, extendPacket7 0x4141⟩,
      ⟨extendPacket7 0x18, extendPacket7 0x98, extendPacket7 0x6180⟩], [
      ⟨0, 1, extendPacket7 0x1d48⟩,
      ⟨0, 3, extendPacket7 0xe89⟩,
      ⟨0, 4, extendPacket7 0x329⟩,
      ⟨0, 6, extendPacket7 0x4c80⟩,
      ⟨0, 7, extendPacket7 0x25c3⟩,
      ⟨1, 3, extendPacket7 0x1d29⟩,
      ⟨1, 6, extendPacket7 0xdc1⟩,
      ⟨3, 6, extendPacket7 0x4141⟩,
      ⟨3, 7, extendPacket7 0x7aa⟩,
      ⟨4, 6, extendPacket7 0x4141⟩,
      ⟨4, 7, extendPacket7 0x329⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x6, extendPacket7 0x36, extendPacket7 0x140a⟩,
      ⟨extendPacket7 0x3f, extendPacket7 0x3f, extendPacket7 0x3480⟩,
      ⟨extendPacket7 0x1e, extendPacket7 0xae, extendPacket7 0x208a⟩], [
      ⟨0, 2, extendPacket7 0x1e00⟩,
      ⟨0, 3, extendPacket7 0xda0⟩,
      ⟨0, 4, extendPacket7 0x2208⟩,
      ⟨0, 7, extendPacket7 0x2208⟩,
      ⟨1, 3, extendPacket7 0x923⟩,
      ⟨1, 4, extendPacket7 0x483⟩,
      ⟨1, 7, extendPacket7 0x483⟩,
      ⟨2, 3, extendPacket7 0x140a⟩,
      ⟨2, 4, extendPacket7 0x329⟩,
      ⟨2, 7, extendPacket7 0xa0a⟩,
      ⟨3, 4, extendPacket7 0x483⟩,
      ⟨3, 7, extendPacket7 0x483⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xf, extendPacket7 0xf, extendPacket7 0x208a⟩,
      ⟨extendPacket7 0x3e, extendPacket7 0x8e, extendPacket7 0x208a⟩], [
      ⟨0, 1, extendPacket7 0x140a⟩,
      ⟨0, 2, extendPacket7 0xa0a⟩,
      ⟨0, 3, extendPacket7 0xda0⟩,
      ⟨0, 7, extendPacket7 0x2208⟩,
      ⟨1, 3, extendPacket7 0x1d29⟩,
      ⟨1, 7, extendPacket7 0x483⟩,
      ⟨2, 7, extendPacket7 0xa0a⟩,
      ⟨3, 7, extendPacket7 0x483⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0xb9, extendPacket7 0x49, extendPacket7 0x40a1⟩,
      ⟨extendPacket7 0x1b, extendPacket7 0x7b, extendPacket7 0x4803⟩,
      ⟨extendPacket7 0x37, extendPacket7 0xb7, extendPacket7 0x942⟩,
      ⟨extendPacket7 0x1a, extendPacket7 0xca, extendPacket7 0x1122⟩,
      ⟨extendPacket7 0x33, extendPacket7 0xd3, extendPacket7 0x3003⟩,
      ⟨extendPacket7 0xab, extendPacket7 0xb, extendPacket7 0x20c1⟩], [
      ⟨0, 1, extendPacket7 0x483⟩,
      ⟨0, 2, extendPacket7 0x4e2⟩,
      ⟨0, 3, extendPacket7 0x3663⟩,
      ⟨0, 4, extendPacket7 0x3602⟩,
      ⟨0, 5, extendPacket7 0x329⟩,
      ⟨0, 6, extendPacket7 0x2b2b⟩,
      ⟨0, 7, extendPacket7 0x2fc9⟩,
      ⟨1, 2, extendPacket7 0x483⟩,
      ⟨1, 3, extendPacket7 0xda0⟩,
      ⟨1, 4, extendPacket7 0x483⟩,
      ⟨1, 6, extendPacket7 0x45a3⟩,
      ⟨1, 7, extendPacket7 0x483⟩,
      ⟨2, 7, extendPacket7 0x923⟩,
      ⟨3, 6, extendPacket7 0x483⟩,
      ⟨3, 7, extendPacket7 0x329⟩,
      ⟨4, 6, extendPacket7 0x4141⟩,
      ⟨4, 7, extendPacket7 0x329⟩,
      ⟨5, 6, extendPacket7 0x4141⟩,
      ⟨5, 7, extendPacket7 0x329⟩,
      ⟨6, 7, extendPacket7 0x329⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x1c, extendPacket7 0xfc, extendPacket7 0x660⟩,
      ⟨extendPacket7 0x55, extendPacket7 0x5, extendPacket7 0x2409⟩,
      ⟨extendPacket7 0xfe, extendPacket7 0xe, extendPacket7 0xa0a⟩,
      ⟨extendPacket7 0xe1, extendPacket7 0x11, extendPacket7 0xa41⟩,
      ⟨extendPacket7 0xda, extendPacket7 0x4a, extendPacket7 0x2222⟩], [
      ⟨0, 1, extendPacket7 0x2208⟩,
      ⟨0, 2, extendPacket7 0x388b⟩,
      ⟨0, 3, extendPacket7 0x3f40⟩,
      ⟨0, 4, extendPacket7 0xdc1⟩,
      ⟨0, 5, extendPacket7 0x7aa⟩,
      ⟨0, 6, extendPacket7 0x6dc0⟩,
      ⟨0, 7, extendPacket7 0x468a⟩,
      ⟨1, 2, extendPacket7 0x7aa⟩,
      ⟨1, 6, extendPacket7 0x923⟩,
      ⟨2, 3, extendPacket7 0x140a⟩,
      ⟨2, 6, extendPacket7 0x61⟩,
      ⟨4, 6, extendPacket7 0x61⟩,
      ⟨5, 6, extendPacket7 0x61⟩,
      ⟨6, 7, extendPacket7 0x61⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x99, extendPacket7 0x69, extendPacket7 0x40a1⟩,
      ⟨extendPacket7 0xee, extendPacket7 0x1e, extendPacket7 0xa0a⟩,
      ⟨extendPacket7 0xe3, extendPacket7 0x43, extendPacket7 0x4803⟩,
      ⟨extendPacket7 0x48, extendPacket7 0x48, extendPacket7 0x2a80⟩,
      ⟨extendPacket7 0xec, extendPacket7 0x4c, extendPacket7 0x2828⟩], [
      ⟨0, 1, extendPacket7 0x146b⟩,
      ⟨0, 2, extendPacket7 0x25a2⟩,
      ⟨0, 3, extendPacket7 0xdc1⟩,
      ⟨0, 4, extendPacket7 0xda0⟩,
      ⟨0, 5, extendPacket7 0x483⟩,
      ⟨0, 6, extendPacket7 0xda0⟩,
      ⟨1, 2, extendPacket7 0x7aa⟩,
      ⟨1, 3, extendPacket7 0x140a⟩,
      ⟨1, 4, extendPacket7 0x483⟩,
      ⟨1, 6, extendPacket7 0x45c2⟩,
      ⟨2, 4, extendPacket7 0x329⟩,
      ⟨2, 6, extendPacket7 0x329⟩,
      ⟨3, 5, extendPacket7 0x483⟩,
      ⟨3, 6, extendPacket7 0x4141⟩,
      ⟨5, 6, extendPacket7 0x4120⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0xa9, extendPacket7 0x59, extendPacket7 0x40a1⟩,
      ⟨extendPacket7 0x2a, extendPacket7 0xfa, extendPacket7 0x10c2⟩,
      ⟨extendPacket7 0x63, extendPacket7 0x3, extendPacket7 0x3003⟩,
      ⟨extendPacket7 0x80, extendPacket7 0x40, extendPacket7 0x6060⟩], [
      ⟨0, 1, extendPacket7 0x388b⟩,
      ⟨0, 3, extendPacket7 0x19cb⟩,
      ⟨0, 4, extendPacket7 0x146b⟩,
      ⟨0, 5, extendPacket7 0x10e8⟩,
      ⟨0, 6, extendPacket7 0x79ab⟩,
      ⟨0, 7, extendPacket7 0x10e8⟩,
      ⟨1, 3, extendPacket7 0x19aa⟩,
      ⟨1, 4, extendPacket7 0x483⟩,
      ⟨1, 5, extendPacket7 0x483⟩,
      ⟨1, 6, extendPacket7 0x942⟩,
      ⟨1, 7, extendPacket7 0x483⟩,
      ⟨3, 5, extendPacket7 0x483⟩,
      ⟨3, 6, extendPacket7 0x4120⟩,
      ⟨3, 7, extendPacket7 0x483⟩,
      ⟨4, 6, extendPacket7 0x4120⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x45, extendPacket7 0x15, extendPacket7 0x2409⟩,
      ⟨extendPacket7 0xd7, extendPacket7 0x17, extendPacket7 0x4b⟩,
      ⟨extendPacket7 0x90, extendPacket7 0x50, extendPacket7 0x6060⟩,
      ⟨extendPacket7 0xa6, extendPacket7 0x56, extendPacket7 0x4422⟩], [
      ⟨0, 1, extendPacket7 0x7cb⟩,
      ⟨0, 2, extendPacket7 0x2140⟩,
      ⟨0, 6, extendPacket7 0x2140⟩,
      ⟨1, 2, extendPacket7 0x329⟩,
      ⟨1, 6, extendPacket7 0x45a3⟩,
      ⟨2, 6, extendPacket7 0x4120⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x2c, extendPacket7 0xcc, extendPacket7 0x1e0⟩,
      ⟨extendPacket7 0x5, extendPacket7 0xd5, extendPacket7 0x2121⟩,
      ⟨extendPacket7 0x9d, extendPacket7 0xd, extendPacket7 0x20c1⟩], [
      ⟨0, 1, extendPacket7 0x1d48⟩,
      ⟨0, 3, extendPacket7 0x2fc9⟩,
      ⟨0, 4, extendPacket7 0x2269⟩,
      ⟨0, 6, extendPacket7 0x2863⟩,
      ⟨0, 7, extendPacket7 0x25c3⟩,
      ⟨1, 3, extendPacket7 0x1d29⟩,
      ⟨1, 6, extendPacket7 0xdc1⟩,
      ⟨3, 6, extendPacket7 0x4e2⟩,
      ⟨3, 7, extendPacket7 0x7aa⟩,
      ⟨4, 6, extendPacket7 0x61⟩,
      ⟨4, 7, extendPacket7 0x329⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0xa, extendPacket7 0xda, extendPacket7 0x10c2⟩,
      ⟨extendPacket7 0x3, extendPacket7 0xe3, extendPacket7 0x3003⟩,
      ⟨extendPacket7 0x8d, extendPacket7 0x1d, extendPacket7 0x20c1⟩], [
      ⟨0, 1, extendPacket7 0x388b⟩,
      ⟨0, 2, extendPacket7 0x25c3⟩,
      ⟨0, 3, extendPacket7 0x388b⟩,
      ⟨0, 4, extendPacket7 0x352b⟩,
      ⟨0, 5, extendPacket7 0x352b⟩,
      ⟨0, 6, extendPacket7 0x6943⟩,
      ⟨0, 7, extendPacket7 0x64e3⟩,
      ⟨1, 3, extendPacket7 0x19aa⟩,
      ⟨1, 4, extendPacket7 0x483⟩,
      ⟨1, 5, extendPacket7 0x483⟩,
      ⟨1, 6, extendPacket7 0xdc1⟩,
      ⟨2, 3, extendPacket7 0x483⟩,
      ⟨3, 6, extendPacket7 0x483⟩,
      ⟨3, 7, extendPacket7 0x483⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x3c, extendPacket7 0xdc, extendPacket7 0x4c8⟩,
      ⟨extendPacket7 0x35, extendPacket7 0xe5, extendPacket7 0x2409⟩,
      ⟨extendPacket7 0x8b, extendPacket7 0x2b, extendPacket7 0x20c1⟩], [
      ⟨0, 1, extendPacket7 0x2c81⟩,
      ⟨0, 2, extendPacket7 0x31c9⟩,
      ⟨0, 3, extendPacket7 0x388b⟩,
      ⟨0, 4, extendPacket7 0x348⟩,
      ⟨0, 5, extendPacket7 0x348⟩,
      ⟨0, 6, extendPacket7 0x6943⟩,
      ⟨0, 7, extendPacket7 0x64e3⟩,
      ⟨1, 3, extendPacket7 0xda0⟩,
      ⟨1, 6, extendPacket7 0xdc1⟩,
      ⟨2, 3, extendPacket7 0x1089⟩,
      ⟨2, 4, extendPacket7 0x329⟩,
      ⟨2, 5, extendPacket7 0x329⟩,
      ⟨3, 4, extendPacket7 0x483⟩,
      ⟨3, 5, extendPacket7 0x483⟩,
      ⟨3, 6, extendPacket7 0x483⟩,
      ⟨3, 7, extendPacket7 0x483⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0x3a, extendPacket7 0xea, extendPacket7 0x10c2⟩,
      ⟨extendPacket7 0x13, extendPacket7 0xf3, extendPacket7 0x3003⟩,
      ⟨extendPacket7 0x9b, extendPacket7 0x3b, extendPacket7 0x20c1⟩], [
      ⟨0, 1, extendPacket7 0x942⟩,
      ⟨0, 3, extendPacket7 0x388b⟩,
      ⟨0, 4, extendPacket7 0x10e8⟩,
      ⟨0, 6, extendPacket7 0x6943⟩,
      ⟨0, 7, extendPacket7 0x64e3⟩,
      ⟨1, 3, extendPacket7 0x923⟩,
      ⟨1, 4, extendPacket7 0x483⟩,
      ⟨1, 6, extendPacket7 0xdc1⟩,
      ⟨3, 4, extendPacket7 0x483⟩,
      ⟨3, 6, extendPacket7 0x483⟩,
      ⟨3, 7, extendPacket7 0x483⟩]⟩,
    ⟨8, [
      ⟨extendPacket7 0xc, extendPacket7 0xec, extendPacket7 0x1e0⟩,
      ⟨extendPacket7 0x25, extendPacket7 0xf5, extendPacket7 0x2121⟩,
      ⟨extendPacket7 0xad, extendPacket7 0x3d, extendPacket7 0x20c1⟩], [
      ⟨0, 1, extendPacket7 0x1d48⟩,
      ⟨0, 3, extendPacket7 0x2fc9⟩,
      ⟨0, 4, extendPacket7 0x7aa⟩,
      ⟨0, 6, extendPacket7 0x2863⟩,
      ⟨0, 7, extendPacket7 0x25c3⟩,
      ⟨1, 3, extendPacket7 0x1d29⟩,
      ⟨1, 6, extendPacket7 0xdc1⟩,
      ⟨3, 4, extendPacket7 0x483⟩,
      ⟨3, 6, extendPacket7 0x4e2⟩,
      ⟨3, 7, extendPacket7 0x7aa⟩,
      ⟨4, 6, extendPacket7 0x61⟩,
      ⟨4, 7, extendPacket7 0x329⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet7_ok : packet7.valid 4 204 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 204 ledger0.rates packet7 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block7 : Section.Block 4 204 := ⟨ledger0, packet7, ⟨packet7_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204


namespace Levine.ChartWalshPrice.SignedPivot4_204

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid7 : Section.Scores.paid block7 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_204
