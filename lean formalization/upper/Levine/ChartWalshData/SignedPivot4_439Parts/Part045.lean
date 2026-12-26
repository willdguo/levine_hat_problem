import Levine.ChartWalshData.SignedPivot4_439Parts.Part044

namespace Levine.ChartWalshPrice.SignedPivot4_439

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
    ⟨extendPacket7 0x51, extendPacket7 0x5401⟩,
    ⟨extendPacket7 0x72, extendPacket7 0x6702⟩,
    ⟨extendPacket7 0xa4, extendPacket7 0x7e08⟩,
    ⟨extendPacket7 0x8, extendPacket7 0x7f80⟩,
    ⟨extendPacket7 0x10, extendPacket7 0x4⟩,
    ⟨extendPacket7 0xc0, extendPacket7 0x710⟩,
    ⟨extendPacket7 0xe0, extendPacket7 0x720⟩,
    ⟨extendPacket7 0x80, extendPacket7 0x640⟩], [
    ⟨16, [
      ⟨extendPacket7 0x35, extendPacket7 0x25, extendPacket7 0x2d00⟩,
      ⟨extendPacket7 0x6c, extendPacket7 0x2c, extendPacket7 0x618⟩,
      ⟨extendPacket7 0x1e, extendPacket7 0x2e, extendPacket7 0x2112⟩,
      ⟨extendPacket7 0x6, extendPacket7 0x36, extendPacket7 0xa0a⟩], [
      ⟨0, 1, extendPacket7 0x2270⟩,
      ⟨0, 2, extendPacket7 0xa72⟩,
      ⟨0, 5, extendPacket7 0x45c2⟩,
      ⟨1, 2, extendPacket7 0x348⟩,
      ⟨1, 3, extendPacket7 0x2d4b⟩,
      ⟨1, 4, extendPacket7 0x2fa⟩,
      ⟨1, 5, extendPacket7 0x4470⟩,
      ⟨2, 3, extendPacket7 0x348⟩,
      ⟨2, 4, extendPacket7 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x41, extendPacket7 0x11, extendPacket7 0x5005⟩,
      ⟨extendPacket7 0x6a, extendPacket7 0x1a, extendPacket7 0x1806⟩,
      ⟨extendPacket7 0x25, extendPacket7 0x35, extendPacket7 0x2805⟩,
      ⟨extendPacket7 0xe, extendPacket7 0x3e, extendPacket7 0x6006⟩], [
      ⟨0, 1, extendPacket7 0x6548⟩,
      ⟨0, 2, extendPacket7 0x4803⟩,
      ⟨0, 3, extendPacket7 0x5002⟩,
      ⟨0, 5, extendPacket7 0x549⟩,
      ⟨1, 2, extendPacket7 0x19b3⟩,
      ⟨1, 3, extendPacket7 0x2270⟩,
      ⟨1, 5, extendPacket7 0x468a⟩,
      ⟨2, 3, extendPacket7 0xa72⟩,
      ⟨2, 5, extendPacket7 0xbc0⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x2d, extendPacket7 0x3d, extendPacket7 0x1089⟩,
      ⟨extendPacket7 0x15, extendPacket7 0x45, extendPacket7 0xc21⟩,
      ⟨extendPacket7 0x36, extendPacket7 0x46, extendPacket7 0x1e00⟩,
      ⟨extendPacket7 0x4c, extendPacket7 0x4c, extendPacket7 0x2a8⟩], [
      ⟨0, 1, extendPacket7 0x15c0⟩,
      ⟨0, 2, extendPacket7 0x888⟩,
      ⟨0, 3, extendPacket7 0x1089⟩,
      ⟨0, 4, extendPacket7 0x1089⟩,
      ⟨0, 5, extendPacket7 0x1089⟩,
      ⟨0, 6, extendPacket7 0x113b⟩,
      ⟨1, 2, extendPacket7 0xbc0⟩,
      ⟨1, 3, extendPacket7 0x348⟩,
      ⟨1, 4, extendPacket7 0x348⟩,
      ⟨1, 6, extendPacket7 0x348⟩,
      ⟨2, 4, extendPacket7 0x2fa⟩,
      ⟨2, 5, extendPacket7 0x888⟩,
      ⟨2, 6, extendPacket7 0x348⟩,
      ⟨3, 4, extendPacket7 0x1b2⟩,
      ⟨3, 5, extendPacket7 0x888⟩,
      ⟨3, 6, extendPacket7 0x1b2⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x1d, extendPacket7 0x4d, extendPacket7 0x5280⟩,
      ⟨extendPacket7 0x3e, extendPacket7 0x4e, extendPacket7 0x6180⟩,
      ⟨extendPacket7 0x5, extendPacket7 0x55, extendPacket7 0x2d00⟩,
      ⟨extendPacket7 0x26, extendPacket7 0x56, extendPacket7 0x1e00⟩], [
      ⟨0, 1, extendPacket7 0x7088⟩,
      ⟨0, 2, extendPacket7 0xa72⟩,
      ⟨0, 3, extendPacket7 0x15c0⟩,
      ⟨0, 4, extendPacket7 0x1472⟩,
      ⟨1, 3, extendPacket7 0x2fb1⟩,
      ⟨1, 4, extendPacket7 0x2739⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x2b, extendPacket7 0xb, extendPacket7 0x4803⟩,
      ⟨extendPacket7 0x33, extendPacket7 0x13, extendPacket7 0x3003⟩,
      ⟨extendPacket7 0x18, extendPacket7 0x18, extendPacket7 0x7800⟩], [
      ⟨0, 1, extendPacket7 0x73c0⟩,
      ⟨0, 2, extendPacket7 0xa72⟩,
      ⟨0, 3, extendPacket7 0x113b⟩,
      ⟨0, 4, extendPacket7 0x408b⟩,
      ⟨1, 3, extendPacket7 0x2802⟩,
      ⟨1, 4, extendPacket7 0x2fa⟩,
      ⟨2, 4, extendPacket7 0xa72⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x3b, extendPacket7 0x1b, extendPacket7 0x483⟩,
      ⟨extendPacket7 0x16, extendPacket7 0x26, extendPacket7 0x140a⟩,
      ⟨extendPacket7 0x3d, extendPacket7 0x2d, extendPacket7 0x1089⟩], [
      ⟨0, 1, extendPacket7 0x4fb⟩,
      ⟨0, 2, extendPacket7 0x4fb⟩,
      ⟨0, 3, extendPacket7 0x1472⟩,
      ⟨0, 4, extendPacket7 0x4fb⟩,
      ⟨0, 5, extendPacket7 0x408b⟩,
      ⟨1, 2, extendPacket7 0x113b⟩,
      ⟨1, 3, extendPacket7 0x2fa⟩,
      ⟨1, 4, extendPacket7 0x1b2⟩,
      ⟨1, 5, extendPacket7 0x468a⟩,
      ⟨2, 3, extendPacket7 0x2fa⟩,
      ⟨2, 5, extendPacket7 0xbc0⟩,
      ⟨3, 4, extendPacket7 0x1b2⟩,
      ⟨3, 5, extendPacket7 0x888⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xd, extendPacket7 0x5d, extendPacket7 0x5280⟩,
      ⟨extendPacket7 0x2e, extendPacket7 0x5e, extendPacket7 0x6180⟩,
      ⟨extendPacket7 0x28, extendPacket7 0x68, extendPacket7 0x3300⟩], [
      ⟨0, 1, extendPacket7 0x4738⟩,
      ⟨0, 2, extendPacket7 0x1472⟩,
      ⟨0, 3, extendPacket7 0x1b2⟩,
      ⟨0, 4, extendPacket7 0x1472⟩,
      ⟨0, 5, extendPacket7 0x5002⟩,
      ⟨1, 2, extendPacket7 0x2fb1⟩,
      ⟨1, 3, extendPacket7 0x888⟩,
      ⟨1, 4, extendPacket7 0x2739⟩,
      ⟨1, 5, extendPacket7 0x6349⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x23, extendPacket7 0x3, extendPacket7 0x3300⟩,
      ⟨extendPacket7 0x8, extendPacket7 0x8, extendPacket7 0x3300⟩], [
      ⟨0, 1, extendPacket7 0x37b0⟩,
      ⟨0, 3, extendPacket7 0x1472⟩,
      ⟨1, 3, extendPacket7 0x2739⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x3, extendPacket7 0x63, extendPacket7 0x33⟩,
      ⟨extendPacket7 0xb, extendPacket7 0x6b, extendPacket7 0x33⟩], [
      ⟨0, 1, extendPacket7 0x15c0⟩,
      ⟨0, 3, extendPacket7 0x549⟩,
      ⟨1, 2, extendPacket7 0x1801⟩,
      ⟨1, 3, extendPacket7 0xc73⟩,
      ⟨1, 5, extendPacket7 0x348⟩,
      ⟨1, 6, extendPacket7 0x348⟩,
      ⟨2, 5, extendPacket7 0xbc0⟩,
      ⟨2, 6, extendPacket7 0xbc0⟩,
      ⟨3, 5, extendPacket7 0x93a⟩,
      ⟨3, 6, extendPacket7 0x93a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_439
