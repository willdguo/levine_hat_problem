import Levine.ChartWalshData.SignedPivot4_4152Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4152 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4152 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152


namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4152 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152


namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152


namespace Levine.ChartWalshPrice.SignedPivot4_4152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x51005100570056], 7, ![
    ⟨extendPacket1 0x220022009100d1, extendPacket1 0x6602660212410c41⟩,
    ⟨extendPacket1 0x74007400620062, extendPacket1 0x6608660878027802⟩,
    ⟨extendPacket1 0x88008800880088, extendPacket1 0x3880388038803880⟩,
    ⟨extendPacket1 0x91009100200020, extendPacket1 0x1241124100640064⟩,
    ⟨extendPacket1 0x20002000340034, extendPacket1 0x64006478087808⟩,
    ⟨extendPacket1 0x70007000700070, extendPacket1 0x1e701e701e701e70⟩,
    ⟨extendPacket1 0x80008000800080, extendPacket1 0x4700470047004700⟩], [
    ⟨16, [
      ⟨extendPacket1 0x22002200b10059, extendPacket1 0x1000100090005, extendPacket1 0x66006600122120c1⟩,
      ⟨extendPacket1 0x190019003400f1, extendPacket1 0xc000c00100009, extendPacket1 0x2a802a8078000c21⟩,
      ⟨extendPacket1 0x200020012001b, extendPacket1 0x1100110022000f, extendPacket1 0x660066060600483⟩,
      ⟨extendPacket1 0xb100b10050000f, extendPacket1 0x18001800280017, extendPacket1 0x122112210a14004b⟩,
      ⟨extendPacket1 0x52005200060014, extendPacket1 0x210021003a0018, extendPacket1 0x48304830001e2828⟩,
      ⟨extendPacket1 0x40004001f0059, extendPacket1 0x220022003f0005, extendPacket1 0x780078004b0000⟩,
      ⟨extendPacket1 0x1d001d00b10059, extendPacket1 0x2e002e00090005, extendPacket1 0x1089108900000000⟩], [
      ⟨0, 1, extendPacket1 0x8cf3554⟩,
      ⟨0, 2, extendPacket1 0x2b012b0100550511⟩,
      ⟨0, 4, extendPacket1 0x25f125f108cf089b⟩,
      ⟨0, 5, extendPacket1 0x61b461b413eb10ae⟩,
      ⟨1, 2, extendPacket1 0x138a138a410a6180⟩,
      ⟨1, 3, extendPacket1 0x54f054f1854208a⟩,
      ⟨1, 4, extendPacket1 0x7981208a⟩,
      ⟨1, 5, extendPacket1 0x34003479b50000⟩,
      ⟨2, 3, extendPacket1 0x2b012b010000089b⟩,
      ⟨2, 4, extendPacket1 0x301b301b410a410a⟩,
      ⟨2, 5, extendPacket1 0x388b388b00000000⟩,
      ⟨3, 4, extendPacket1 0x610061003408fa⟩,
      ⟨3, 5, extendPacket1 0x54f054f00610000⟩,
      ⟨4, 5, extendPacket1 0x340000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x54005400190034, extendPacket1 0x12001200050010, extendPacket1 0x422442242a807800⟩,
      ⟨extendPacket1 0x1b001b005b00a1, extendPacket1 0x1d001d000f0021, extendPacket1 0x8a208a202851221⟩,
      ⟨extendPacket1 0x50005000140012, extendPacket1 0x30003000180022, extendPacket1 0xa140a1428286060⟩,
      ⟨extendPacket1 0x60006000d0050, extendPacket1 0x330033001d0028, extendPacket1 0x1e001e002d0a14⟩,
      ⟨extendPacket1 0xac00ac00190009, extendPacket1 0x3600360005002d, extendPacket1 0x408c408c00000055⟩], [
      ⟨0, 1, extendPacket1 0x208a208a33550000⟩,
      ⟨0, 2, extendPacket1 0x7a9a7a9a18540055⟩,
      ⟨0, 3, extendPacket1 0x15de15de138a0ddf⟩,
      ⟨0, 4, extendPacket1 0x55005508cf0000⟩,
      ⟨0, 5, extendPacket1 0x413e413e08ae13be⟩,
      ⟨1, 2, extendPacket1 0x208a208a79810000⟩,
      ⟨1, 3, extendPacket1 0x654065430440061⟩,
      ⟨1, 4, extendPacket1 0x55005528107981⟩,
      ⟨1, 5, extendPacket1 0x34003400007981⟩,
      ⟨2, 3, extendPacket1 0xbde0bde08fb0034⟩,
      ⟨2, 4, extendPacket1 0x550055410a0000⟩,
      ⟨2, 5, extendPacket1 0x8a408a400000034⟩,
      ⟨3, 4, extendPacket1 0x37a037a00550000⟩,
      ⟨3, 5, extendPacket1 0x34e034e00000601⟩,
      ⟨4, 5, extendPacket1 0x34e034e00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1f001f000b0006, extendPacket1 0x3f003f0027003a, extendPacket1 0x348034804c800a14⟩,
      ⟨extendPacket1 0x800080011005f, extendPacket1 0x4400440041003f, extendPacket1 0x3480348055000a14⟩,
      ⟨extendPacket1 0x1f001f00080006, extendPacket1 0x3f003f0044003a, extendPacket1 0x19800000⟩], [
      ⟨0, 1, extendPacket1 0x259025901b100000⟩,
      ⟨0, 2, extendPacket1 0x10911091138a1854⟩,
      ⟨0, 3, extendPacket1 0x23c423c400000034⟩,
      ⟨0, 4, extendPacket1 0x25f125f100000000⟩,
      ⟨0, 5, extendPacket1 0x25a425a4138a13be⟩,
      ⟨0, 6, extendPacket1 0x6010601138a0000⟩,
      ⟨1, 2, extendPacket1 0x1091109149900000⟩,
      ⟨1, 5, extendPacket1 0x54810000⟩,
      ⟨1, 6, extendPacket1 0x52800000⟩,
      ⟨2, 3, extendPacket1 0x10c410c400000055⟩,
      ⟨2, 4, extendPacket1 0x10f010f000000000⟩,
      ⟨2, 5, extendPacket1 0x10a510a50d8a0310⟩,
      ⟨2, 6, extendPacket1 0x208a208a0b8b0000⟩,
      ⟨3, 6, extendPacket1 0x1690169000000000⟩,
      ⟨5, 6, extendPacket1 0x6010000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4152
