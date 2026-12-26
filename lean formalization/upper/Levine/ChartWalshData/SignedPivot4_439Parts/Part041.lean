import Levine.ChartWalshData.SignedPivot4_439Parts.Part040

namespace Levine.ChartWalshPrice.SignedPivot4_439

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 8 0 [0xd4], 7, ![
    ⟨extendPacket6 0x51, extendPacket6 0x5401⟩,
    ⟨extendPacket6 0x72, extendPacket6 0x6702⟩,
    ⟨extendPacket6 0x8, extendPacket6 0x7f80⟩,
    ⟨extendPacket6 0x90, extendPacket6 0x644⟩,
    ⟨extendPacket6 0xc0, extendPacket6 0x710⟩,
    ⟨extendPacket6 0xa4, extendPacket6 0x7e08⟩,
    ⟨extendPacket6 0xe0, extendPacket6 0x720⟩], [
    ⟨16, [
      ⟨extendPacket6 0x2b, extendPacket6 0x7, extendPacket6 0x4803⟩,
      ⟨extendPacket6 0x22, extendPacket6 0x1a, extendPacket6 0x6006⟩,
      ⟨extendPacket6 0x2a, extendPacket6 0x1e, extendPacket6 0x1806⟩,
      ⟨extendPacket6 0x1f, extendPacket6 0x2f, extendPacket6 0x3003⟩], [
      ⟨0, 1, extendPacket6 0x2138⟩,
      ⟨0, 2, extendPacket6 0x4d0e⟩,
      ⟨0, 3, extendPacket6 0x601⟩,
      ⟨0, 5, extendPacket6 0x1237⟩,
      ⟨1, 2, extendPacket6 0x2e03⟩,
      ⟨1, 3, extendPacket6 0x468a⟩,
      ⟨1, 4, extendPacket6 0x6001⟩,
      ⟨1, 5, extendPacket6 0x2802⟩,
      ⟨2, 3, extendPacket6 0xa36⟩,
      ⟨2, 4, extendPacket6 0x1801⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x34, extendPacket6 0x28, extendPacket6 0x3048⟩,
      ⟨extendPacket6 0x3c, extendPacket6 0x2c, extendPacket6 0x4c8⟩,
      ⟨extendPacket6 0x35, extendPacket6 0x31, extendPacket6 0x2409⟩,
      ⟨extendPacket6 0x3d, extendPacket6 0x35, extendPacket6 0x1089⟩], [
      ⟨0, 1, extendPacket6 0x2138⟩,
      ⟨0, 2, extendPacket6 0x1089⟩,
      ⟨0, 3, extendPacket6 0x5002⟩,
      ⟨0, 4, extendPacket6 0x4586⟩,
      ⟨1, 2, extendPacket6 0x601⟩,
      ⟨1, 3, extendPacket6 0x6600⟩,
      ⟨1, 4, extendPacket6 0x6001⟩,
      ⟨2, 3, extendPacket6 0x2fa⟩,
      ⟨2, 4, extendPacket6 0x1089⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x17, extendPacket6 0x2b, extendPacket6 0x410a⟩,
      ⟨extendPacket6 0x16, extendPacket6 0x32, extendPacket6 0x140a⟩,
      ⟨extendPacket6 0x21, extendPacket6 0x49, extendPacket6 0x5500⟩], [
      ⟨0, 1, extendPacket6 0x5002⟩,
      ⟨0, 3, extendPacket6 0x1688⟩,
      ⟨0, 4, extendPacket6 0x5002⟩,
      ⟨0, 5, extendPacket6 0x52bc⟩,
      ⟨0, 6, extendPacket6 0x5002⟩,
      ⟨1, 3, extendPacket6 0x1b2⟩,
      ⟨1, 4, extendPacket6 0x468a⟩,
      ⟨1, 5, extendPacket6 0x601⟩,
      ⟨1, 6, extendPacket6 0x50d⟩,
      ⟨2, 3, extendPacket6 0x93a⟩,
      ⟨3, 5, extendPacket6 0x888⟩,
      ⟨4, 5, extendPacket6 0x30c⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x23, extendPacket6 0x3, extendPacket6 0x3300⟩,
      ⟨extendPacket6 0x8, extendPacket6 0x4, extendPacket6 0x3300⟩], [
      ⟨0, 1, extendPacket6 0x37b0⟩,
      ⟨0, 2, extendPacket6 0x1436⟩,
      ⟨1, 2, extendPacket6 0x2739⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x1, extendPacket6 0x19, extendPacket6 0x55⟩,
      ⟨extendPacket6 0x9, extendPacket6 0x1d, extendPacket6 0x55⟩], [
      ⟨0, 2, extendPacket6 0x50d⟩,
      ⟨0, 4, extendPacket6 0x1584⟩,
      ⟨1, 2, extendPacket6 0x50d⟩,
      ⟨1, 4, extendPacket6 0x50d⟩,
      ⟨2, 3, extendPacket6 0x44⟩,
      ⟨2, 4, extendPacket6 0x113b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_439
