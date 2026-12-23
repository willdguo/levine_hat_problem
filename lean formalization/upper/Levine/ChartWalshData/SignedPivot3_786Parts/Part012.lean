import Levine.ChartWalshData.SignedPivot3_786Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 7 0 0

def packet8 : Section.Packet :=
  ⟨0, masks 7 0 [], 7, ![
    ⟨extendPacket8 0x71, extendPacket8 0x3e41⟩,
    ⟨extendPacket8 0x42, extendPacket8 0xc02⟩,
    ⟨extendPacket8 0x54, extendPacket8 0x1208⟩,
    ⟨extendPacket8 0x68, extendPacket8 0x1480⟩,
    ⟨extendPacket8 0x40, extendPacket8 0x6a64⟩,
    ⟨extendPacket8 0x50, extendPacket8 0x6a70⟩,
    ⟨extendPacket8 0x60, extendPacket8 0x6b00⟩], [
    ⟨16, [
      ⟨extendPacket8 0x16, extendPacket8 0x6, extendPacket8 0x1e00⟩,
      ⟨extendPacket8 0x2, extendPacket8 0x12, extendPacket8 0x66⟩,
      ⟨extendPacket8 0x4, extendPacket8 0x24, extendPacket8 0x78⟩,
      ⟨extendPacket8 0x52, extendPacket8 0x32, extendPacket8 0xc12⟩,
      ⟨extendPacket8 0x44, extendPacket8 0x34, extendPacket8 0x120c⟩], [
      ⟨0, 1, extendPacket8 0xedc⟩,
      ⟨0, 2, extendPacket8 0x1ad6⟩,
      ⟨0, 3, extendPacket8 0x1e00⟩,
      ⟨0, 4, extendPacket8 0x10e8⟩,
      ⟨0, 5, extendPacket8 0x1ae2⟩,
      ⟨1, 3, extendPacket8 0x1d1d⟩,
      ⟨1, 4, extendPacket8 0xd94⟩,
      ⟨1, 5, extendPacket8 0x4b7⟩,
      ⟨2, 3, extendPacket8 0x1717⟩,
      ⟨2, 4, extendPacket8 0x31d⟩,
      ⟨2, 5, extendPacket8 0x34⟩,
      ⟨4, 5, extendPacket8 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x1b, extendPacket8 0x1b, extendPacket8 0x4803⟩,
      ⟨extendPacket8 0x12, extendPacket8 0x22, extendPacket8 0x2222⟩,
      ⟨extendPacket8 0x1d, extendPacket8 0x2d, extendPacket8 0x4209⟩,
      ⟨extendPacket8 0x5, extendPacket8 0x55, extendPacket8 0x2828⟩], [
      ⟨0, 1, extendPacket8 0x2b1f⟩,
      ⟨0, 2, extendPacket8 0x2115⟩,
      ⟨0, 4, extendPacket8 0x67ab⟩,
      ⟨0, 5, extendPacket8 0x268b⟩,
      ⟨0, 6, extendPacket8 0x6a5e⟩,
      ⟨1, 3, extendPacket8 0x917⟩,
      ⟨1, 4, extendPacket8 0x45a3⟩,
      ⟨1, 5, extendPacket8 0x483⟩,
      ⟨2, 3, extendPacket8 0x31d⟩,
      ⟨2, 4, extendPacket8 0x4209⟩,
      ⟨2, 5, extendPacket8 0x329⟩,
      ⟨2, 6, extendPacket8 0xa0a⟩,
      ⟨4, 5, extendPacket8 0x4120⟩,
      ⟨4, 6, extendPacket8 0x61⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xd, extendPacket8 0x1d, extendPacket8 0x2d⟩,
      ⟨extendPacket8 0xb, extendPacket8 0x2b, extendPacket8 0x33⟩,
      ⟨extendPacket8 0x6, extendPacket8 0x36, extendPacket8 0x1e⟩], [
      ⟨0, 1, extendPacket8 0xa5f⟩,
      ⟨0, 2, extendPacket8 0x7cb⟩,
      ⟨0, 3, extendPacket8 0xa0a⟩,
      ⟨0, 4, extendPacket8 0x917⟩,
      ⟨0, 5, extendPacket8 0x31d⟩,
      ⟨1, 2, extendPacket8 0x79e⟩,
      ⟨1, 3, extendPacket8 0x917⟩,
      ⟨1, 4, extendPacket8 0x976⟩,
      ⟨2, 3, extendPacket8 0x31d⟩,
      ⟨2, 4, extendPacket8 0x61⟩,
      ⟨2, 5, extendPacket8 0x31d⟩,
      ⟨3, 4, extendPacket8 0x34⟩,
      ⟨3, 5, extendPacket8 0x34⟩,
      ⟨4, 5, extendPacket8 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x19, extendPacket8 0x9, extendPacket8 0x2a80⟩,
      ⟨extendPacket8 0x60, extendPacket8 0x40, extendPacket8 0x4b00⟩,
      ⟨extendPacket8 0x8, extendPacket8 0x48, extendPacket8 0x6180⟩], [
      ⟨0, 1, extendPacket8 0x1d48⟩,
      ⟨0, 3, extendPacket8 0x4d6⟩,
      ⟨0, 4, extendPacket8 0x4c80⟩,
      ⟨0, 6, extendPacket8 0x6e88⟩,
      ⟨1, 3, extendPacket8 0x1d1d⟩,
      ⟨1, 4, extendPacket8 0xdc1⟩,
      ⟨3, 4, extendPacket8 0x4141⟩,
      ⟨3, 6, extendPacket8 0x79e⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x67, extendPacket8 0x7, extendPacket8 0x4b⟩,
      ⟨extendPacket8 0x14, extendPacket8 0x14, extendPacket8 0x3048⟩,
      ⟨extendPacket8 0x13, extendPacket8 0x53, extendPacket8 0x3003⟩], [
      ⟨0, 1, extendPacket8 0x2f9c⟩,
      ⟨0, 2, extendPacket8 0x225d⟩,
      ⟨0, 3, extendPacket8 0x1e00⟩,
      ⟨0, 4, extendPacket8 0x4b4b⟩,
      ⟨0, 6, extendPacket8 0x740b⟩,
      ⟨1, 2, extendPacket8 0x79e⟩,
      ⟨1, 3, extendPacket8 0x1d1d⟩,
      ⟨1, 4, extendPacket8 0x942⟩,
      ⟨1, 6, extendPacket8 0x483⟩,
      ⟨2, 3, extendPacket8 0x1717⟩,
      ⟨2, 4, extendPacket8 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x9, extendPacket8 0x39, extendPacket8 0x55⟩,
      ⟨extendPacket8 0xa, extendPacket8 0x5a, extendPacket8 0x66⟩,
      ⟨extendPacket8 0x3, extendPacket8 0x63, extendPacket8 0x33⟩], [
      ⟨0, 1, extendPacket8 0x917⟩,
      ⟨0, 3, extendPacket8 0x917⟩,
      ⟨0, 4, extendPacket8 0x917⟩,
      ⟨0, 5, extendPacket8 0x4e2⟩,
      ⟨0, 6, extendPacket8 0x55⟩,
      ⟨1, 3, extendPacket8 0x917⟩,
      ⟨1, 4, extendPacket8 0x976⟩,
      ⟨1, 5, extendPacket8 0x4b7⟩,
      ⟨3, 5, extendPacket8 0x34⟩,
      ⟨4, 5, extendPacket8 0x34⟩,
      ⟨4, 6, extendPacket8 0x34⟩,
      ⟨5, 6, extendPacket8 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xf, extendPacket8 0xf, extendPacket8 0x208a⟩,
      ⟨extendPacket8 0x1e, extendPacket8 0x4e, extendPacket8 0x208a⟩], [
      ⟨0, 1, extendPacket8 0x140a⟩,
      ⟨0, 2, extendPacket8 0xa0a⟩,
      ⟨0, 3, extendPacket8 0xd94⟩,
      ⟨0, 6, extendPacket8 0x2208⟩,
      ⟨1, 3, extendPacket8 0x1d1d⟩,
      ⟨1, 6, extendPacket8 0x483⟩,
      ⟨2, 6, extendPacket8 0xa0a⟩,
      ⟨3, 6, extendPacket8 0x483⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x1f, extendPacket8 0x3f, extendPacket8 0x2409⟩,
      ⟨extendPacket8 0x15, extendPacket8 0x65, extendPacket8 0x2409⟩], [
      ⟨0, 1, extendPacket8 0x3281⟩,
      ⟨0, 2, extendPacket8 0x942⟩,
      ⟨0, 3, extendPacket8 0x2b1f⟩,
      ⟨0, 4, extendPacket8 0x268b⟩,
      ⟨0, 6, extendPacket8 0x268b⟩,
      ⟨1, 2, extendPacket8 0x31d⟩,
      ⟨1, 3, extendPacket8 0x1d1d⟩,
      ⟨2, 3, extendPacket8 0x31d⟩,
      ⟨2, 4, extendPacket8 0x348⟩,
      ⟨2, 6, extendPacket8 0xa0a⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x59, extendPacket8 0x19, extendPacket8 0x40a1⟩,
      ⟨extendPacket8 0x7, extendPacket8 0x47, extendPacket8 0x4b⟩,
      ⟨extendPacket8 0x1c, extendPacket8 0x5c, extendPacket8 0x528⟩,
      ⟨extendPacket8 0x1, extendPacket8 0x71, extendPacket8 0x505⟩,
      ⟨extendPacket8 0xe, extendPacket8 0x7e, extendPacket8 0x6006⟩,
      ⟨extendPacket8 0x4d, extendPacket8 0xd, extendPacket8 0x20c1⟩], [
      ⟨0, 1, extendPacket8 0x3657⟩,
      ⟨0, 2, extendPacket8 0xa0a⟩,
      ⟨0, 4, extendPacket8 0x6054⟩,
      ⟨0, 5, extendPacket8 0x2269⟩,
      ⟨0, 6, extendPacket8 0x2140⟩,
      ⟨1, 2, extendPacket8 0x31d⟩,
      ⟨1, 3, extendPacket8 0x140a⟩,
      ⟨1, 4, extendPacket8 0x4597⟩,
      ⟨1, 5, extendPacket8 0x483⟩,
      ⟨2, 3, extendPacket8 0x79e⟩,
      ⟨2, 4, extendPacket8 0x423d⟩,
      ⟨2, 6, extendPacket8 0x917⟩,
      ⟨3, 4, extendPacket8 0x4d6⟩,
      ⟨3, 6, extendPacket8 0x31d⟩,
      ⟨4, 5, extendPacket8 0x4141⟩,
      ⟨4, 6, extendPacket8 0x4209⟩,
      ⟨5, 6, extendPacket8 0x329⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0xc, extendPacket8 0x6c, extendPacket8 0x528⟩,
      ⟨extendPacket8 0x17, extendPacket8 0x77, extendPacket8 0x410a⟩,
      ⟨extendPacket8 0x25, extendPacket8 0x5, extendPacket8 0x2409⟩,
      ⟨extendPacket8 0x65, extendPacket8 0x15, extendPacket8 0x2d⟩,
      ⟨extendPacket8 0x56, extendPacket8 0x16, extendPacket8 0x6006⟩], [
      ⟨0, 1, extendPacket8 0x2802⟩,
      ⟨0, 2, extendPacket8 0x140a⟩,
      ⟨0, 3, extendPacket8 0x1742⟩,
      ⟨0, 4, extendPacket8 0x2cb5⟩,
      ⟨0, 6, extendPacket8 0x4114⟩,
      ⟨1, 2, extendPacket8 0x31d⟩,
      ⟨1, 4, extendPacket8 0xd94⟩,
      ⟨1, 5, extendPacket8 0x483⟩,
      ⟨1, 6, extendPacket8 0x79e⟩,
      ⟨2, 3, extendPacket8 0x140a⟩,
      ⟨3, 4, extendPacket8 0x61⟩,
      ⟨3, 6, extendPacket8 0x31d⟩,
      ⟨4, 5, extendPacket8 0x4120⟩,
      ⟨4, 6, extendPacket8 0x4120⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x49, extendPacket8 0x29, extendPacket8 0x40a1⟩,
      ⟨extendPacket8 0x1a, extendPacket8 0x6a, extendPacket8 0x10c2⟩,
      ⟨extendPacket8 0x33, extendPacket8 0x3, extendPacket8 0x3003⟩,
      ⟨extendPacket8 0x40, extendPacket8 0x10, extendPacket8 0x6060⟩], [
      ⟨0, 1, extendPacket8 0x388b⟩,
      ⟨0, 3, extendPacket8 0x19cb⟩,
      ⟨0, 4, extendPacket8 0x6dc0⟩,
      ⟨0, 5, extendPacket8 0x146b⟩,
      ⟨0, 6, extendPacket8 0x10dc⟩,
      ⟨1, 3, extendPacket8 0x199e⟩,
      ⟨1, 4, extendPacket8 0xdc1⟩,
      ⟨1, 5, extendPacket8 0x483⟩,
      ⟨1, 6, extendPacket8 0x483⟩,
      ⟨3, 4, extendPacket8 0x4120⟩,
      ⟨3, 6, extendPacket8 0x483⟩,
      ⟨4, 5, extendPacket8 0x4120⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x7e, extendPacket8 0xe, extendPacket8 0xa0a⟩,
      ⟨extendPacket8 0x6a, extendPacket8 0x1a, extendPacket8 0x2222⟩,
      ⟨extendPacket8 0x46, extendPacket8 0x26, extendPacket8 0x5028⟩,
      ⟨extendPacket8 0x38, extendPacket8 0x28, extendPacket8 0x7800⟩], [
      ⟨0, 1, extendPacket8 0x319c⟩,
      ⟨0, 2, extendPacket8 0x942⟩,
      ⟨0, 4, extendPacket8 0x2b4a⟩,
      ⟨0, 5, extendPacket8 0x2b4a⟩,
      ⟨1, 2, extendPacket8 0x483⟩,
      ⟨1, 4, extendPacket8 0x4803⟩,
      ⟨2, 3, extendPacket8 0x140a⟩,
      ⟨2, 4, extendPacket8 0x4141⟩,
      ⟨2, 5, extendPacket8 0x329⟩,
      ⟨3, 4, extendPacket8 0x4120⟩,
      ⟨4, 5, extendPacket8 0x61⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x50, extendPacket8 0x20, extendPacket8 0x4830⟩,
      ⟨extendPacket8 0x21, extendPacket8 0x21, extendPacket8 0x4411⟩,
      ⟨extendPacket8 0x63, extendPacket8 0x23, extendPacket8 0x33⟩,
      ⟨extendPacket8 0x5f, extendPacket8 0x2f, extendPacket8 0xc12⟩], [
      ⟨0, 1, extendPacket8 0x1089⟩,
      ⟨0, 2, extendPacket8 0x942⟩,
      ⟨0, 3, extendPacket8 0x942⟩,
      ⟨0, 4, extendPacket8 0x4c80⟩,
      ⟨0, 5, extendPacket8 0x34⟩,
      ⟨1, 2, extendPacket8 0x483⟩,
      ⟨1, 3, extendPacket8 0x140a⟩,
      ⟨1, 4, extendPacket8 0xda0⟩,
      ⟨2, 4, extendPacket8 0x61⟩,
      ⟨2, 5, extendPacket8 0x34⟩,
      ⟨3, 4, extendPacket8 0x61⟩,
      ⟨3, 5, extendPacket8 0x34⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x11, extendPacket8 0x41, extendPacket8 0x4141⟩,
      ⟨extendPacket8 0x18, extendPacket8 0x78, extendPacket8 0x6180⟩,
      ⟨extendPacket8 0x5b, extendPacket8 0xb, extendPacket8 0x20c1⟩], [
      ⟨0, 1, extendPacket8 0x2c81⟩,
      ⟨0, 3, extendPacket8 0xe89⟩,
      ⟨0, 4, extendPacket8 0x6a6a⟩,
      ⟨0, 5, extendPacket8 0x26ea⟩,
      ⟨0, 6, extendPacket8 0x25c3⟩,
      ⟨1, 3, extendPacket8 0xd94⟩,
      ⟨1, 4, extendPacket8 0xdc1⟩,
      ⟨3, 4, extendPacket8 0x45c2⟩,
      ⟨3, 5, extendPacket8 0x483⟩,
      ⟨3, 6, extendPacket8 0x79e⟩,
      ⟨4, 5, extendPacket8 0x4141⟩,
      ⟨4, 6, extendPacket8 0x329⟩,
      ⟨5, 6, extendPacket8 0x329⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x31, extendPacket8 0x11, extendPacket8 0x5005⟩,
      ⟨extendPacket8 0x4f, extendPacket8 0x1f, extendPacket8 0x5005⟩], [
      ⟨0, 1, extendPacket8 0x1089⟩,
      ⟨0, 2, extendPacket8 0x483⟩,
      ⟨0, 3, extendPacket8 0x31d⟩,
      ⟨1, 4, extendPacket8 0x4114⟩,
      ⟨2, 3, extendPacket8 0x1717⟩,
      ⟨2, 4, extendPacket8 0x4114⟩,
      ⟨3, 4, extendPacket8 0x4114⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786


namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet8_ok : packet8.valid 3 786 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 786 ledger0.rates packet8 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786


namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block8 : Section.Block 3 786 := ⟨ledger0, packet8, ⟨packet8_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786


namespace Levine.ChartWalshPrice.SignedPivot3_786

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid8 : Section.Scores.paid block8 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_786
