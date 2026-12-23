import Levine.ChartWalshData.SignedPivot3_1410Parts.Part039

namespace Levine.ChartWalshPrice.SignedPivot3_1410

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 7 0 0

def packet6 : Section.Packet :=
  ⟨0, masks 7 0 [0x7e], 6, ![
    ⟨extendPacket6 0x19, extendPacket6 0x2a81⟩,
    ⟨extendPacket6 0x72, extendPacket6 0x6002⟩,
    ⟨extendPacket6 0x6c, extendPacket6 0x1c8⟩,
    ⟨extendPacket6 0x50, extendPacket6 0x544⟩,
    ⟨extendPacket6 0x28, extendPacket6 0x7ca0⟩,
    ⟨extendPacket6 0x48, extendPacket6 0x7a90⟩], [
    ⟨16, [
      ⟨extendPacket6 0x19, extendPacket6 0x1, extendPacket6 0x2a80⟩,
      ⟨extendPacket6 0x23, extendPacket6 0x23, extendPacket6 0x3003⟩,
      ⟨extendPacket6 0x6, extendPacket6 0x2e, extendPacket6 0x1e00⟩,
      ⟨extendPacket6 0xb, extendPacket6 0x33, extendPacket6 0x483⟩], [
      ⟨0, 1, extendPacket6 0xa20⟩,
      ⟨0, 2, extendPacket6 0x2e4⟩,
      ⟨0, 3, extendPacket6 0xe48⟩,
      ⟨0, 4, extendPacket6 0x3003⟩,
      ⟨0, 5, extendPacket6 0x2aaa⟩,
      ⟨1, 4, extendPacket6 0x208a⟩,
      ⟨2, 4, extendPacket6 0x1cd0⟩,
      ⟨3, 4, extendPacket6 0x1458⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x7, extendPacket6 0x7, extendPacket6 0x909⟩,
      ⟨extendPacket6 0xa, extendPacket6 0x1a, extendPacket6 0x1980⟩,
      ⟨extendPacket6 0xd, extendPacket6 0x1d, extendPacket6 0x1089⟩], [
      ⟨0, 1, extendPacket6 0xb9⟩,
      ⟨0, 2, extendPacket6 0x984⟩,
      ⟨0, 3, extendPacket6 0x831⟩,
      ⟨0, 4, extendPacket6 0x1801⟩,
      ⟨1, 2, extendPacket6 0xb9⟩,
      ⟨1, 4, extendPacket6 0x1089⟩,
      ⟨2, 3, extendPacket6 0x528⟩,
      ⟨2, 4, extendPacket6 0x1518⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x43, extendPacket6 0x13, extendPacket6 0x1221⟩,
      ⟨extendPacket6 0x5d, extendPacket6 0x15, extendPacket6 0x2a8⟩,
      ⟨extendPacket6 0x78, extendPacket6 0x18, extendPacket6 0x10a4⟩,
      ⟨extendPacket6 0x61, extendPacket6 0x19, extendPacket6 0x5005⟩,
      ⟨extendPacket6 0x14, extendPacket6 0x1c, extendPacket6 0x5028⟩], [
      ⟨0, 1, extendPacket6 0x211⟩,
      ⟨0, 2, extendPacket6 0x2aaa⟩,
      ⟨0, 3, extendPacket6 0x49d⟩,
      ⟨0, 4, extendPacket6 0x4416⟩,
      ⟨1, 2, extendPacket6 0x6001⟩,
      ⟨1, 4, extendPacket6 0x1030⟩,
      ⟨2, 3, extendPacket6 0xb9⟩,
      ⟨2, 4, extendPacket6 0x1801⟩,
      ⟨3, 4, extendPacket6 0x1089⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x1e, extendPacket6 0x6, extendPacket6 0x6180⟩,
      ⟨extendPacket6 0x28, extendPacket6 0x10, extendPacket6 0x7800⟩,
      ⟨extendPacket6 0x5a, extendPacket6 0x12, extendPacket6 0x8a2⟩,
      ⟨extendPacket6 0x36, extendPacket6 0x16, extendPacket6 0x1122⟩], [
      ⟨0, 1, extendPacket6 0x888⟩,
      ⟨0, 2, extendPacket6 0x2802⟩,
      ⟨1, 2, extendPacket6 0x4032⟩,
      ⟨1, 4, extendPacket6 0x7088⟩,
      ⟨2, 4, extendPacket6 0x19b4⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x57, extendPacket6 0xf, extendPacket6 0xa0a⟩,
      ⟨extendPacket6 0x31, extendPacket6 0x11, extendPacket6 0x1221⟩,
      ⟨extendPacket6 0x44, extendPacket6 0x14, extendPacket6 0x1860⟩,
      ⟨extendPacket6 0x2f, extendPacket6 0x17, extendPacket6 0x4b⟩], [
      ⟨0, 1, extendPacket6 0x6a21⟩,
      ⟨0, 2, extendPacket6 0xad5⟩,
      ⟨0, 3, extendPacket6 0x2aaa⟩,
      ⟨0, 4, extendPacket6 0x7aa8⟩,
      ⟨1, 2, extendPacket6 0xf5⟩,
      ⟨1, 3, extendPacket6 0x2033⟩,
      ⟨1, 4, extendPacket6 0x208a⟩,
      ⟨2, 3, extendPacket6 0xb9⟩,
      ⟨2, 4, extendPacket6 0x18b8⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x1, extendPacket6 0x29, extendPacket6 0x550⟩,
      ⟨extendPacket6 0xc, extendPacket6 0x34, extendPacket6 0x618⟩,
      ⟨extendPacket6 0x75, extendPacket6 0x5, extendPacket6 0x348⟩], [
      ⟨0, 2, extendPacket6 0x888⟩,
      ⟨0, 4, extendPacket6 0x1414⟩,
      ⟨0, 5, extendPacket6 0x1298⟩,
      ⟨2, 3, extendPacket6 0x140⟩,
      ⟨2, 4, extendPacket6 0xc59⟩,
      ⟨2, 5, extendPacket6 0x1f9⟩,
      ⟨3, 4, extendPacket6 0x4d1⟩,
      ⟨3, 5, extendPacket6 0xb9⟩,
      ⟨4, 5, extendPacket6 0x211⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x6b, extendPacket6 0x3, extendPacket6 0x4803⟩,
      ⟨extendPacket6 0x49, extendPacket6 0x9, extendPacket6 0x2805⟩,
      ⟨extendPacket6 0x22, extendPacket6 0xa, extendPacket6 0x6006⟩], [
      ⟨0, 1, extendPacket6 0x28bb⟩,
      ⟨0, 3, extendPacket6 0xc15⟩,
      ⟨0, 4, extendPacket6 0x4416⟩,
      ⟨1, 2, extendPacket6 0xf5⟩,
      ⟨1, 3, extendPacket6 0x407e⟩]⟩,
    ⟨8, [
      ⟨extendPacket6 0x3b, extendPacket6 0xb, extendPacket6 0x4803⟩,
      ⟨extendPacket6 0x25, extendPacket6 0xd, extendPacket6 0x2805⟩,
      ⟨extendPacket6 0x4e, extendPacket6 0xe, extendPacket6 0x6006⟩], [
      ⟨0, 1, extendPacket6 0x28bb⟩,
      ⟨0, 2, extendPacket6 0x831⟩,
      ⟨0, 3, extendPacket6 0x424⟩,
      ⟨0, 4, extendPacket6 0x4416⟩,
      ⟨1, 2, extendPacket6 0x40c7⟩,
      ⟨1, 3, extendPacket6 0x4c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1410
