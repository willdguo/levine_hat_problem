import Levine.ChartWalshData.SignedPivot3_1145Parts.Part043

namespace Levine.ChartWalshPrice.SignedPivot3_1145

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 7 0 0

def packet8 : Section.Packet :=
  ⟨0, masks 7 0 [0x3f], 6, ![
    ⟨extendPacket8 0x11, extendPacket8 0x5561⟩,
    ⟨extendPacket8 0x22, extendPacket8 0x6722⟩,
    ⟨extendPacket8 0x54, extendPacket8 0x6008⟩,
    ⟨extendPacket8 0x40, extendPacket8 0x1844⟩,
    ⟨extendPacket8 0x30, extendPacket8 0x170⟩,
    ⟨extendPacket8 0x68, extendPacket8 0x6680⟩], [
    ⟨16, [
      ⟨extendPacket8 0x14, extendPacket8 0xc, extendPacket8 0x7800⟩,
      ⟨extendPacket8 0x5, extendPacket8 0xd, extendPacket8 0x2409⟩,
      ⟨extendPacket8 0x21, extendPacket8 0x11, extendPacket8 0x4411⟩,
      ⟨extendPacket8 0x6, extendPacket8 0x1e, extendPacket8 0x1818⟩], [
      ⟨0, 1, extendPacket8 0x50e8⟩,
      ⟨0, 2, extendPacket8 0x2409⟩,
      ⟨0, 3, extendPacket8 0x443b⟩,
      ⟨0, 4, extendPacket8 0x443b⟩,
      ⟨1, 2, extendPacket8 0x40b8⟩,
      ⟨1, 3, extendPacket8 0x851⟩,
      ⟨1, 4, extendPacket8 0x20b9⟩,
      ⟨2, 4, extendPacket8 0x20b9⟩,
      ⟨3, 4, extendPacket8 0x1832⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x17, extendPacket8 0x1f, extendPacket8 0x4209⟩,
      ⟨extendPacket8 0x68, extendPacket8 0x20, extendPacket8 0x6600⟩,
      ⟨extendPacket8 0x1e, extendPacket8 0x26, extendPacket8 0x208a⟩,
      ⟨extendPacket8 0xf, extendPacket8 0x27, extendPacket8 0x483⟩], [
      ⟨0, 1, extendPacket8 0x468a⟩,
      ⟨0, 2, extendPacket8 0x4408⟩,
      ⟨0, 3, extendPacket8 0x408b⟩,
      ⟨0, 4, extendPacket8 0x408b⟩,
      ⟨0, 5, extendPacket8 0x408b⟩,
      ⟨1, 3, extendPacket8 0x2208⟩,
      ⟨1, 4, extendPacket8 0x2208⟩,
      ⟨1, 5, extendPacket8 0x2208⟩,
      ⟨2, 3, extendPacket8 0x208a⟩,
      ⟨2, 4, extendPacket8 0x208a⟩,
      ⟨2, 5, extendPacket8 0x2208⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xa, extendPacket8 0x2a, extendPacket8 0x10c2⟩,
      ⟨extendPacket8 0x1b, extendPacket8 0x2b, extendPacket8 0x483⟩,
      ⟨extendPacket8 0xc, extendPacket8 0x34, extendPacket8 0x4c8⟩,
      ⟨extendPacket8 0x1d, extendPacket8 0x35, extendPacket8 0x1089⟩], [
      ⟨0, 1, extendPacket8 0x343f⟩,
      ⟨0, 2, extendPacket8 0x3459⟩,
      ⟨0, 3, extendPacket8 0x14d3⟩,
      ⟨0, 4, extendPacket8 0x1063⟩,
      ⟨1, 4, extendPacket8 0x4e5⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x11, extendPacket8 0x1, extendPacket8 0x1441⟩,
      ⟨extendPacket8 0x12, extendPacket8 0x12, extendPacket8 0x2442⟩,
      ⟨extendPacket8 0x3, extendPacket8 0x13, extendPacket8 0x3003⟩], [
      ⟨0, 1, extendPacket8 0x343f⟩,
      ⟨0, 4, extendPacket8 0x1063⟩,
      ⟨1, 4, extendPacket8 0x4e5⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x18, extendPacket8 0x38, extendPacket8 0x6600⟩,
      ⟨extendPacket8 0x45, extendPacket8 0x5, extendPacket8 0x2409⟩,
      ⟨extendPacket8 0x67, extendPacket8 0x7, extendPacket8 0x4209⟩], [
      ⟨0, 1, extendPacket8 0x4209⟩,
      ⟨0, 2, extendPacket8 0x6482⟩,
      ⟨0, 3, extendPacket8 0x4408⟩,
      ⟨0, 4, extendPacket8 0x4408⟩,
      ⟨0, 5, extendPacket8 0x4408⟩,
      ⟨1, 2, extendPacket8 0x2208⟩,
      ⟨1, 3, extendPacket8 0x2208⟩,
      ⟨1, 4, extendPacket8 0x2208⟩,
      ⟨1, 5, extendPacket8 0x2208⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x9, extendPacket8 0x39, extendPacket8 0x2805⟩,
      ⟨extendPacket8 0x33, extendPacket8 0x3, extendPacket8 0x3003⟩,
      ⟨extendPacket8 0x36, extendPacket8 0xe, extendPacket8 0x1806⟩], [
      ⟨0, 1, extendPacket8 0x667⟩,
      ⟨0, 2, extendPacket8 0x1036⟩,
      ⟨0, 3, extendPacket8 0x1867⟩,
      ⟨0, 4, extendPacket8 0x1063⟩,
      ⟨0, 5, extendPacket8 0x601⟩,
      ⟨1, 2, extendPacket8 0x33⟩,
      ⟨1, 3, extendPacket8 0x288e⟩,
      ⟨1, 4, extendPacket8 0x20ec⟩,
      ⟨1, 5, extendPacket8 0x2409⟩,
      ⟨2, 3, extendPacket8 0x804⟩,
      ⟨3, 4, extendPacket8 0x1867⟩,
      ⟨3, 5, extendPacket8 0x804⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1145
