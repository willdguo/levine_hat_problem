import Levine.ChartWalshData.SignedPivot4_1291Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_1291

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1291


namespace Levine.ChartWalshPrice.SignedPivot4_1291

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1291 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1291


namespace Levine.ChartWalshPrice.SignedPivot4_1291

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1291 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x9b009b009500b2009f007a00b8007e], 7, ![
    ⟨extendPacket0 0x31003100d200310031003100310031, extendPacket0 0x55015501694255015501550155015501⟩,
    ⟨extendPacket0 0xec00ec003100e4007200e400720072, extendPacket0 0x8880888550177086002770860026002⟩,
    ⟨extendPacket0 0x7200720008000800e4007200e400ec, extendPacket0 0x600260027f807f807708600277080888⟩,
    ⟨extendPacket0 0x18001800b000b20018001800180018, extendPacket0 0x7f847f8409446f227f847f847f847f84⟩,
    ⟨extendPacket0 0x880088002000d00088008000880080, extendPacket0 0x7690769000500f247690091076900910⟩,
    ⟨extendPacket0 0xc800c80060004000c800c800c800c8, extendPacket0 0x70a070a00660063070a070a070a070a0⟩,
    ⟨extendPacket0 0xa800a800e400a000a800a800a000a8, extendPacket0 0x76c076c07708094076c076c0094076c0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x7c007c003900e40031003100310031, extendPacket0 0x1a001a000600020001000100010001, extendPacket0 0x19801982a8033005500550055005500⟩,
      ⟨extendPacket0 0xe200e20062000800e4002700e40086, extendPacket0 0x1c001c00090004000400170004000e, extendPacket0 0x60066006600607803300410a3300140a⟩,
      ⟨extendPacket0 0xe000e00830083001800ea0018001e, extendPacket0 0x1e001e002300090008001c00080016, extendPacket0 0x1e001e12213003078014140780410a⟩,
      ⟨extendPacket0 0x240024008b008b001e000e001e0031, extendPacket0 0x2200220027000d0016001e00160001, extendPacket0 0x2828282840a104836180001e61800000⟩,
      ⟨extendPacket0 0x150015000a00e40031003100310031, extendPacket0 0x230023002d00020001000100010001, extendPacket0 0x9090909180600000000000000000000⟩,
      ⟨extendPacket0 0x8b008b003900e40031003100310031, extendPacket0 0x250025000600020001000100010001, extendPacket0 0x40a140a1000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x909090961f833520000206e00001420⟩,
      ⟨0, 2, extendPacket0 0x6001600162df01cf5002344e50025552⟩,
      ⟨0, 3, extendPacket0 0x25da25da690816880550142005505552⟩,
      ⟨0, 4, extendPacket0 0x5ac05ac000000000000500200000000⟩,
      ⟨0, 5, extendPacket0 0xfc00fc498200000000000000000000⟩,
      ⟨1, 2, extendPacket0 0x208a208a180f03510000600100000000⟩,
      ⟨1, 3, extendPacket0 0x10501051170214501f9206e01f94172⟩,
      ⟨1, 4, extendPacket0 0x6001055060014067⟩,
      ⟨1, 5, extendPacket0 0x8f008f0000000000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x60016001007601cf0000217300000909⟩,
      ⟨2, 4, extendPacket0 0x60fd60fd0000000003a5000003e50909⟩,
      ⟨2, 5, extendPacket0 0x60fd60fd02a800000000000000000000⟩,
      ⟨3, 4, extendPacket0 0x4a904a90000000002a8000002a80909⟩,
      ⟨3, 5, extendPacket0 0x9090909018f00000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x310031003100e900a700a700a70029, extendPacket0 0x10001000200150007000700070009, extendPacket0 0x55005500550024244209420942090285⟩,
      ⟨extendPacket0 0x29002900e3000d00290029002900ea, extendPacket0 0x9000900030017000900090009001a, extendPacket0 0x2a802a80300350280285028502850606⟩,
      ⟨extendPacket0 0x88008800080062008e008e008e008b, extendPacket0 0x10001000040018000e000e000e0023, extendPacket0 0x3480348066006006408c408c408c0483⟩,
      ⟨extendPacket0 0x27002700eb008600a700a700a70029, extendPacket0 0x1700170007001a0007000700070009, extendPacket0 0x4b004b000303140a0000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x417241727088649e010d011d014d2173⟩,
      ⟨0, 2, extendPacket0 0x6104610463265552045d011d041d1980⟩,
      ⟨0, 3, extendPacket0 0x4422442200005564407f489f403f6715⟩,
      ⟨0, 4, extendPacket0 0x118c118c0000003605a40d4405e4496e⟩,
      ⟨0, 5, extendPacket0 0x45db⟩,
      ⟨1, 2, extendPacket0 0x8f008f00601284c0351035103510000⟩,
      ⟨1, 3, extendPacket0 0x8f008f00000390a00f40abc00b44336⟩,
      ⟨1, 4, extendPacket0 0xaa40aa40000217300000d4400004067⟩,
      ⟨1, 5, extendPacket0 0x408b⟩,
      ⟨2, 3, extendPacket0 0x62a962a900001170025c00e4021c08f0⟩,
      ⟨2, 4, extendPacket0 0x600160010000003605a4000005e409e5⟩,
      ⟨2, 5, extendPacket0 0x1895⟩,
      ⟨3, 4, extendPacket0 0x6010601000021450000000000000fe4⟩,
      ⟨3, 5, extendPacket0 0x909⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x180018008100310088001800880018, extendPacket0 0x80008000a00010010000800100008, extendPacket0 0x1e001e005005550034801e0034803480⟩,
      ⟨extendPacket0 0x860086008900e1002f0016002f002f, extendPacket0 0xe000e000e00110017001600170017, extendPacket0 0x140a140a0285500534801e0034803480⟩,
      ⟨extendPacket0 0x160016001100050088001800880018, extendPacket0 0x160016001200130010000800100008, extendPacket0 0xa0a0a0a550005050000000000000000⟩,
      ⟨extendPacket0 0x180018002800310088001800880018, extendPacket0 0x80008001400010010000800100008, extendPacket0 0x78000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x142014200da00601752c1420756c7534⟩,
      ⟨0, 2, extendPacket0 0x14201420055000005002142050025da2⟩,
      ⟨0, 3, extendPacket0 0x44224422000013d80000142000005552⟩,
      ⟨0, 4, extendPacket0 0x442244224104555205a4142005e45d4e⟩,
      ⟨1, 2, extendPacket0 0x8f008f00e8700006001035160016001⟩,
      ⟨1, 3, extendPacket0 0xa580a585002117001f9035101f961f8⟩,
      ⟨1, 4, extendPacket0 0x80c080c1106003600000b4500006001⟩,
      ⟨2, 3, extendPacket0 0x4223422302de000000000909000008f0⟩,
      ⟨2, 4, extendPacket0 0x408b408b02a8000005a4000005e409e5⟩,
      ⟨3, 4, extendPacket0 0x6010601000000000000090900000909⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1291


namespace Levine.ChartWalshPrice.SignedPivot4_1291

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1291 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1291 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1291
