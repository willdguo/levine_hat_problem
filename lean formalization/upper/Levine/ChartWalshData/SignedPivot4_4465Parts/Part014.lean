import Levine.ChartWalshData.SignedPivot4_4465Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_4465

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4465 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket0 0xf1, extendPacket0 0x2801⟩,
    ⟨extendPacket0 0x62, extendPacket0 0x6122⟩,
    ⟨extendPacket0 0xb4, extendPacket0 0x328⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x380⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x7a04⟩,
    ⟨extendPacket0 0x20, extendPacket0 0x140⟩,
    ⟨extendPacket0 0x90, extendPacket0 0x7a10⟩,
    ⟨extendPacket0 0xc0, extendPacket0 0x7c00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x27, extendPacket0 0x7, extendPacket0 0x4209⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0xe, extendPacket0 0x208a⟩,
      ⟨extendPacket0 0x71, extendPacket0 0x11, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x13, extendPacket0 0x13, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0xd, extendPacket0 0x1d, extendPacket0 0x285⟩], [
      ⟨0, 1, extendPacket0 0x1ca⟩,
      ⟨0, 2, extendPacket0 0x2a9e⟩,
      ⟨0, 3, extendPacket0 0x25dd⟩,
      ⟨0, 4, extendPacket0 0x268b⟩,
      ⟨1, 2, extendPacket0 0x4416⟩,
      ⟨1, 3, extendPacket0 0x2b6⟩,
      ⟨1, 4, extendPacket0 0x5002⟩,
      ⟨2, 3, extendPacket0 0x2a⟩,
      ⟨2, 4, extendPacket0 0xc15⟩,
      ⟨3, 4, extendPacket0 0x29c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x46, extendPacket0 0x46, extendPacket0 0x1818⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x4d, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0xe1, extendPacket0 0x51, extendPacket0 0x2805⟩,
      ⟨extendPacket0 0x29, extendPacket0 0x59, extendPacket0 0x285⟩,
      ⟨extendPacket0 0x23, extendPacket0 0x63, extendPacket0 0x2211⟩], [
      ⟨0, 1, extendPacket0 0x243d⟩,
      ⟨0, 2, extendPacket0 0xc3f⟩,
      ⟨0, 4, extendPacket0 0x3e8a⟩,
      ⟨0, 5, extendPacket0 0x2417⟩,
      ⟨0, 6, extendPacket0 0x29c⟩,
      ⟨1, 2, extendPacket0 0x29c⟩,
      ⟨1, 4, extendPacket0 0x19e1⟩,
      ⟨2, 3, extendPacket0 0x29c⟩,
      ⟨2, 4, extendPacket0 0xea3⟩,
      ⟨2, 6, extendPacket0 0xc15⟩,
      ⟨3, 4, extendPacket0 0x15de⟩,
      ⟨5, 6, extendPacket0 0x29c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x5c, extendPacket0 0x2c, extendPacket0 0x1e0⟩,
      ⟨extendPacket0 0x4, extendPacket0 0x64, extendPacket0 0x2828⟩,
      ⟨extendPacket0 0x17, extendPacket0 0x77, extendPacket0 0x348⟩,
      ⟨extendPacket0 0xf8, extendPacket0 0x78, extendPacket0 0x2d0⟩,
      ⟨extendPacket0 0x9, extendPacket0 0x79, extendPacket0 0x2850⟩], [
      ⟨0, 1, extendPacket0 0x1e0⟩,
      ⟨0, 2, extendPacket0 0x2828⟩,
      ⟨0, 3, extendPacket0 0x2802⟩,
      ⟨0, 4, extendPacket0 0x2802⟩,
      ⟨0, 6, extendPacket0 0x29c⟩,
      ⟨1, 2, extendPacket0 0x29c⟩,
      ⟨1, 4, extendPacket0 0x1e0⟩,
      ⟨1, 5, extendPacket0 0x1e0⟩,
      ⟨1, 6, extendPacket0 0x1e0⟩,
      ⟨2, 3, extendPacket0 0x2b6⟩,
      ⟨2, 4, extendPacket0 0x2a⟩,
      ⟨2, 5, extendPacket0 0x2b6⟩,
      ⟨3, 4, extendPacket0 0x1ca⟩,
      ⟨3, 5, extendPacket0 0x356⟩,
      ⟨3, 6, extendPacket0 0x1ca⟩,
      ⟨4, 5, extendPacket0 0x1ca⟩,
      ⟨5, 6, extendPacket0 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1a, extendPacket0 0x6a, extendPacket0 0x8a2⟩,
      ⟨extendPacket0 0x16, extendPacket0 0x86, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x2f, extendPacket0 0x8f, extendPacket0 0x483⟩,
      ⟨extendPacket0 0x22, extendPacket0 0x92, extendPacket0 0x606⟩,
      ⟨extendPacket0 0x5, extendPacket0 0x95, extendPacket0 0x2d⟩], [
      ⟨0, 1, extendPacket0 0x25f7⟩,
      ⟨0, 2, extendPacket0 0x29c⟩,
      ⟨0, 3, extendPacket0 0x25dd⟩,
      ⟨0, 4, extendPacket0 0x1a9d⟩,
      ⟨0, 5, extendPacket0 0x2802⟩,
      ⟨0, 6, extendPacket0 0x2802⟩,
      ⟨0, 7, extendPacket0 0x1414⟩,
      ⟨1, 2, extendPacket0 0x37c⟩,
      ⟨1, 3, extendPacket0 0x2741⟩,
      ⟨1, 4, extendPacket0 0x2b6⟩,
      ⟨1, 5, extendPacket0 0x2417⟩,
      ⟨1, 6, extendPacket0 0x276b⟩,
      ⟨1, 7, extendPacket0 0x1ca⟩,
      ⟨2, 3, extendPacket0 0x1e0⟩,
      ⟨2, 4, extendPacket0 0x29c⟩,
      ⟨2, 5, extendPacket0 0x2b6⟩,
      ⟨2, 7, extendPacket0 0xea3⟩,
      ⟨3, 5, extendPacket0 0x29c⟩,
      ⟨3, 6, extendPacket0 0x1ca⟩,
      ⟨3, 7, extendPacket0 0xddf⟩,
      ⟨4, 7, extendPacket0 0xe89⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x42, extendPacket0 0x22, extendPacket0 0x6060⟩,
      ⟨extendPacket0 0x7, extendPacket0 0x27, extendPacket0 0x4209⟩,
      ⟨extendPacket0 0x19, extendPacket0 0x29, extendPacket0 0xa41⟩,
      ⟨extendPacket0 0x14, extendPacket0 0x34, extendPacket0 0x2828⟩], [
      ⟨0, 1, extendPacket0 0x61e1⟩,
      ⟨0, 2, extendPacket0 0xc3f⟩,
      ⟨0, 3, extendPacket0 0xc15⟩,
      ⟨0, 4, extendPacket0 0x2802⟩,
      ⟨0, 5, extendPacket0 0x1ca⟩,
      ⟨1, 2, extendPacket0 0x637d⟩,
      ⟨1, 5, extendPacket0 0x1e0⟩,
      ⟨2, 3, extendPacket0 0x356⟩,
      ⟨2, 4, extendPacket0 0x2a⟩,
      ⟨2, 5, extendPacket0 0x2b6⟩,
      ⟨3, 5, extendPacket0 0x356⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x56, extendPacket0 0x16, extendPacket0 0x1806⟩,
      ⟨extendPacket0 0x2a, extendPacket0 0x1a, extendPacket0 0x8a2⟩,
      ⟨extendPacket0 0x2d, extendPacket0 0x3d, extendPacket0 0x285⟩,
      ⟨extendPacket0 0x3, extendPacket0 0x43, extendPacket0 0x1221⟩], [
      ⟨0, 1, extendPacket0 0xdf5⟩,
      ⟨0, 2, extendPacket0 0xc15⟩,
      ⟨0, 3, extendPacket0 0xddf⟩,
      ⟨0, 4, extendPacket0 0x329f⟩,
      ⟨0, 5, extendPacket0 0x2417⟩,
      ⟨0, 6, extendPacket0 0x268b⟩,
      ⟨1, 2, extendPacket0 0x356⟩,
      ⟨1, 3, extendPacket0 0x1ca⟩,
      ⟨1, 4, extendPacket0 0x2b54⟩,
      ⟨1, 5, extendPacket0 0x243d⟩,
      ⟨1, 6, extendPacket0 0x26a1⟩,
      ⟨2, 3, extendPacket0 0x1e0⟩,
      ⟨2, 4, extendPacket0 0x16a2⟩,
      ⟨2, 5, extendPacket0 0x2b6⟩,
      ⟨3, 4, extendPacket0 0x356⟩,
      ⟨3, 5, extendPacket0 0x29c⟩,
      ⟨4, 5, extendPacket0 0x29c⟩,
      ⟨4, 6, extendPacket0 0x1688⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xa, extendPacket0 0x3a, extendPacket0 0x1806⟩,
      ⟨extendPacket0 0x24, extendPacket0 0x44, extendPacket0 0x1818⟩,
      ⟨extendPacket0 0xe, extendPacket0 0x5e, extendPacket0 0x1e⟩], [
      ⟨0, 2, extendPacket0 0x2802⟩,
      ⟨0, 3, extendPacket0 0x2802⟩,
      ⟨0, 4, extendPacket0 0x2802⟩,
      ⟨0, 5, extendPacket0 0x2802⟩,
      ⟨0, 6, extendPacket0 0x2802⟩,
      ⟨1, 2, extendPacket0 0x268b⟩,
      ⟨1, 3, extendPacket0 0x243d⟩,
      ⟨1, 4, extendPacket0 0x3f40⟩,
      ⟨1, 5, extendPacket0 0x2417⟩,
      ⟨1, 6, extendPacket0 0x25f7⟩,
      ⟨2, 3, extendPacket0 0x2a⟩,
      ⟨2, 4, extendPacket0 0x1a9d⟩,
      ⟨2, 6, extendPacket0 0xea3⟩,
      ⟨3, 4, extendPacket0 0x1742⟩,
      ⟨3, 6, extendPacket0 0x356⟩,
      ⟨4, 5, extendPacket0 0x1414⟩,
      ⟨4, 6, extendPacket0 0x1414⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1b, extendPacket0 0x9b, extendPacket0 0x483⟩,
      ⟨extendPacket0 0xf, extendPacket0 0xaf, extendPacket0 0x483⟩], [
      ⟨0, 1, extendPacket0 0x2828⟩,
      ⟨0, 2, extendPacket0 0xea3⟩,
      ⟨0, 4, extendPacket0 0xe89⟩,
      ⟨0, 5, extendPacket0 0xc15⟩,
      ⟨0, 7, extendPacket0 0x2802⟩,
      ⟨1, 2, extendPacket0 0x356⟩,
      ⟨1, 3, extendPacket0 0x37c⟩,
      ⟨1, 4, extendPacket0 0x1ca⟩,
      ⟨1, 5, extendPacket0 0x2a⟩,
      ⟨1, 7, extendPacket0 0x2828⟩,
      ⟨2, 3, extendPacket0 0x1e0⟩,
      ⟨2, 5, extendPacket0 0x2b6⟩,
      ⟨2, 7, extendPacket0 0xea3⟩,
      ⟨3, 4, extendPacket0 0x1ca⟩,
      ⟨3, 5, extendPacket0 0x29c⟩,
      ⟨4, 7, extendPacket0 0xe89⟩,
      ⟨5, 7, extendPacket0 0xc15⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4465
