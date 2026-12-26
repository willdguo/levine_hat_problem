import Levine.ChartWalshData.SignedPivot4_947Parts.Part029

namespace Levine.ChartWalshPrice.SignedPivot4_947

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket4 0x31, extendPacket4 0x5501⟩,
    ⟨extendPacket4 0xf2, extendPacket4 0x7002⟩,
    ⟨extendPacket4 0x64, extendPacket4 0x7b08⟩,
    ⟨extendPacket4 0x8, extendPacket4 0x7f80⟩,
    ⟨extendPacket4 0x10, extendPacket4 0x4⟩,
    ⟨extendPacket4 0x80, extendPacket4 0x1510⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x320⟩,
    ⟨extendPacket4 0xa0, extendPacket4 0x1540⟩], [
    ⟨16, [
      ⟨extendPacket4 0x39, extendPacket4 0x9, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0x6, extendPacket4 0x36, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x24, extendPacket4 0x44, extendPacket4 0x2828⟩,
      ⟨extendPacket4 0x2c, extendPacket4 0x4c, extendPacket4 0x528⟩,
      ⟨extendPacket4 0x1d, extendPacket4 0x4d, extendPacket4 0x1089⟩,
      ⟨extendPacket4 0x5, extendPacket4 0x55, extendPacket4 0x909⟩], [
      ⟨0, 1, extendPacket4 0x3480⟩,
      ⟨0, 2, extendPacket4 0x16a2⟩,
      ⟨0, 3, extendPacket4 0x679⟩,
      ⟨0, 4, extendPacket4 0x15f3⟩,
      ⟨0, 5, extendPacket4 0x140a⟩,
      ⟨0, 6, extendPacket4 0x780⟩,
      ⟨1, 2, extendPacket4 0x3a71⟩,
      ⟨1, 3, extendPacket4 0x3051⟩,
      ⟨1, 6, extendPacket4 0x3051⟩,
      ⟨2, 3, extendPacket4 0xef1⟩,
      ⟨2, 4, extendPacket4 0x2a8⟩,
      ⟨2, 5, extendPacket4 0xa20⟩,
      ⟨3, 6, extendPacket4 0x1f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x31, extendPacket4 0x1, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x8, extendPacket4 0x8, extendPacket4 0x6600⟩,
      ⟨extendPacket4 0x43, extendPacket4 0x23, extendPacket4 0x3003⟩,
      ⟨extendPacket4 0x27, extendPacket4 0x27, extendPacket4 0x303⟩], [
      ⟨0, 2, extendPacket4 0x37d1⟩,
      ⟨0, 3, extendPacket4 0x5578⟩,
      ⟨1, 2, extendPacket4 0x1273⟩,
      ⟨1, 3, extendPacket4 0x3051⟩,
      ⟨1, 5, extendPacket4 0x31a8⟩,
      ⟨2, 3, extendPacket4 0x351⟩,
      ⟨2, 5, extendPacket4 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x96, extendPacket4 0x6, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x21, extendPacket4 0x11, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x18, extendPacket4 0x18, extendPacket4 0x1e00⟩,
      ⟨extendPacket4 0x1e, extendPacket4 0x2e, extendPacket4 0x410a⟩], [
      ⟨0, 1, extendPacket4 0x5050⟩,
      ⟨0, 2, extendPacket4 0x4172⟩,
      ⟨0, 3, extendPacket4 0x445a⟩,
      ⟨0, 4, extendPacket4 0x4172⟩,
      ⟨1, 2, extendPacket4 0xa20⟩,
      ⟨1, 3, extendPacket4 0x1122⟩,
      ⟨1, 5, extendPacket4 0x408b⟩,
      ⟨2, 3, extendPacket4 0xf08⟩,
      ⟨2, 4, extendPacket4 0xa20⟩,
      ⟨2, 5, extendPacket4 0x528⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x16, extendPacket4 0x26, extendPacket4 0xc12⟩,
      ⟨extendPacket4 0x2f, extendPacket4 0x2f, extendPacket4 0x483⟩,
      ⟨extendPacket4 0xe, extendPacket4 0x3e, extendPacket4 0x198⟩,
      ⟨extendPacket4 0x15, extendPacket4 0x45, extendPacket4 0x909⟩], [
      ⟨0, 1, extendPacket4 0x2173⟩,
      ⟨0, 2, extendPacket4 0x2aaa⟩,
      ⟨0, 3, extendPacket4 0x15f3⟩,
      ⟨0, 5, extendPacket4 0x51a9⟩,
      ⟨0, 6, extendPacket4 0x351⟩,
      ⟨1, 2, extendPacket4 0x888⟩,
      ⟨1, 3, extendPacket4 0x1122⟩,
      ⟨1, 5, extendPacket4 0x51a9⟩,
      ⟨2, 3, extendPacket4 0x528⟩,
      ⟨2, 4, extendPacket4 0x1f9⟩,
      ⟨2, 5, extendPacket4 0xf08⟩,
      ⟨2, 6, extendPacket4 0x888⟩,
      ⟨3, 4, extendPacket4 0x1f9⟩,
      ⟨3, 5, extendPacket4 0x351⟩,
      ⟨4, 5, extendPacket4 0x1f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x29, extendPacket4 0x19, extendPacket4 0x2a80⟩,
      ⟨extendPacket4 0xba, extendPacket4 0x4a, extendPacket4 0x8a2⟩,
      ⟨extendPacket4 0xd, extendPacket4 0x5d, extendPacket4 0x1221⟩,
      ⟨extendPacket4 0x3, extendPacket4 0x63, extendPacket4 0x3003⟩], [
      ⟨0, 1, extendPacket4 0x2173⟩,
      ⟨0, 2, extendPacket4 0x3a71⟩,
      ⟨0, 3, extendPacket4 0x10db⟩,
      ⟨0, 4, extendPacket4 0x1f9⟩,
      ⟨0, 5, extendPacket4 0x408b⟩,
      ⟨0, 6, extendPacket4 0x16a2⟩,
      ⟨1, 2, extendPacket4 0x971⟩,
      ⟨1, 3, extendPacket4 0x208a⟩,
      ⟨1, 4, extendPacket4 0x3051⟩,
      ⟨1, 5, extendPacket4 0x7123⟩,
      ⟨1, 6, extendPacket4 0x31a8⟩,
      ⟨2, 4, extendPacket4 0x971⟩,
      ⟨2, 6, extendPacket4 0xa20⟩,
      ⟨3, 4, extendPacket4 0x1f9⟩,
      ⟨3, 6, extendPacket4 0x4d1⟩,
      ⟨4, 6, extendPacket4 0x1f9⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x13, extendPacket4 0x73, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x7, extendPacket4 0x87, extendPacket4 0x303⟩], [
      ⟨0, 1, extendPacket4 0x31a8⟩,
      ⟨0, 2, extendPacket4 0x3051⟩,
      ⟨0, 4, extendPacket4 0x10db⟩,
      ⟨0, 5, extendPacket4 0x408b⟩,
      ⟨0, 6, extendPacket4 0x10db⟩,
      ⟨0, 7, extendPacket4 0x408b⟩,
      ⟨1, 2, extendPacket4 0x1122⟩,
      ⟨1, 4, extendPacket4 0x10db⟩,
      ⟨1, 5, extendPacket4 0x408b⟩,
      ⟨1, 6, extendPacket4 0x10db⟩,
      ⟨1, 7, extendPacket4 0x408b⟩,
      ⟨2, 4, extendPacket4 0x351⟩,
      ⟨2, 5, extendPacket4 0x780⟩,
      ⟨2, 6, extendPacket4 0x351⟩,
      ⟨2, 7, extendPacket4 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xb, extendPacket4 0x6b, extendPacket4 0x483⟩,
      ⟨extendPacket4 0xf, extendPacket4 0x8f, extendPacket4 0x483⟩], [
      ⟨0, 1, extendPacket4 0x31a8⟩,
      ⟨0, 2, extendPacket4 0x3051⟩,
      ⟨0, 5, extendPacket4 0x45a3⟩,
      ⟨0, 6, extendPacket4 0x10db⟩,
      ⟨0, 7, extendPacket4 0x45a3⟩,
      ⟨1, 2, extendPacket4 0x1122⟩,
      ⟨1, 5, extendPacket4 0x408b⟩,
      ⟨1, 6, extendPacket4 0x10db⟩,
      ⟨1, 7, extendPacket4 0x408b⟩,
      ⟨2, 3, extendPacket4 0x4d1⟩,
      ⟨2, 5, extendPacket4 0x780⟩,
      ⟨2, 7, extendPacket4 0x780⟩,
      ⟨3, 5, extendPacket4 0x2a8⟩,
      ⟨3, 6, extendPacket4 0x4d1⟩,
      ⟨3, 7, extendPacket4 0x2a8⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_947
