import Levine.ChartWalshData.SignedPivot4_4695Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_4695

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4695


namespace Levine.ChartWalshPrice.SignedPivot4_4695

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 4695 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4695


namespace Levine.ChartWalshPrice.SignedPivot4_4695

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4695 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x510051005100140016005800d40091], 7, ![
    ⟨extendPacket0 0x820082008200610061003900910062, extendPacket0 0x20602060206401140112b8131217322⟩,
    ⟨extendPacket0 0xd400d400d400c2009200ca00c200d4, extendPacket0 0x8080808080816020212698216020808⟩,
    ⟨extendPacket0 0x8000800080008000800d400080008, extendPacket0 0x7f807f807f807f807f8008087f807f80⟩,
    ⟨extendPacket0 0x310031003100400040004800e00031, extendPacket0 0x540154015401140414046b8471245401⟩,
    ⟨extendPacket0 0x200020002000200020002000200020, extendPacket0 0x1400140014001400140014001400140⟩,
    ⟨extendPacket0 0x500050005000d400d4005000500040, extendPacket0 0x14101410141008080808141014101404⟩,
    ⟨extendPacket0 0xa000a000a000a000a000a000d400f0, extendPacket0 0x65206520652065206520652008087130⟩], [
    ⟨16, [
      ⟨extendPacket0 0x5600560056002900410027009100dc, extendPacket0 0x300030003000d0011000700010006, extendPacket0 0xa0a0a0a0a0a0a1441410a0a21210780⟩,
      ⟨extendPacket0 0x800080008004100d3008400080013, extendPacket0 0x40004000400110013002400040029, extendPacket0 0x7f807f807f8041410303181833000303⟩,
      ⟨extendPacket0 0x11001100110028000100210022001b, extendPacket0 0x1800180018001400190029000a002d, extendPacket0 0x4141414141414c800055141422220483⟩,
      ⟨extendPacket0 0x84008400840001004600d2000300dc, extendPacket0 0x220022002200190022002a00230006, extendPacket0 0x18181818181800550a0a060630030000⟩,
      ⟨extendPacket0 0x7000700070001700270027009100dc, extendPacket0 0x3000300030003b0023000700010006, extendPacket0 0x5500550055003034803000000000000⟩,
      ⟨extendPacket0 0x2a002a002a000b00060027009100dc, extendPacket0 0x45004500450047002a000700010006, extendPacket0 0x8a208a208a20483001e000000000000⟩,
      ⟨extendPacket0 0x9100910091002900410027009100dc, extendPacket0 0x4800480048000d0011000700010006, extendPacket0 0x21212121212100000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0xa0a0a0a0a0a0624423041c604b70350⟩,
      ⟨0, 2, extendPacket0 0xbea0bea0bea0bfb0c2c0a0a214013c7⟩,
      ⟨0, 3, extendPacket0 0x4b742a420a00350⟩,
      ⟨0, 4, extendPacket0 0x1140a1000000000000⟩,
      ⟨0, 5, extendPacket0 0x40a140a1129235451690⟩,
      ⟨0, 6, extendPacket0 0x362036203624141000005d000000000⟩,
      ⟨1, 2, extendPacket0 0x14201420142002820544080f12150485⟩,
      ⟨1, 3, extendPacket0 0x28204b7008702820000⟩,
      ⟨1, 4, extendPacket0 0x2820013000000000000⟩,
      ⟨1, 5, extendPacket0 0xc390c390c3902820013008702820000⟩,
      ⟨1, 6, extendPacket0 0x1742000005d000000000⟩,
      ⟨2, 3, extendPacket0 0x6550655065500f4c0968000000000485⟩,
      ⟨2, 4, extendPacket0 0x44104410441008880626000000000000⟩,
      ⟨2, 5, extendPacket0 0x14201420142041410626181f034715c0⟩,
      ⟨2, 6, extendPacket0 0x2ffb2ffb2ffb46850000000000000000⟩,
      ⟨3, 4, extendPacket0 0x5510551055105460544000000000000⟩,
      ⟨3, 5, extendPacket0 0xc2c101000000000⟩,
      ⟨3, 6, extendPacket0 0x4b104b104b115c00000000000000000⟩,
      ⟨4, 5, extendPacket0 0x5510551055100000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xdc00dc00dc0008000800d3002a0028, extendPacket0 0x600060006000400040013000e0014, extendPacket0 0x34803480348055004b00030310a41e00⟩,
      ⟨extendPacket0 0x19001900190021002900700051002a, extendPacket0 0x1c001c001c0009000d003000190025, extendPacket0 0x20c120c120c150050a14055041411806⟩,
      ⟨extendPacket0 0x600060006001600da00d5000a0002, extendPacket0 0x23002300230022000e003d001e0031, extendPacket0 0x140a140a140a0a0a4114005501e00606⟩,
      ⟨extendPacket0 0x170017001700940008002600210028, extendPacket0 0x3b003b003b00280004003e00290014, extendPacket0 0x348034803480c0c0000060650050000⟩,
      ⟨extendPacket0 0x13001300130003000800d3002a0028, extendPacket0 0x4900490049004300040013000e0014, extendPacket0 0x3030303030303030000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x2820282028256034230008714200000⟩,
      ⟨0, 2, extendPacket0 0x11711171117100000c2c03e550360a0a⟩,
      ⟨0, 3, extendPacket0 0x633063306334407441603e540840000⟩,
      ⟨0, 4, extendPacket0 0x1e001e001e00000000001e011771097⟩,
      ⟨0, 5, extendPacket0 0x282028202820000000007d515e51690⟩,
      ⟨0, 6, extendPacket0 0x282028202824141000005d000000000⟩,
      ⟨1, 2, extendPacket0 0x20a020a020a055610544008700000000⟩,
      ⟨1, 3, extendPacket0 0x8880888088814200635008700250000⟩,
      ⟨1, 4, extendPacket0 0x9680968096800000000000013d00000⟩,
      ⟨1, 5, extendPacket0 0xa0a0000008700000000⟩,
      ⟨1, 6, extendPacket0 0x282000005d000000000⟩,
      ⟨2, 3, extendPacket0 0x2ffb2ffb2ffb00000968000000250000⟩,
      ⟨2, 4, extendPacket0 0x2ffb2ffb2ffb00000000016743c30c0d⟩,
      ⟨2, 5, extendPacket0 0x14201420142000000000043041410c0d⟩,
      ⟨2, 6, extendPacket0 0x5510551055141410000000000000000⟩,
      ⟨3, 4, extendPacket0 0x4b104b104b10000000001e000000000⟩,
      ⟨3, 5, extendPacket0 0xc2e0000043000250000⟩,
      ⟨3, 6, extendPacket0 0x5510551055100000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x1e001e001e000000000000000000485⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xd200d200d200090021000700280008, extendPacket0 0x2100210021001d0009001700140004, extendPacket0 0x6060606060602851414004b34806600⟩,
      ⟨extendPacket0 0x220022002200dc00d20006000b0022, extendPacket0 0x41004100410024000a002e00270021, extendPacket0 0x6060606060666001414001e04836600⟩,
      ⟨extendPacket0 0xd200d200d2001f0021000100230008, extendPacket0 0x2100210021003f0009003900330004, extendPacket0 0x4830000005530030000⟩,
      ⟨extendPacket0 0xd200d200d200220021000700280008, extendPacket0 0x2100210021004a0009001700140004, extendPacket0 0x60060000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x42234230008734800000⟩,
      ⟨0, 2, extendPacket0 0x1206080f20857214⟩,
      ⟨0, 3, extendPacket0 0x4a604a409ef00000000⟩,
      ⟨0, 4, extendPacket0 0x282810970000⟩,
      ⟨0, 5, extendPacket0 0x60006000640a100000ddf21407691⟩,
      ⟨0, 6, extendPacket0 0x6000600060000000005d000000000⟩,
      ⟨1, 2, extendPacket0 0x25e65025000010970000⟩,
      ⟨1, 3, extendPacket0 0x62404a4008700000000⟩,
      ⟨1, 4, extendPacket0 0x2820000016716870000⟩,
      ⟨1, 5, extendPacket0 0x282000004b714050000⟩,
      ⟨1, 6, extendPacket0 0x546000005d000000000⟩,
      ⟨2, 3, extendPacket0 0x65470000080f00000000⟩,
      ⟨2, 4, extendPacket0 0x96802820000⟩,
      ⟨2, 5, extendPacket0 0x3620362036220a000000c3f01c51412⟩,
      ⟨2, 6, extendPacket0 0x12131213121360010000055700000000⟩,
      ⟨3, 4, extendPacket0 0x4a60000016700000000⟩,
      ⟨3, 6, extendPacket0 0x5460000000000000000⟩,
      ⟨4, 5, extendPacket0 0x55700000000⟩,
      ⟨4, 6, extendPacket0 0x241700000000⟩,
      ⟨5, 6, extendPacket0 0x15c015c015c000000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4695


namespace Levine.ChartWalshPrice.SignedPivot4_4695

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4695 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4695 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4695
