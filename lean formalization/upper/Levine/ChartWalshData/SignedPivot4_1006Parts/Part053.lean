import Levine.ChartWalshData.SignedPivot4_1006Parts.Part052

namespace Levine.ChartWalshPrice.SignedPivot4_1006

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket9 := widen 8 0 0

def packet9 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket9 0x71, extendPacket9 0x5001⟩,
    ⟨extendPacket9 0xf2, extendPacket9 0x6a02⟩,
    ⟨extendPacket9 0xc4, extendPacket9 0x7448⟩,
    ⟨extendPacket9 0x48, extendPacket9 0x7a80⟩,
    ⟨extendPacket9 0x10, extendPacket9 0x4⟩,
    ⟨extendPacket9 0x20, extendPacket9 0x50⟩,
    ⟨extendPacket9 0x40, extendPacket9 0x500⟩,
    ⟨extendPacket9 0xe0, extendPacket9 0xc60⟩], [
    ⟨16, [
      ⟨extendPacket9 0x39, extendPacket9 0x9, extendPacket9 0x2a80⟩,
      ⟨extendPacket9 0x61, extendPacket9 0x11, extendPacket9 0x5005⟩,
      ⟨extendPacket9 0x29, extendPacket9 0x19, extendPacket9 0x285⟩,
      ⟨extendPacket9 0x19, extendPacket9 0x29, extendPacket9 0x2850⟩,
      ⟨extendPacket9 0x41, extendPacket9 0x31, extendPacket9 0x5050⟩,
      ⟨extendPacket9 0x6, extendPacket9 0x36, extendPacket9 0x1e⟩,
      ⟨extendPacket9 0x4e, extendPacket9 0x3e, extendPacket9 0x1e⟩], [
      ⟨0, 1, extendPacket9 0x5280⟩,
      ⟨0, 3, extendPacket9 0x4209⟩,
      ⟨0, 5, extendPacket9 0x5002⟩,
      ⟨1, 3, extendPacket9 0x5002⟩,
      ⟨1, 5, extendPacket9 0x2828⟩,
      ⟨2, 3, extendPacket9 0x78⟩,
      ⟨3, 4, extendPacket9 0x282⟩,
      ⟨4, 5, extendPacket9 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0xb5, extendPacket9 0x5, extendPacket9 0x2409⟩,
      ⟨extendPacket9 0x48, extendPacket9 0x8, extendPacket9 0x7800⟩,
      ⟨extendPacket9 0x26, extendPacket9 0x16, extendPacket9 0x1e00⟩,
      ⟨extendPacket9 0x1f, extendPacket9 0x1f, extendPacket9 0x4b⟩,
      ⟨extendPacket9 0x51, extendPacket9 0x21, extendPacket9 0x5050⟩,
      ⟨extendPacket9 0x16, extendPacket9 0x26, extendPacket9 0x1212⟩], [
      ⟨0, 1, extendPacket9 0x6283⟩,
      ⟨0, 2, extendPacket9 0x550⟩,
      ⟨0, 3, extendPacket9 0x120b⟩,
      ⟨0, 4, extendPacket9 0x408b⟩,
      ⟨0, 5, extendPacket9 0x507a⟩,
      ⟨1, 2, extendPacket9 0x3d89⟩,
      ⟨1, 3, extendPacket9 0x782a⟩,
      ⟨1, 4, extendPacket9 0x4aab⟩,
      ⟨1, 5, extendPacket9 0x2fa⟩,
      ⟨2, 3, extendPacket9 0x78⟩,
      ⟨2, 4, extendPacket9 0x15d9⟩,
      ⟨2, 5, extendPacket9 0x10f1⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x2f, extendPacket9 0x2f, extendPacket9 0x1089⟩,
      ⟨extendPacket9 0x31, extendPacket9 0x41, extendPacket9 0x5500⟩,
      ⟨extendPacket9 0x17, extendPacket9 0x57, extendPacket9 0x4b⟩,
      ⟨extendPacket9 0x60, extendPacket9 0x60, extendPacket9 0x550⟩,
      ⟨extendPacket9 0x1e, extendPacket9 0x6e, extendPacket9 0x4092⟩], [
      ⟨0, 1, extendPacket9 0x208a⟩,
      ⟨0, 2, extendPacket9 0x70f0⟩,
      ⟨0, 3, extendPacket9 0x1089⟩,
      ⟨0, 4, extendPacket9 0x408b⟩,
      ⟨0, 5, extendPacket9 0x1089⟩,
      ⟨0, 6, extendPacket9 0x45a3⟩,
      ⟨1, 3, extendPacket9 0x5002⟩,
      ⟨1, 4, extendPacket9 0x408b⟩,
      ⟨1, 5, extendPacket9 0x40f3⟩,
      ⟨1, 6, extendPacket9 0x4209⟩,
      ⟨2, 3, extendPacket9 0x78⟩,
      ⟨2, 4, extendPacket9 0x78⟩,
      ⟨2, 5, extendPacket9 0x78⟩,
      ⟨2, 6, extendPacket9 0x1089⟩,
      ⟨3, 5, extendPacket9 0x78⟩,
      ⟨3, 6, extendPacket9 0x282⟩,
      ⟨5, 6, extendPacket9 0x528⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x21, extendPacket9 0x51, extendPacket9 0x5500⟩,
      ⟨extendPacket9 0x27, extendPacket9 0x67, extendPacket9 0x4b00⟩,
      ⟨extendPacket9 0x28, extendPacket9 0x68, extendPacket9 0x780⟩,
      ⟨extendPacket9 0x46, extendPacket9 0x76, extendPacket9 0x1818⟩,
      ⟨extendPacket9 0xe, extendPacket9 0x7e, extendPacket9 0x198⟩], [
      ⟨0, 1, extendPacket9 0x7aa8⟩,
      ⟨0, 2, extendPacket9 0x25a2⟩,
      ⟨0, 3, extendPacket9 0x5002⟩,
      ⟨0, 4, extendPacket9 0x5002⟩,
      ⟨0, 5, extendPacket9 0x5002⟩,
      ⟨1, 2, extendPacket9 0x5280⟩,
      ⟨1, 3, extendPacket9 0x5280⟩,
      ⟨1, 4, extendPacket9 0xa20⟩,
      ⟨2, 3, extendPacket9 0x15d9⟩,
      ⟨2, 4, extendPacket9 0x15a1⟩,
      ⟨3, 4, extendPacket9 0x282⟩,
      ⟨3, 5, extendPacket9 0x78⟩,
      ⟨5, 6, extendPacket9 0x528⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x9, extendPacket9 0x39, extendPacket9 0x891⟩,
      ⟨extendPacket9 0x8, extendPacket9 0x48, extendPacket9 0x1980⟩,
      ⟨extendPacket9 0x11, extendPacket9 0x61, extendPacket9 0x1111⟩], [
      ⟨0, 1, extendPacket9 0x2828⟩,
      ⟨0, 2, extendPacket9 0x25a2⟩,
      ⟨0, 3, extendPacket9 0x1089⟩,
      ⟨0, 4, extendPacket9 0x1089⟩,
      ⟨0, 6, extendPacket9 0x15a1⟩,
      ⟨1, 4, extendPacket9 0xa20⟩,
      ⟨1, 5, extendPacket9 0xa20⟩,
      ⟨1, 6, extendPacket9 0xa20⟩,
      ⟨2, 3, extendPacket9 0x550⟩,
      ⟨2, 4, extendPacket9 0x10f1⟩,
      ⟨2, 5, extendPacket9 0x15a1⟩,
      ⟨2, 6, extendPacket9 0x10f1⟩,
      ⟨3, 4, extendPacket9 0x282⟩,
      ⟨3, 5, extendPacket9 0x2fa⟩,
      ⟨3, 6, extendPacket9 0x7aa⟩,
      ⟨4, 5, extendPacket9 0x78⟩,
      ⟨5, 6, extendPacket9 0x550⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x18, extendPacket9 0x58, extendPacket9 0x1980⟩,
      ⟨extendPacket9 0x1, extendPacket9 0x71, extendPacket9 0x1111⟩,
      ⟨extendPacket9 0x49, extendPacket9 0x79, extendPacket9 0x891⟩], [
      ⟨0, 1, extendPacket9 0x2828⟩,
      ⟨0, 2, extendPacket9 0x25a2⟩,
      ⟨0, 3, extendPacket9 0x1089⟩,
      ⟨0, 6, extendPacket9 0x528⟩,
      ⟨1, 5, extendPacket9 0xa20⟩,
      ⟨2, 3, extendPacket9 0x550⟩,
      ⟨2, 5, extendPacket9 0x15a1⟩,
      ⟨3, 5, extendPacket9 0x2fa⟩,
      ⟨3, 6, extendPacket9 0x528⟩,
      ⟨5, 6, extendPacket9 0x528⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x47, extendPacket9 0x7, extendPacket9 0x4b⟩,
      ⟨extendPacket9 0xf, extendPacket9 0xf, extendPacket9 0x4b⟩], [
      ⟨0, 1, extendPacket9 0x5280⟩,
      ⟨0, 3, extendPacket9 0x4209⟩,
      ⟨1, 3, extendPacket9 0x5002⟩,
      ⟨2, 3, extendPacket9 0x78⟩]⟩,
    ⟨16, [
      ⟨extendPacket9 0x7, extendPacket9 0x47, extendPacket9 0x4b⟩,
      ⟨extendPacket9 0x4f, extendPacket9 0x4f, extendPacket9 0x4b⟩], [
      ⟨0, 1, extendPacket9 0x5280⟩,
      ⟨0, 3, extendPacket9 0x4209⟩,
      ⟨1, 3, extendPacket9 0x5002⟩,
      ⟨2, 3, extendPacket9 0x78⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1006
