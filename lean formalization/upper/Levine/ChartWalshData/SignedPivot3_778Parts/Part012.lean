import Levine.ChartWalshData.SignedPivot3_778Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot3_778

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
    ⟨extendPacket8 0x71, extendPacket8 0xa41⟩,
    ⟨extendPacket8 0x42, extendPacket8 0x3802⟩,
    ⟨extendPacket8 0x54, extendPacket8 0x2608⟩,
    ⟨extendPacket8 0x68, extendPacket8 0x2080⟩,
    ⟨extendPacket8 0x40, extendPacket8 0x5e64⟩,
    ⟨extendPacket8 0x50, extendPacket8 0x5e70⟩,
    ⟨extendPacket8 0x60, extendPacket8 0x5f00⟩], [
    ⟨16, [
      ⟨extendPacket8 0x78, extendPacket8 0x38, extendPacket8 0x2094⟩,
      ⟨extendPacket8 0x6e, extendPacket8 0x3e, extendPacket8 0x1e⟩,
      ⟨extendPacket8 0x7, extendPacket8 0x47, extendPacket8 0x303⟩,
      ⟨extendPacket8 0x13, extendPacket8 0x53, extendPacket8 0x2121⟩,
      ⟨extendPacket8 0x1c, extendPacket8 0x5c, extendPacket8 0x2a8⟩], [
      ⟨0, 1, extendPacket8 0x942⟩,
      ⟨0, 2, extendPacket8 0x2c81⟩,
      ⟨0, 3, extendPacket8 0x942⟩,
      ⟨0, 4, extendPacket8 0x923⟩,
      ⟨0, 5, extendPacket8 0xa0a⟩,
      ⟨0, 6, extendPacket8 0xc5e⟩,
      ⟨1, 2, extendPacket8 0x299d⟩,
      ⟨1, 3, extendPacket8 0x917⟩,
      ⟨1, 4, extendPacket8 0x976⟩,
      ⟨1, 5, extendPacket8 0x917⟩,
      ⟨1, 6, extendPacket8 0xa0a⟩,
      ⟨2, 3, extendPacket8 0x2397⟩,
      ⟨2, 4, extendPacket8 0x34⟩,
      ⟨2, 5, extendPacket8 0x31d⟩,
      ⟨2, 6, extendPacket8 0x31d⟩,
      ⟨3, 4, extendPacket8 0x61⟩,
      ⟨3, 5, extendPacket8 0x208a⟩,
      ⟨3, 6, extendPacket8 0x208a⟩,
      ⟨4, 6, extendPacket8 0x348⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x19, extendPacket8 0x9, extendPacket8 0xa41⟩,
      ⟨extendPacket8 0x60, extendPacket8 0x40, extendPacket8 0x4b00⟩,
      ⟨extendPacket8 0x76, extendPacket8 0x46, extendPacket8 0x410a⟩,
      ⟨extendPacket8 0x3, extendPacket8 0x63, extendPacket8 0x33⟩,
      ⟨extendPacket8 0x64, extendPacket8 0x64, extendPacket8 0x78⟩], [
      ⟨0, 1, extendPacket8 0x917⟩,
      ⟨0, 2, extendPacket8 0x654⟩,
      ⟨0, 3, extendPacket8 0xa5f⟩,
      ⟨0, 4, extendPacket8 0x528⟩,
      ⟨0, 5, extendPacket8 0xa5f⟩,
      ⟨0, 6, extendPacket8 0xa5f⟩,
      ⟨1, 2, extendPacket8 0xa0a⟩,
      ⟨1, 4, extendPacket8 0x4120⟩,
      ⟨1, 5, extendPacket8 0x917⟩,
      ⟨1, 6, extendPacket8 0x31d⟩,
      ⟨2, 4, extendPacket8 0x4120⟩,
      ⟨2, 5, extendPacket8 0x31d⟩,
      ⟨2, 6, extendPacket8 0x917⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x71, extendPacket8 0x1, extendPacket8 0xa41⟩,
      ⟨extendPacket8 0xf, extendPacket8 0xf, extendPacket8 0x4b⟩,
      ⟨extendPacket8 0x1b, extendPacket8 0x1b, extendPacket8 0x8a2⟩,
      ⟨extendPacket8 0xd, extendPacket8 0x1d, extendPacket8 0x2a8⟩], [
      ⟨0, 1, extendPacket8 0x55⟩,
      ⟨0, 2, extendPacket8 0x55⟩,
      ⟨0, 3, extendPacket8 0x55⟩,
      ⟨1, 2, extendPacket8 0x208a⟩,
      ⟨1, 3, extendPacket8 0x299d⟩,
      ⟨1, 4, extendPacket8 0x923⟩,
      ⟨2, 3, extendPacket8 0x2397⟩,
      ⟨2, 4, extendPacket8 0x329⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x61, extendPacket8 0x31, extendPacket8 0x55⟩,
      ⟨extendPacket8 0x6, extendPacket8 0x36, extendPacket8 0x1e⟩,
      ⟨extendPacket8 0x62, extendPacket8 0x52, extendPacket8 0x66⟩,
      ⟨extendPacket8 0x5, extendPacket8 0x55, extendPacket8 0x2d⟩], [
      ⟨0, 2, extendPacket8 0x549⟩,
      ⟨0, 4, extendPacket8 0x528⟩,
      ⟨0, 5, extendPacket8 0xa5f⟩,
      ⟨0, 6, extendPacket8 0xa5f⟩,
      ⟨1, 2, extendPacket8 0xa0a⟩,
      ⟨1, 4, extendPacket8 0x61⟩,
      ⟨1, 5, extendPacket8 0x917⟩,
      ⟨1, 6, extendPacket8 0xa0a⟩,
      ⟨2, 4, extendPacket8 0x61⟩,
      ⟨2, 5, extendPacket8 0x31d⟩,
      ⟨2, 6, extendPacket8 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x9, extendPacket8 0x39, extendPacket8 0x2a80⟩,
      ⟨extendPacket8 0x6f, extendPacket8 0x4f, extendPacket8 0x303⟩,
      ⟨extendPacket8 0x15, extendPacket8 0x65, extendPacket8 0x2121⟩,
      ⟨extendPacket8 0x1a, extendPacket8 0x6a, extendPacket8 0x8a2⟩], [
      ⟨0, 1, extendPacket8 0x2397⟩,
      ⟨0, 2, extendPacket8 0x654⟩,
      ⟨0, 3, extendPacket8 0x2ad5⟩,
      ⟨0, 4, extendPacket8 0xa0a⟩,
      ⟨0, 5, extendPacket8 0x923⟩,
      ⟨0, 6, extendPacket8 0xc5e⟩,
      ⟨1, 2, extendPacket8 0x2397⟩,
      ⟨1, 3, extendPacket8 0x299d⟩,
      ⟨1, 5, extendPacket8 0x923⟩,
      ⟨1, 6, extendPacket8 0x31d⟩,
      ⟨2, 4, extendPacket8 0x61⟩,
      ⟨3, 4, extendPacket8 0x20eb⟩,
      ⟨3, 6, extendPacket8 0x2397⟩,
      ⟨4, 6, extendPacket8 0x61⟩,
      ⟨5, 6, extendPacket8 0x329⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x16, extendPacket8 0x6, extendPacket8 0xa0a⟩,
      ⟨extendPacket8 0x2, extendPacket8 0x12, extendPacket8 0x2222⟩,
      ⟨extendPacket8 0x14, extendPacket8 0x14, extendPacket8 0x2828⟩], [
      ⟨1, 2, extendPacket8 0x208a⟩,
      ⟨1, 4, extendPacket8 0x923⟩,
      ⟨2, 4, extendPacket8 0x329⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x67, extendPacket8 0x7, extendPacket8 0x4b⟩,
      ⟨extendPacket8 0x65, extendPacket8 0x15, extendPacket8 0x2d⟩,
      ⟨extendPacket8 0x6a, extendPacket8 0x1a, extendPacket8 0x66⟩], [
      ⟨0, 1, extendPacket8 0xa5f⟩,
      ⟨0, 2, extendPacket8 0xf16⟩,
      ⟨0, 3, extendPacket8 0x942⟩,
      ⟨0, 4, extendPacket8 0xf77⟩,
      ⟨1, 2, extendPacket8 0xa0a⟩,
      ⟨1, 3, extendPacket8 0x917⟩,
      ⟨1, 4, extendPacket8 0x976⟩,
      ⟨2, 4, extendPacket8 0x37c⟩,
      ⟨3, 4, extendPacket8 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x1f, extendPacket8 0x3f, extendPacket8 0x4b⟩,
      ⟨extendPacket8 0xa, extendPacket8 0x5a, extendPacket8 0x66⟩,
      ⟨extendPacket8 0x6d, extendPacket8 0x5d, extendPacket8 0x2d⟩], [
      ⟨0, 1, extendPacket8 0x20df⟩,
      ⟨0, 2, extendPacket8 0x2596⟩,
      ⟨0, 4, extendPacket8 0x51c⟩,
      ⟨0, 5, extendPacket8 0xa6b⟩,
      ⟨0, 6, extendPacket8 0xa5f⟩,
      ⟨1, 2, extendPacket8 0xa0a⟩,
      ⟨1, 4, extendPacket8 0x55⟩,
      ⟨1, 5, extendPacket8 0x923⟩,
      ⟨1, 6, extendPacket8 0xa0a⟩,
      ⟨2, 4, extendPacket8 0x55⟩,
      ⟨2, 5, extendPacket8 0x329⟩,
      ⟨2, 6, extendPacket8 0xa0a⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x12, extendPacket8 0x22, extendPacket8 0x6060⟩,
      ⟨extendPacket8 0x4, extendPacket8 0x24, extendPacket8 0x6060⟩], [
      ⟨0, 1, extendPacket8 0x348⟩,
      ⟨0, 2, extendPacket8 0x942⟩,
      ⟨1, 2, extendPacket8 0x2a80⟩,
      ⟨1, 4, extendPacket8 0x4120⟩,
      ⟨2, 4, extendPacket8 0x4120⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x63, extendPacket8 0x23, extendPacket8 0x4830⟩,
      ⟨extendPacket8 0x6c, extendPacket8 0x2c, extendPacket8 0x4830⟩], [
      ⟨0, 1, extendPacket8 0x29c8⟩,
      ⟨0, 2, extendPacket8 0x2cd4⟩,
      ⟨0, 3, extendPacket8 0x942⟩,
      ⟨0, 4, extendPacket8 0x4408⟩,
      ⟨0, 5, extendPacket8 0x34⟩,
      ⟨1, 4, extendPacket8 0x4141⟩,
      ⟨1, 5, extendPacket8 0x34⟩,
      ⟨2, 4, extendPacket8 0x4141⟩,
      ⟨2, 5, extendPacket8 0x34⟩,
      ⟨3, 4, extendPacket8 0x4141⟩,
      ⟨3, 5, extendPacket8 0x34⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0xb, extendPacket8 0x2b, extendPacket8 0x40a1⟩,
      ⟨extendPacket8 0x1d, extendPacket8 0x2d, extendPacket8 0x40a1⟩], [
      ⟨0, 1, extendPacket8 0x31d⟩,
      ⟨0, 2, extendPacket8 0x917⟩,
      ⟨0, 3, extendPacket8 0xa0a⟩,
      ⟨1, 2, extendPacket8 0x2a80⟩,
      ⟨1, 3, extendPacket8 0x299d⟩,
      ⟨1, 4, extendPacket8 0x4120⟩,
      ⟨2, 3, extendPacket8 0x2397⟩,
      ⟨2, 4, extendPacket8 0x4120⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet8_ok : packet8.valid 3 778 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 778 ledger0.rates packet8 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block8 : Section.Block 3 778 := ⟨ledger0, packet8, ⟨packet8_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_778


namespace Levine.ChartWalshPrice.SignedPivot3_778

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

end Levine.ChartWalshPrice.SignedPivot3_778
