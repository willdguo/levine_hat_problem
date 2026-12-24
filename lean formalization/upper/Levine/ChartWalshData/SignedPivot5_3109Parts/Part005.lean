import Levine.ChartWalshData.SignedPivot5_3109Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_3109

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3109 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3109


namespace Levine.ChartWalshPrice.SignedPivot5_3109

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3109 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0xe600e600e600e600e6001200e600e6, 0x4a004a008b00aa006b00f400bb007b], 7, ![
    ⟨extendPacket0 0x111011101d1011101d1016101110111, extendPacket0 0x1410141024101410241003101410141⟩,
    ⟨extendPacket0 0x1e201e201e20122012201c801220122, extendPacket0 0x31223122312232223222288032223222⟩,
    ⟨extendPacket0 0xa000a0006000a00060019200a00060, extendPacket0 0x2640264016402640164305202640164⟩,
    ⟨extendPacket0 0x340034003400f400f400a000340034, extendPacket0 0x7828782878287b287b28026478287828⟩,
    ⟨extendPacket0 0xb000b0007000b000700084007000b0, extendPacket0 0x27002700170027001707a5801700270⟩,
    ⟨extendPacket0 0x1c801c801c801c801c800c001c801c8, extendPacket0 0x28802880288028802880030028802880⟩,
    ⟨extendPacket0 0x1000100010001000100010001000100, extendPacket0 0x54005400540054005400540054005400⟩], [
    ⟨16, [
      ⟨extendPacket0 0x34003401d601220122002401220034, extendPacket0 0x80008000a00020002001800020008, extendPacket0 0x28282828410a22222222181822225028⟩,
      ⟨extendPacket0 0xc700c7004300330007008d00340007, extendPacket0 0xb000b00130003000b001b0008000b, extendPacket0 0x4b004b121230030303108950284b00⟩,
      ⟨extendPacket0 0x152015201c101d601a101a1015201a1, extendPacket0 0x1200120015000a0011002100120011, extendPacket0 0x211221120055410a0330033033000330⟩,
      ⟨extendPacket0 0x1010101002300c701520108015b0084, extendPacket0 0x1500150017000b0012002200270018, extendPacket0 0x5500550303480312122a8001861818⟩,
      ⟨extendPacket0 0x2a002a004401a100830033015c0034, extendPacket0 0x2200220018001100130025002c0008, extendPacket0 0x8a208a24848033030032121408c0000⟩,
      ⟨extendPacket0 0x8a008a004a00440122002401220034, extendPacket0 0x260026002600180002001800020008, extendPacket0 0x1860186180618180000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x6b006b154937fc36e020af003e0150⟩,
      ⟨0, 2, extendPacket0 0x550055025401620000146101440000⟩,
      ⟨0, 3, extendPacket0 0x6b006b00004db70235035908b64dd0⟩,
      ⟨0, 4, extendPacket0 0x5500550000015c0235001b0144003e⟩,
      ⟨0, 5, extendPacket0 0x1b09cc0000⟩,
      ⟨1, 2, extendPacket0 0x15371537017d000000003c08145f1618⟩,
      ⟨1, 3, extendPacket0 0x3e003e65aa1cbc01220ba134804c80⟩,
      ⟨1, 4, extendPacket0 0x21b721b7151c164122d4088836ed164d⟩,
      ⟨1, 5, extendPacket0 0x290129013c36000000000888208a0000⟩,
      ⟨2, 3, extendPacket0 0x1c821c821c82016201220000503c1461⟩,
      ⟨2, 4, extendPacket0 0x3e003e003e006b01220b84006b0329⟩,
      ⟨2, 5, extendPacket0 0x8b608b6003e00000000030c006b0000⟩,
      ⟨3, 4, extendPacket0 0x4ceb08dd0000000000000a9a⟩,
      ⟨3, 5, extendPacket0 0x28022802280200000000000064bc0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x43004301e2008301c1011601160116, extendPacket0 0x1300130002001300150014000a000a, extendPacket0 0x300330031122211200550a0a0a0a0a0a⟩,
      ⟨extendPacket0 0x840084003300230155015201c1008a, extendPacket0 0x180018000300170019002400150026, extendPacket0 0x60186018330000331818330000551806⟩,
      ⟨extendPacket0 0x2400240034015b001900c90155008d, extendPacket0 0x1c001c000800270021002b0019002d, extendPacket0 0x181818182828018620c1209418181089⟩,
      ⟨extendPacket0 0x1e001e0007001e008a003a004a0009, extendPacket0 0x2a002a000b002a0026002e00260035, extendPacket0 0x208a208a004b208a1806018610c20285⟩,
      ⟨extendPacket0 0x15c015c0019003d001e0044004d0116, extendPacket0 0x2c002c0021003d002a0030002d000a, extendPacket0 0x408c408c0a41002d208a181802850000⟩,
      ⟨extendPacket0 0xc900c901e2008301c1011601160116, extendPacket0 0x3500350002001300150014000a000a, extendPacket0 0x28052805000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x145f145f379720df348020b4160c1618⟩,
      ⟨0, 2, extendPacket0 0x13d013d00000162005500000000003e⟩,
      ⟨0, 3, extendPacket0 0x8b608b608dd08dd003e004e006b006b⟩,
      ⟨0, 4, extendPacket0 0x162006b0070006b0105⟩,
      ⟨0, 5, extendPacket0 0x10301030201098108dd003e08dd0000⟩,
      ⟨1, 2, extendPacket0 0x35e835e814611434145f208a16321626⟩,
      ⟨1, 3, extendPacket0 0x34be34be099e003e34be03293e0e140a⟩,
      ⟨1, 4, extendPacket0 0x208a208a000020e1146100001461022c⟩,
      ⟨1, 5, extendPacket0 0x21b721b7283c00001cbc2b0e36860212⟩,
      ⟨2, 3, extendPacket0 0x4cd54cd515221cbc08e3238602061ce9⟩,
      ⟨2, 4, extendPacket0 0x3e003e00000055003e1f8e003e0105⟩,
      ⟨2, 5, extendPacket0 0x8880888006b0888003e208a003e0000⟩,
      ⟨3, 4, extendPacket0 0x446344630000006b08dd033208dd0aa4⟩,
      ⟨3, 5, extendPacket0 0x6c346c34280220b40888032920b40888⟩,
      ⟨4, 5, extendPacket0 0x1b00000888⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1e201e20024010101d6015b00330033, extendPacket0 0x20002001c0015000a002f00030003, extendPacket0 0x1122112250280055410a198030033003⟩,
      ⟨extendPacket0 0x1a101a100170155015c01d600430083, extendPacket0 0x110011001f0019002c003400130013, extendPacket0 0x330033048031818120c410a30033003⟩,
      ⟨extendPacket0 0x4d004d002a004a008d001e00330033, extendPacket0 0x2d002d00220026002d003600030003, extendPacket0 0x5280528008a208c45005208a00000000⟩,
      ⟨extendPacket0 0x1d801d8002d002d000900c800330033, extendPacket0 0x340034002900290035004200030003, extendPacket0 0x20942094108910890285780000000000⟩,
      ⟨extendPacket0 0x42004200240101000e015b00330033, extendPacket0 0x460046001c0015003e002f00030003, extendPacket0 0x60066006000000000186000000000000⟩], [
      ⟨0, 1, extendPacket0 0x155c155c145f0000165408b600000000⟩,
      ⟨0, 2, extendPacket0 0x6b013700001434017a0000⟩,
      ⟨0, 3, extendPacket0 0x4c804c80440800554cd5034200000000⟩,
      ⟨0, 4, extendPacket0 0x3e003e006b006b020b0070006b0105⟩,
      ⟨0, 5, extendPacket0 0x888088808dd08dd0888033200000000⟩,
      ⟨1, 2, extendPacket0 0x145f145f006b1434003e280200000279⟩,
      ⟨1, 3, extendPacket0 0x20b420b44d96000066890ba100000000⟩,
      ⟨1, 4, extendPacket0 0x21892189140a1461006b6499368634eb⟩,
      ⟨1, 5, extendPacket0 0x143414341c821cbc208a2b0e00000000⟩,
      ⟨1, 6, extendPacket0 0x70b670b6000000000000280200000000⟩,
      ⟨2, 3, extendPacket0 0x24102411daa1503445d173800000000⟩,
      ⟨2, 4, extendPacket0 0x2140214006b003e0122531503420329⟩,
      ⟨2, 5, extendPacket0 0x2140214006b08b60122141100000000⟩,
      ⟨2, 6, extendPacket0 0x3e003e000000000000000000000000⟩,
      ⟨3, 4, extendPacket0 0x8e308e3088808dd0000033200000000⟩,
      ⟨3, 5, extendPacket0 0x648264820888088864bc032900000000⟩,
      ⟨3, 6, extendPacket0 0x50025002000000000000000000000000⟩,
      ⟨4, 5, extendPacket0 0x8b608b6000000000000470400000000⟩,
      ⟨4, 6, extendPacket0 0x500200000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x3a003a001e008d008400090007003a, extendPacket0 0x360036002a002d0018000b000b0036, extendPacket0 0x1860186410a408c4848221148480186⟩,
      ⟨extendPacket0 0xe000e004d01d8001700840044000e, extendPacket0 0x3e003e002d0034001f00100018003e, extendPacket0 0x1860186420920944848601848480186⟩,
      ⟨extendPacket0 0x3a003a0009000e0084002d0007003a, extendPacket0 0x3600360035003e00180013000b0036, extendPacket0 0x285001e0000420900000000⟩,
      ⟨extendPacket0 0x3a003a003a0082008400090007003a, extendPacket0 0x360036003600460018000b000b0036, extendPacket0 0x18660060000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x260000000000000⟩,
      ⟨0, 2, extendPacket0 0x3e003e026020b4017a0000⟩,
      ⟨0, 3, extendPacket0 0x15601564ebf4cbe4ede001b4cbe0150⟩,
      ⟨0, 4, extendPacket0 0x20100000000442d00000000⟩,
      ⟨0, 5, extendPacket0 0x88808880000000000000000⟩,
      ⟨1, 2, extendPacket0 0x157714610329281900000000⟩,
      ⟨1, 3, extendPacket0 0x280228024cbe34be4fa900004eb82802⟩,
      ⟨1, 4, extendPacket0 0x14320df00004408026d0000⟩,
      ⟨1, 5, extendPacket0 0x283c283c0888003e000000000000283c⟩,
      ⟨1, 6, extendPacket0 0x70b60000000000000000⟩,
      ⟨2, 3, extendPacket0 0x550055512a14614ceb23b802530055⟩,
      ⟨2, 4, extendPacket0 0x2b1503420000⟩,
      ⟨2, 5, extendPacket0 0x3e0000000000000000⟩,
      ⟨2, 6, extendPacket0 0x3e0000000000000000⟩,
      ⟨3, 4, extendPacket0 0x8dd000003324ceb0000⟩,
      ⟨3, 5, extendPacket0 0x20b420b40000648200000000000020b4⟩,
      ⟨3, 6, extendPacket0 0x50020000000000000000⟩,
      ⟨4, 5, extendPacket0 0x8880000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3109


namespace Levine.ChartWalshPrice.SignedPivot5_3109

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3109 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3109 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3109


namespace Levine.ChartWalshPrice.SignedPivot5_3109

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3109 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3109
