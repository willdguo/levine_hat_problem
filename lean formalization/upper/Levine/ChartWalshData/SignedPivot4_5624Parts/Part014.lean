import Levine.ChartWalshData.SignedPivot4_5624Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_5624

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5624 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket0 0x51, extendPacket0 0x5001⟩,
    ⟨extendPacket0 0x62, extendPacket0 0x6022⟩,
    ⟨extendPacket0 0xd4, extendPacket0 0x7428⟩,
    ⟨extendPacket0 0xa8, extendPacket0 0x7580⟩,
    ⟨extendPacket0 0x80, extendPacket0 0x904⟩,
    ⟨extendPacket0 0x90, extendPacket0 0x910⟩,
    ⟨extendPacket0 0x40, extendPacket0 0x540⟩,
    ⟨extendPacket0 0xa0, extendPacket0 0xa00⟩], [
    ⟨16, [
      ⟨extendPacket0 0xb6, extendPacket0 0x6, extendPacket0 0x140a⟩,
      ⟨extendPacket0 0x1e, extendPacket0 0xe, extendPacket0 0x410a⟩,
      ⟨extendPacket0 0x1b, extendPacket0 0x1b, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0xa3, extendPacket0 0x23, extendPacket0 0x1111⟩,
      ⟨extendPacket0 0x26, extendPacket0 0x26, extendPacket0 0xc12⟩], [
      ⟨0, 1, extendPacket0 0x5002⟩,
      ⟨0, 3, extendPacket0 0x115d⟩,
      ⟨0, 4, extendPacket0 0x4b4b⟩,
      ⟨0, 5, extendPacket0 0x115d⟩,
      ⟨1, 2, extendPacket0 0x5002⟩,
      ⟨1, 4, extendPacket0 0x2a⟩,
      ⟨1, 5, extendPacket0 0x2a⟩,
      ⟨2, 3, extendPacket0 0x115d⟩,
      ⟨2, 4, extendPacket0 0xf22⟩,
      ⟨2, 5, extendPacket0 0x536⟩,
      ⟨3, 4, extendPacket0 0xf08⟩,
      ⟨4, 5, extendPacket0 0xbc0⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x33, extendPacket0 0x3, extendPacket0 0x3003⟩,
      ⟨extendPacket0 0x15, extendPacket0 0x25, extendPacket0 0x2409⟩,
      ⟨extendPacket0 0xb, extendPacket0 0x2b, extendPacket0 0x4411⟩,
      ⟨extendPacket0 0xe, extendPacket0 0x3e, extendPacket0 0x1e⟩,
      ⟨extendPacket0 0x91, extendPacket0 0x51, extendPacket0 0x5005⟩], [
      ⟨0, 1, extendPacket0 0x2a⟩,
      ⟨0, 2, extendPacket0 0x146b⟩,
      ⟨0, 3, extendPacket0 0x1441⟩,
      ⟨0, 4, extendPacket0 0x115d⟩,
      ⟨0, 5, extendPacket0 0x1d4⟩,
      ⟨0, 6, extendPacket0 0x1089⟩,
      ⟨1, 2, extendPacket0 0x34cb⟩,
      ⟨1, 3, extendPacket0 0x415f⟩,
      ⟨1, 4, extendPacket0 0x415f⟩,
      ⟨1, 5, extendPacket0 0x602b⟩,
      ⟨1, 6, extendPacket0 0x40a1⟩,
      ⟨2, 3, extendPacket0 0x115d⟩,
      ⟨2, 4, extendPacket0 0x51c⟩,
      ⟨2, 5, extendPacket0 0x536⟩,
      ⟨2, 6, extendPacket0 0x536⟩,
      ⟨3, 4, extendPacket0 0xa14⟩,
      ⟨3, 5, extendPacket0 0xf08⟩,
      ⟨3, 6, extendPacket0 0x51c⟩,
      ⟨4, 5, extendPacket0 0x1d4⟩,
      ⟨4, 6, extendPacket0 0x51c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x11, extendPacket0 0x41, extendPacket0 0x4141⟩,
      ⟨extendPacket0 0x94, extendPacket0 0x44, extendPacket0 0x6060⟩,
      ⟨extendPacket0 0xb9, extendPacket0 0x49, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0xa2, extendPacket0 0x52, extendPacket0 0x66⟩,
      ⟨extendPacket0 0xa, extendPacket0 0x5a, extendPacket0 0x186⟩], [
      ⟨0, 1, extendPacket0 0x20a0⟩,
      ⟨0, 2, extendPacket0 0x54e0⟩,
      ⟨0, 3, extendPacket0 0x1595⟩,
      ⟨0, 6, extendPacket0 0x5002⟩,
      ⟨1, 2, extendPacket0 0x20a0⟩,
      ⟨1, 3, extendPacket0 0x208a⟩,
      ⟨1, 6, extendPacket0 0x4175⟩,
      ⟨2, 3, extendPacket0 0x1441⟩,
      ⟨2, 4, extendPacket0 0x4e2⟩,
      ⟨2, 6, extendPacket0 0x4e2⟩,
      ⟨3, 4, extendPacket0 0x1d4⟩,
      ⟨3, 6, extendPacket0 0x1441⟩,
      ⟨4, 6, extendPacket0 0x4c8⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x85, extendPacket0 0x5, extendPacket0 0x2409⟩,
      ⟨extendPacket0 0x9b, extendPacket0 0xb, extendPacket0 0x4422⟩,
      ⟨extendPacket0 0xad, extendPacket0 0x1d, extendPacket0 0x2d⟩,
      ⟨extendPacket0 0x9e, extendPacket0 0x1e, extendPacket0 0x6006⟩], [
      ⟨0, 1, extendPacket0 0x208a⟩,
      ⟨0, 2, extendPacket0 0x5002⟩,
      ⟨0, 3, extendPacket0 0x115d⟩,
      ⟨0, 4, extendPacket0 0x415f⟩,
      ⟨1, 2, extendPacket0 0x4e2⟩,
      ⟨1, 3, extendPacket0 0x2174⟩,
      ⟨1, 4, extendPacket0 0x215e⟩,
      ⟨2, 3, extendPacket0 0x146b⟩,
      ⟨2, 4, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x2d, extendPacket0 0xd, extendPacket0 0x5028⟩,
      ⟨extendPacket0 0x41, extendPacket0 0x31, extendPacket0 0x5005⟩,
      ⟨extendPacket0 0x23, extendPacket0 0x33, extendPacket0 0x33⟩,
      ⟨extendPacket0 0xa6, extendPacket0 0x36, extendPacket0 0x1e⟩], [
      ⟨0, 1, extendPacket0 0x10a3⟩,
      ⟨0, 2, extendPacket0 0x5028⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨0, 4, extendPacket0 0x51d6⟩,
      ⟨0, 5, extendPacket0 0x51d6⟩,
      ⟨1, 2, extendPacket0 0x146b⟩,
      ⟨1, 3, extendPacket0 0x51c⟩,
      ⟨1, 4, extendPacket0 0x1d4⟩,
      ⟨2, 3, extendPacket0 0x2a⟩,
      ⟨2, 4, extendPacket0 0x1fe⟩,
      ⟨2, 5, extendPacket0 0x1fe⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x95, extendPacket0 0x35, extendPacket0 0x2409⟩,
      ⟨extendPacket0 0x22, extendPacket0 0x42, extendPacket0 0x4422⟩,
      ⟨extendPacket0 0x14, extendPacket0 0x54, extendPacket0 0x2828⟩,
      ⟨extendPacket0 0x27, extendPacket0 0x57, extendPacket0 0x4803⟩], [
      ⟨0, 1, extendPacket0 0x602b⟩,
      ⟨0, 2, extendPacket0 0x5028⟩,
      ⟨0, 3, extendPacket0 0x551e⟩,
      ⟨0, 4, extendPacket0 0xbc0⟩,
      ⟨0, 5, extendPacket0 0x408b⟩,
      ⟨0, 6, extendPacket0 0x408b⟩,
      ⟨1, 2, extendPacket0 0x4e2⟩,
      ⟨1, 3, extendPacket0 0x4175⟩,
      ⟨1, 4, extendPacket0 0x4b4b⟩,
      ⟨1, 5, extendPacket0 0x6001⟩,
      ⟨1, 6, extendPacket0 0x6001⟩,
      ⟨2, 3, extendPacket0 0x1177⟩,
      ⟨2, 4, extendPacket0 0x4e2⟩,
      ⟨2, 5, extendPacket0 0x4c8⟩,
      ⟨2, 6, extendPacket0 0x51c⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xa8, extendPacket0 0x8, extendPacket0 0x6180⟩,
      ⟨extendPacket0 0x5, extendPacket0 0x15, extendPacket0 0x2d00⟩,
      ⟨extendPacket0 0x28, extendPacket0 0x18, extendPacket0 0x4c80⟩], [
      ⟨0, 1, extendPacket0 0x20a0⟩,
      ⟨0, 2, extendPacket0 0x54e0⟩,
      ⟨0, 3, extendPacket0 0x5002⟩,
      ⟨0, 4, extendPacket0 0xbc0⟩,
      ⟨1, 2, extendPacket0 0x6001⟩,
      ⟨1, 3, extendPacket0 0x6001⟩,
      ⟨1, 4, extendPacket0 0x6001⟩,
      ⟨2, 3, extendPacket0 0x1441⟩,
      ⟨2, 4, extendPacket0 0xbc0⟩,
      ⟨3, 4, extendPacket0 0xbc0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5624
