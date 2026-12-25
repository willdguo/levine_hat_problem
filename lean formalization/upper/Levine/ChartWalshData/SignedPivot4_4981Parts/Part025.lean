import Levine.ChartWalshData.SignedPivot4_4981Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot4_4981

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x72], 7, ![
    ⟨extendPacket2 0x31, extendPacket2 0x5405⟩,
    ⟨extendPacket2 0xd4, extendPacket2 0x5408⟩,
    ⟨extendPacket2 0x88, extendPacket2 0x5580⟩,
    ⟨extendPacket2 0x42, extendPacket2 0x6002⟩,
    ⟨extendPacket2 0x30, extendPacket2 0x150⟩,
    ⟨extendPacket2 0xe0, extendPacket2 0x2d20⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x2a00⟩], [
    ⟨16, [
      ⟨extendPacket2 0xe0, extendPacket2 0x20, extendPacket2 0x2d00⟩,
      ⟨extendPacket2 0x2a, extendPacket2 0x2c, extendPacket2 0x8a2⟩,
      ⟨extendPacket2 0x1b, extendPacket2 0x2d, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x4, extendPacket2 0x32, extendPacket2 0x3048⟩,
      ⟨extendPacket2 0x1a, extendPacket2 0x3c, extendPacket2 0x1122⟩,
      ⟨extendPacket2 0xff, extendPacket2 0x3f, extendPacket2 0x66⟩,
      ⟨extendPacket2 0xd, extendPacket2 0x67, extendPacket2 0x2d⟩], [
      ⟨0, 1, extendPacket2 0x1089⟩,
      ⟨0, 2, extendPacket2 0x1590⟩,
      ⟨0, 3, extendPacket2 0x1425⟩,
      ⟨0, 4, extendPacket2 0x416e⟩,
      ⟨0, 6, extendPacket2 0x5⟩,
      ⟨1, 2, extendPacket2 0x519⟩,
      ⟨1, 3, extendPacket2 0x2222⟩,
      ⟨1, 4, extendPacket2 0x4a9⟩,
      ⟨1, 5, extendPacket2 0x1590⟩,
      ⟨1, 6, extendPacket2 0x4a9⟩,
      ⟨2, 4, extendPacket2 0x549⟩,
      ⟨2, 5, extendPacket2 0x1e00⟩,
      ⟨2, 6, extendPacket2 0x519⟩,
      ⟨3, 4, extendPacket2 0x6349⟩,
      ⟨3, 5, extendPacket2 0xa20⟩,
      ⟨5, 6, extendPacket2 0x1b0⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x88, extendPacket2 0x4, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0xfb, extendPacket2 0xd, extendPacket2 0x6006⟩,
      ⟨extendPacket2 0x1, extendPacket2 0x11, extendPacket2 0x1144⟩,
      ⟨extendPacket2 0xfa, extendPacket2 0x1c, extendPacket2 0x2442⟩], [
      ⟨0, 2, extendPacket2 0x113c⟩,
      ⟨0, 3, extendPacket2 0x408e⟩,
      ⟨0, 4, extendPacket2 0x116c⟩,
      ⟨0, 5, extendPacket2 0x2392⟩,
      ⟨2, 3, extendPacket2 0x519⟩,
      ⟨2, 4, extendPacket2 0x549⟩,
      ⟨3, 4, extendPacket2 0x23c2⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x31, extendPacket2 0x1, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0x5, extendPacket2 0x23, extendPacket2 0x505⟩,
      ⟨extendPacket2 0x8, extendPacket2 0x44, extendPacket2 0x780⟩,
      ⟨extendPacket2 0xe8, extendPacket2 0x64, extendPacket2 0x5280⟩], [
      ⟨0, 1, extendPacket2 0x5⟩,
      ⟨0, 2, extendPacket2 0x5002⟩,
      ⟨0, 5, extendPacket2 0x1595⟩,
      ⟨0, 6, extendPacket2 0x1420⟩,
      ⟨1, 5, extendPacket2 0x1590⟩,
      ⟨2, 5, extendPacket2 0x1590⟩,
      ⟨3, 5, extendPacket2 0x6889⟩,
      ⟨3, 6, extendPacket2 0x6889⟩,
      ⟨5, 6, extendPacket2 0x2392⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x16, extendPacket2 0x4a, extendPacket2 0x1e00⟩,
      ⟨extendPacket2 0xf2, extendPacket2 0x58, extendPacket2 0x942⟩,
      ⟨extendPacket2 0xf6, extendPacket2 0x6a, extendPacket2 0x1122⟩,
      ⟨extendPacket2 0x50, extendPacket2 0x70, extendPacket2 0x660⟩], [
      ⟨0, 1, extendPacket2 0x4422⟩,
      ⟨0, 3, extendPacket2 0x6600⟩,
      ⟨0, 4, extendPacket2 0x4422⟩,
      ⟨0, 5, extendPacket2 0x3602⟩,
      ⟨0, 6, extendPacket2 0x4422⟩,
      ⟨1, 3, extendPacket2 0x4422⟩,
      ⟨1, 5, extendPacket2 0x1b0⟩,
      ⟨1, 6, extendPacket2 0xa20⟩,
      ⟨2, 3, extendPacket2 0x519⟩,
      ⟨2, 6, extendPacket2 0x519⟩,
      ⟨3, 4, extendPacket2 0x416b⟩,
      ⟨3, 5, extendPacket2 0x2222⟩,
      ⟨3, 6, extendPacket2 0x62a9⟩,
      ⟨4, 5, extendPacket2 0x1e0⟩,
      ⟨4, 6, extendPacket2 0xa20⟩,
      ⟨5, 6, extendPacket2 0x2392⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x96, extendPacket2 0xa, extendPacket2 0x140a⟩,
      ⟨extendPacket2 0x1e, extendPacket2 0xe, extendPacket2 0x208a⟩,
      ⟨extendPacket2 0x1f, extendPacket2 0x1f, extendPacket2 0x3480⟩], [
      ⟨0, 2, extendPacket2 0x51b2⟩,
      ⟨0, 3, extendPacket2 0x6600⟩,
      ⟨0, 4, extendPacket2 0x5002⟩,
      ⟨0, 5, extendPacket2 0x1590⟩,
      ⟨1, 2, extendPacket2 0x519⟩,
      ⟨1, 5, extendPacket2 0x1590⟩,
      ⟨2, 3, extendPacket2 0x4422⟩,
      ⟨2, 4, extendPacket2 0x4a9⟩,
      ⟨3, 4, extendPacket2 0x62a9⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xf3, extendPacket2 0x49, extendPacket2 0x1806⟩,
      ⟨extendPacket2 0x9, extendPacket2 0x55, extendPacket2 0x2805⟩,
      ⟨extendPacket2 0x13, extendPacket2 0x69, extendPacket2 0x3003⟩], [
      ⟨0, 2, extendPacket2 0x4427⟩,
      ⟨0, 3, extendPacket2 0x6605⟩,
      ⟨0, 4, extendPacket2 0x4427⟩,
      ⟨0, 5, extendPacket2 0x268b⟩,
      ⟨2, 3, extendPacket2 0x6600⟩,
      ⟨2, 5, extendPacket2 0x1e00⟩,
      ⟨3, 4, extendPacket2 0x62a9⟩,
      ⟨3, 5, extendPacket2 0x2802⟩,
      ⟨4, 5, extendPacket2 0xe89⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x89, extendPacket2 0x15, extendPacket2 0x55⟩,
      ⟨extendPacket2 0xfe, extendPacket2 0x2e, extendPacket2 0x4422⟩,
      ⟨extendPacket2 0xc, extendPacket2 0x76, extendPacket2 0x78⟩,
      ⟨extendPacket2 0x6d, extendPacket2 0x7, extendPacket2 0x5005⟩,
      ⟨extendPacket2 0xa6, extendPacket2 0x1a, extendPacket2 0x140a⟩], [
      ⟨0, 1, extendPacket2 0x5⟩,
      ⟨0, 2, extendPacket2 0x5002⟩,
      ⟨0, 3, extendPacket2 0x1420⟩,
      ⟨0, 4, extendPacket2 0x5057⟩,
      ⟨1, 2, extendPacket2 0x519⟩,
      ⟨1, 3, extendPacket2 0x4a9⟩,
      ⟨1, 4, extendPacket2 0x50⟩,
      ⟨1, 5, extendPacket2 0x519⟩,
      ⟨1, 6, extendPacket2 0x4a9⟩,
      ⟨2, 3, extendPacket2 0x413b⟩,
      ⟨2, 6, extendPacket2 0x519⟩,
      ⟨3, 4, extendPacket2 0x408b⟩,
      ⟨3, 5, extendPacket2 0x413b⟩,
      ⟨4, 5, extendPacket2 0x4f9⟩,
      ⟨4, 6, extendPacket2 0x50⟩,
      ⟨5, 6, extendPacket2 0x1b0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4981
