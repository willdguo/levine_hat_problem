import Levine.ChartWalshData.SignedPivot4_477Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_477

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 477 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 477 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_477

namespace Levine.ChartWalshPrice.SignedPivot4_477

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 477 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_477

namespace Levine.ChartWalshPrice.SignedPivot4_477

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_477

namespace Levine.ChartWalshPrice.SignedPivot4_477

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 8 2 [0x18009e00120095], 7, ![
    ⟨extendPacket3 0xd900d1004100f2, extendPacket3 0x13816c0154055f02⟩,
    ⟨extendPacket3 0xfa007200a40051, extendPacket3 0x2082670240485401⟩,
    ⟨extendPacket3 0xa400a400880008, extendPacket3 0x4048404847807f80⟩,
    ⟨extendPacket3 0x98009000720090, extendPacket3 0x4784380467023804⟩,
    ⟨extendPacket3 0x40004000400040, extendPacket3 0x150015001500150⟩,
    ⟨extendPacket3 0x60006000600060, extendPacket3 0x160016001600160⟩,
    ⟨extendPacket3 0x800088008000a4, extendPacket3 0x3800478038004048⟩], [
    ⟨16, [
      ⟨extendPacket3 0x4100a30041006a, extendPacket3 0x900030001000d, extendPacket3 0x5005030350051806⟩,
      ⟨extendPacket3 0x3c004100880011, extendPacket3 0xc000900040012, extendPacket3 0x780500507801111⟩,
      ⟨extendPacket3 0x1f003200330019, extendPacket3 0xf001200090016, extendPacket3 0x1089660033000891⟩,
      ⟨extendPacket3 0x3d0035002d002a, extendPacket3 0x1500150017001d, extendPacket3 0x42092d0002850186⟩,
      ⟨extendPacket3 0x100060032006a, extendPacket3 0x19001e0018000d, extendPacket3 0x505180666000000⟩], [
      ⟨0, 1, extendPacket3 0x180107b300054408⟩,
      ⟨0, 2, extendPacket3 0x594060f445bf3480⟩,
      ⟨0, 3, extendPacket3 0x5e8b788d34802c81⟩,
      ⟨0, 4, extendPacket3 0x34845c2440d13cf⟩,
      ⟨0, 6, extendPacket3 0x4470⟩,
      ⟨1, 2, extendPacket3 0x400c45c243c30483⟩,
      ⟨1, 3, extendPacket3 0x6889380641411c82⟩,
      ⟨1, 4, extendPacket3 0x7cb000001ca⟩,
      ⟨1, 6, extendPacket3 0x4470⟩,
      ⟨2, 3, extendPacket3 0x44081004000001b2⟩,
      ⟨2, 4, extendPacket3 0x400c000001ca0330⟩,
      ⟨3, 4, extendPacket3 0x404100429c80886⟩,
      ⟨3, 6, extendPacket3 0x3003000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x23003300210033, extendPacket3 0x3000b0021000b, extendPacket3 0x3003300350050303⟩,
      ⟨extendPacket3 0x1e0001000d0022, extendPacket3 0x16001900270019, extendPacket3 0x410a050510a42442⟩,
      ⟨extendPacket3 0x22001500120039, extendPacket3 0x1a002500280026, extendPacket3 0x66002d00442220c1⟩,
      ⟨extendPacket3 0x30026003f0028, extendPacket3 0x33002e003f0034, extendPacket3 0x1111180604830780⟩,
      ⟨extendPacket3 0x1c003300210033, extendPacket3 0x3c000b0021000b, extendPacket3 0x618000000000000⟩], [
      ⟨0, 1, extendPacket3 0x2b3220071c8707b3⟩,
      ⟨0, 2, extendPacket3 0x42f624841d350a04⟩,
      ⟨0, 3, extendPacket3 0x59383806408b2a80⟩,
      ⟨0, 4, extendPacket3 0x19b3080505490282⟩,
      ⟨0, 5, extendPacket3 0x1b49248400780348⟩,
      ⟨1, 2, extendPacket3 0xff01b2000025b5⟩,
      ⟨1, 3, extendPacket3 0x5310d3401b20483⟩,
      ⟨1, 4, extendPacket3 0x287a0549000001ca⟩,
      ⟨1, 5, extendPacket3 0x1ca01b20483⟩,
      ⟨2, 3, extendPacket3 0x4408100401b22802⟩,
      ⟨2, 4, extendPacket3 0x135000001ca2084⟩,
      ⟨2, 5, extendPacket3 0x400c00000078214e⟩,
      ⟨3, 4, extendPacket3 0x1b2080501ca01ca⟩,
      ⟨3, 5, extendPacket3 0x4408100400780000⟩,
      ⟨3, 6, extendPacket3 0x3003000000000000⟩,
      ⟨4, 5, extendPacket3 0x1ca⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1d0021008400a3, extendPacket3 0x25002900320003, extendPacket3 0x1089414100780303⟩,
      ⟨extendPacket3 0x3e002700130008, extendPacket3 0x26003700390004, extendPacket3 0x410a484800334b00⟩,
      ⟨extendPacket3 0x2100130024003b, extendPacket3 0x29003b0042000f, extendPacket3 0x5500111148484803⟩,
      ⟨extendPacket3 0x3f0014001700a3, extendPacket3 0x3f003c004b0003, extendPacket3 0x483181848030000⟩], [
      ⟨0, 1, extendPacket3 0x87413904834e0c⟩,
      ⟨0, 2, extendPacket3 0x194c488e00002737⟩,
      ⟨0, 3, extendPacket3 0x408b588a70886c0a⟩,
      ⟨0, 4, extendPacket3 0x14d053104fb0000⟩,
      ⟨0, 5, extendPacket3 0x4fb0000⟩,
      ⟨0, 6, extendPacket3 0x2c810000⟩,
      ⟨1, 2, extendPacket3 0x400c007805310531⟩,
      ⟨1, 3, extendPacket3 0x2d33180101b20483⟩,
      ⟨1, 4, extendPacket3 0x87053100780000⟩,
      ⟨1, 5, extendPacket3 0x780000⟩,
      ⟨1, 6, extendPacket3 0x780000⟩,
      ⟨2, 3, extendPacket3 0x4470187900000000⟩,
      ⟨2, 4, extendPacket3 0x40f305490000⟩,
      ⟨2, 5, extendPacket3 0x5490000⟩,
      ⟨2, 6, extendPacket3 0x5310000⟩,
      ⟨3, 4, extendPacket3 0x549000001b20000⟩,
      ⟨3, 5, extendPacket3 0x1b20000⟩,
      ⟨3, 6, extendPacket3 0x3003000019b30000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xa3002b002c0031, extendPacket3 0x43004300060022, extendPacket3 0x303048304c85500⟩,
      ⟨extendPacket3 0x19001f001f0013, extendPacket3 0x51004f000f003b, extendPacket3 0xa41208a10891111⟩,
      ⟨extendPacket3 0x3a00190001001b, extendPacket3 0x5200510011003f, extendPacket3 0x942221114414411⟩,
      ⟨extendPacket3 0xa3006c002c0031, extendPacket3 0x43005400060022, extendPacket3 0x61800000000⟩], [
      ⟨0, 1, extendPacket3 0x33334f3d18791d30⟩,
      ⟨0, 2, extendPacket3 0x608c408b4139⟩,
      ⟨0, 3, extendPacket3 0x44085c094139⟩,
      ⟨0, 4, extendPacket3 0x3cf65bd5c09560d⟩,
      ⟨0, 6, extendPacket3 0x2802000000000000⟩,
      ⟨1, 2, extendPacket3 0x4074468a44700531⟩,
      ⟨1, 3, extendPacket3 0x41392d3341391c82⟩,
      ⟨1, 4, extendPacket3 0x87000041410000⟩,
      ⟨1, 6, extendPacket3 0x1801000000000000⟩,
      ⟨2, 3, extendPacket3 0x408b2c810000⟩,
      ⟨2, 4, extendPacket3 0x413900000330⟩,
      ⟨2, 6, extendPacket3 0x1b230030000⟩,
      ⟨3, 6, extendPacket3 0x1b200000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x240012006c0002, extendPacket3 0x44002200160029, extendPacket3 0x4848660006180066⟩,
      ⟨extendPacket3 0x70088001e000a, extendPacket3 0x470040001e002d, extendPacket3 0x4848078001980066⟩,
      ⟨extendPacket3 0x240018000c0002, extendPacket3 0x44004800360029, extendPacket3 0x618007800000⟩], [
      ⟨0, 1, extendPacket3 0x3084493c44700000⟩,
      ⟨0, 2, extendPacket3 0x78000059382802⟩,
      ⟨0, 3, extendPacket3 0x588a4408000029b0⟩,
      ⟨0, 4, extendPacket3 0x1ca0000⟩,
      ⟨0, 5, extendPacket3 0x608c00000000⟩,
      ⟨0, 6, extendPacket3 0x2802613e00000000⟩,
      ⟨1, 2, extendPacket3 0x78000044700000⟩,
      ⟨1, 3, extendPacket3 0x68892c8100780000⟩,
      ⟨1, 5, extendPacket3 0x60100000000⟩,
      ⟨1, 6, extendPacket3 0x1801060100000000⟩,
      ⟨2, 3, extendPacket3 0x29b00934⟩,
      ⟨2, 5, extendPacket3 0x7cb0078⟩,
      ⟨2, 6, extendPacket3 0x30030000⟩,
      ⟨3, 4, extendPacket3 0x780000⟩,
      ⟨3, 6, extendPacket3 0x300301b200000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x20007003e0007, extendPacket3 0x2a0007002e0043, extendPacket3 0x6600484861804848⟩,
      ⟨extendPacket3 0x18003400080034, extendPacket3 0x48000c00440048, extendPacket3 0x660048482d004848⟩,
      ⟨extendPacket3 0x20007003b0007, extendPacket3 0x2a0007004d0043, extendPacket3 0x4c800000⟩], [
      ⟨0, 1, extendPacket3 0x1a04608c0000500c⟩,
      ⟨0, 2, extendPacket3 0x7801b20000⟩,
      ⟨0, 3, extendPacket3 0x6c0a6db85c09⟩,
      ⟨0, 5, extendPacket3 0x282000044080000⟩,
      ⟨0, 6, extendPacket3 0x28200006c0a0078⟩,
      ⟨1, 2, extendPacket3 0x7801b20000⟩,
      ⟨1, 3, extendPacket3 0x44082c8168f11c82⟩,
      ⟨1, 5, extendPacket3 0x2885000000000000⟩,
      ⟨1, 6, extendPacket3 0x3084000000000078⟩,
      ⟨2, 3, extendPacket3 0x7800000000⟩,
      ⟨2, 5, extendPacket3 0x4830000⟩,
      ⟨2, 6, extendPacket3 0x4830000⟩,
      ⟨3, 5, extendPacket3 0x4408000029c80000⟩,
      ⟨3, 6, extendPacket3 0x4408000029b00078⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_477

namespace Levine.ChartWalshPrice.SignedPivot4_477

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 4 477 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 477 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_477

namespace Levine.ChartWalshPrice.SignedPivot4_477

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 4 477 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_477

namespace Levine.ChartWalshPrice.SignedPivot4_477

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_477

namespace Levine.ChartWalshPrice.SignedPivot4_477

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 3 0

def packet4 : Section.Packet :=
  ⟨3, masks 8 3 [0xd600d600d600d60058005a005b003d], 7, ![
    ⟨extendPacket4 0x510051005100510051005100d90072, extendPacket4 0x54015401540154015401540113816702⟩,
    ⟨extendPacket4 0xf200f200f200f2007200a400a40051, extendPacket4 0x5f025f025f025f026702404840485401⟩,
    ⟨extendPacket4 0x800080008000800a400fa00fa00a4, extendPacket4 0x7f807f807f807f804048208220824048⟩,
    ⟨extendPacket4 0x900090009000900098009800980098, extendPacket4 0x38043804380438044784478447844784⟩,
    ⟨extendPacket4 0xc000c000c000c000c800c800c80040, extendPacket4 0x395039503950395046d046d046d00150⟩,
    ⟨extendPacket4 0xa400a400a400a400e800e800e800e8, extendPacket4 0x404840484048404846e046e046e046e0⟩,
    ⟨extendPacket4 0xe000e000e000e00080008000800080, extendPacket4 0x39603960396039603800380038003800⟩], [
    ⟨16, [
      ⟨extendPacket4 0x6a006a006a006a00f400330041004c, extendPacket4 0xe000e000e000e001c000d00090024, extendPacket4 0x180618061806180641140303500502a8⟩,
      ⟨extendPacket4 0x3c003c003c003c004c00f4006c006a, extendPacket4 0x2c002c002c002c0024001a00120049, extendPacket4 0x34803480348034802a8411406181806⟩,
      ⟨extendPacket4 0x6c006c006c006c001d000e00f4001a, extendPacket4 0x340034003400340025001e001a0061, extendPacket4 0x61806180618061852800198411410c2⟩,
      ⟨extendPacket4 0x3d003d003d003d003e004c00030039, extendPacket4 0x350035003500350026002200350062, extendPacket4 0x5280528052805280410a02a811110a41⟩,
      ⟨extendPacket4 0xf400f400f400f400210012001c0005, extendPacket4 0x3800380038003800290024003a006e, extendPacket4 0x4114411441144114500544220618002d⟩,
      ⟨extendPacket4 0x12001200120012000300210041004c, extendPacket4 0x420042004200420033002900090024, extendPacket4 0x6600660066006600033050500000000⟩,
      ⟨extendPacket4 0x1a001a001a001a00f400330041004c, extendPacket4 0x46004600460046001c000d00090024, extendPacket4 0x8a208a208a208a20000000000000000⟩], [
      ⟨0, 1, extendPacket4 0x1704170417041704430f447001b23714⟩,
      ⟨0, 2, extendPacket4 0x45ba45ba45ba45ba1c36408b18010601⟩,
      ⟨0, 3, extendPacket4 0x44084408440844085d0f5abe5b0d0427⟩,
      ⟨0, 4, extendPacket4 0x4fb000018790000⟩,
      ⟨0, 5, extendPacket4 0x14341434143414340078044d1b4901ca⟩,
      ⟨0, 6, extendPacket4 0x1b31⟩,
      ⟨1, 2, extendPacket4 0x2a802a802a802a80044f00784044045f⟩,
      ⟨1, 3, extendPacket4 0x3f063f063f063f06053106cf00cf0427⟩,
      ⟨1, 4, extendPacket4 0x1e001e001e001e000437408b00b7016e⟩,
      ⟨1, 5, extendPacket4 0xa340a340a340a340078403d408b0078⟩,
      ⟨1, 6, extendPacket4 0xecf0ecf0ecf0ecf0000000000002802⟩,
      ⟨2, 3, extendPacket4 0x90409040904090440472e03413900dc⟩,
      ⟨2, 4, extendPacket4 0x2fa02fa02fa02fa40f3007800780000⟩,
      ⟨2, 5, extendPacket4 0x1b201b201b201b240f300b600000000⟩,
      ⟨2, 6, extendPacket4 0x1b201b201b201b20000000000000078⟩,
      ⟨3, 4, extendPacket4 0x8b608b608b608b6017e00ce40440000⟩,
      ⟨3, 5, extendPacket4 0x8ce08ce08ce08ce010607054408016e⟩,
      ⟨3, 6, extendPacket4 0x3003000019b3⟩,
      ⟨4, 5, extendPacket4 0x1ca01ca01ca01ca0078000000000000⟩,
      ⟨4, 6, extendPacket4 0x1ca01ca01ca01ca0000000000000000⟩,
      ⟨5, 6, extendPacket4 0x1879⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xa300a300a300a30023003c004c002d, extendPacket4 0x30003000300030003000a0022001e, extendPacket4 0x303030303030303030304c802a8408c⟩,
      ⟨extendPacket4 0x8000800080008003c006c0012003e, extendPacket4 0x4000400040004000c001200240025, extendPacket4 0x4b004b004b004b00078006184422410a⟩,
      ⟨extendPacket4 0x3b003b003b003b006c003d000d0021, extendPacket4 0xf000f000f000f00140013002b002a, extendPacket4 0x480348034803480306185280408c0505⟩,
      ⟨extendPacket4 0xa300a300a300a3003d0001002e002f, extendPacket4 0x300030003000300150019002e0037, extendPacket4 0x4209505001860483⟩,
      ⟨extendPacket4 0xa300a300a300a3001e003c0018002d, extendPacket4 0x30003000300030016000a0048001e, extendPacket4 0x4092000007800000⟩], [
      ⟨0, 1, extendPacket4 0x4e3c4e3c4e3c4e3c403f584403480427⟩,
      ⟨0, 2, extendPacket4 0x531053105310531403f000000004408⟩,
      ⟨0, 3, extendPacket4 0x408b408b408b408b45ba5a0842be0000⟩,
      ⟨0, 4, extendPacket4 0x48300b60000016e⟩,
      ⟨0, 5, extendPacket4 0x34800dc⟩,
      ⟨0, 6, extendPacket4 0x3300000⟩,
      ⟨1, 2, extendPacket4 0x27072707270727070236000040f3402f⟩,
      ⟨1, 3, extendPacket4 0x280228022802280203300078408b0531⟩,
      ⟨1, 4, extendPacket4 0x1b2007800000427⟩,
      ⟨1, 5, extendPacket4 0xb70000⟩,
      ⟨2, 3, extendPacket4 0x414100000586419d⟩,
      ⟨2, 4, extendPacket4 0x402f⟩,
      ⟨2, 5, extendPacket4 0x78408b⟩,
      ⟨3, 4, extendPacket4 0x1ca04fb0000016e⟩,
      ⟨3, 5, extendPacket4 0x48300dc⟩,
      ⟨3, 6, extendPacket4 0x4830000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x330033003300330002001d0023001d, extendPacket4 0xb000b000b000b002a002300050026, extendPacket4 0x30033003300330032442108930035280⟩,
      ⟨extendPacket4 0x320032003200320084002e003200a3, extendPacket4 0x120012001200120034002e00140043, extendPacket4 0x24422442244224420078410a66000303⟩,
      ⟨extendPacket4 0xf500f500f500f5001c0018002d0018, extendPacket4 0x21002100210021003c0048001b0048, extendPacket4 0x144114411441144104b0198052801980⟩,
      ⟨extendPacket4 0x33003300330033003f0017003f003b, extendPacket4 0xb000b000b000b003f004f003f004b, extendPacket4 0x208a480304834803⟩], [
      ⟨0, 1, extendPacket4 0x4830483048304836c0a00781a831d30⟩,
      ⟨0, 2, extendPacket4 0x2106210621062106007818b733840601⟩,
      ⟨0, 3, extendPacket4 0x483048304830483000004835e8b01b2⟩,
      ⟨0, 4, extendPacket4 0x45c245c245c245c244c400ce19cb0000⟩,
      ⟨0, 5, extendPacket4 0x10b710b710b710b700005c0900cf479c⟩,
      ⟨0, 6, extendPacket4 0x5c0900005f39⟩,
      ⟨1, 2, extendPacket4 0x9040904090409046c0a007840f31c26⟩,
      ⟨1, 3, extendPacket4 0x1c821c821c821c82000001ca447019b3⟩,
      ⟨1, 4, extendPacket4 0x1ca01ca01ca01ca28ce00000000016e⟩,
      ⟨1, 5, extendPacket4 0x5310531053105310000000000001c5e⟩,
      ⟨1, 6, extendPacket4 0x180100001c26⟩,
      ⟨2, 3, extendPacket4 0x2802280228022802007829b001b240f3⟩,
      ⟨2, 4, extendPacket4 0x21062106210621064047000028020000⟩,
      ⟨2, 5, extendPacket4 0xce00cf0000⟩,
      ⟨2, 6, extendPacket4 0x18b700000000⟩,
      ⟨3, 4, extendPacket4 0x78000001ca0000⟩,
      ⟨3, 5, extendPacket4 0x780549048301ca⟩,
      ⟨3, 6, extendPacket4 0x3532000001b2⟩,
      ⟨4, 5, extendPacket4 0x41414141414141410000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x3a003a003a003a006a001c000e0016, extendPacket4 0x16001600160016004a003a001e0055, extendPacket4 0x94209420942094218060198410a1818⟩,
      ⟨extendPacket4 0xf000f000f000f0019001300310035, extendPacket4 0x270027002700270051003d00210056, extendPacket4 0x4b004b004b004b20c1211241410909⟩,
      ⟨extendPacket4 0x35003500350035003a00190024002a, extendPacket4 0x310031003100310052005100420059, extendPacket4 0x90909090909090910c22a8048481144⟩,
      ⟨extendPacket4 0x3a003a003a003a0025001600070009, extendPacket4 0x16001600160016005d00560047005a, extendPacket4 0x28050a0a48030055⟩], [
      ⟨0, 1, extendPacket4 0xd870d870d870d87703c1c340105702c⟩,
      ⟨0, 2, extendPacket4 0x5310531053105315c71280230030549⟩,
      ⟨0, 3, extendPacket4 0x18b5473801b2419d⟩,
      ⟨0, 4, extendPacket4 0x549054905490549000000b601ca0078⟩,
      ⟨0, 5, extendPacket4 0x4408010500dc⟩,
      ⟨0, 6, extendPacket4 0x28026c0a28b51801⟩,
      ⟨1, 2, extendPacket4 0xc350c350c350c356d7400ce00785c09⟩,
      ⟨1, 3, extendPacket4 0x28b64738408b1917⟩,
      ⟨1, 4, extendPacket4 0x7cb07cb07cb07cb010600b6408b0078⟩,
      ⟨1, 5, extendPacket4 0x8ce08ce08ce08ce0000408b40440000⟩,
      ⟨1, 6, extendPacket4 0x1801583c00782802⟩,
      ⟨2, 3, extendPacket4 0x1062b3201b24141⟩,
      ⟨2, 4, extendPacket4 0x3480348034803480000007800cf0116⟩,
      ⟨2, 5, extendPacket4 0x780078007800780000280200000000⟩,
      ⟨2, 6, extendPacket4 0x1801280218b60000⟩,
      ⟨3, 4, extendPacket4 0x106000000000078⟩,
      ⟨3, 5, extendPacket4 0x48300000000⟩,
      ⟨3, 6, extendPacket4 0x48300000000⟩,
      ⟨4, 5, extendPacket4 0x1ca01ca01ca01ca0000000000000000⟩,
      ⟨4, 6, extendPacket4 0x1801000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x2100210021002100a3008400150023, extendPacket4 0x490049004900490043003200630003, extendPacket4 0x11441144114411440303007828283003⟩,
      ⟨extendPacket4 0x2900290029002900180025003600f5, extendPacket4 0x4d004d004d004d0048005b00660006, extendPacket4 0x8c408c408c408c44b00210c0a0a1441⟩,
      ⟨extendPacket4 0x28002800280028003b002a00290032, extendPacket4 0x54005400540054004b005c00690011, extendPacket4 0x19801980198019804803114422442442⟩,
      ⟨extendPacket4 0x2100210021002100a300a0000a0023, extendPacket4 0x4900490049004900430070006c0003, extendPacket4 0x303000660000⟩], [
      ⟨0, 1, extendPacket4 0x14341434143414343704007802fa740b⟩,
      ⟨0, 2, extendPacket4 0x15861586158615864470348033844141⟩,
      ⟨0, 3, extendPacket4 0x1c821c821c821c8204831d861a340000⟩,
      ⟨0, 4, extendPacket4 0xcc000001ca6c0a⟩,
      ⟨0, 5, extendPacket4 0x1c4c00780000⟩,
      ⟨0, 6, extendPacket4 0x2802000028020000⟩,
      ⟨1, 2, extendPacket4 0xc350c350c350c35447028b4683e5c71⟩,
      ⟨1, 3, extendPacket4 0x53105310531053107b3017c00000000⟩,
      ⟨1, 4, extendPacket4 0x180118011801180100cc00b600000000⟩,
      ⟨1, 5, extendPacket4 0x7800b70000⟩,
      ⟨1, 6, extendPacket4 0x1801007800000000⟩,
      ⟨2, 3, extendPacket4 0x8b608b608b608b600002d85418e0000⟩,
      ⟨2, 4, extendPacket4 0x1ca01ca01ca01ca0000000000004141⟩,
      ⟨2, 5, extendPacket4 0x28cc00780000⟩,
      ⟨2, 6, extendPacket4 0x18010000⟩,
      ⟨3, 4, extendPacket4 0x1ca0000⟩,
      ⟨3, 5, extendPacket4 0x48300780000⟩,
      ⟨3, 6, extendPacket4 0x30030000⟩,
      ⟨4, 6, extendPacket4 0x7800000000⟩,
      ⟨5, 6, extendPacket4 0x7800000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x100010001000100f50039003c003c, extendPacket4 0x1900190019001900050061000a000c, extendPacket4 0x5500550055005514410a4104c804c8⟩,
      ⟨extendPacket4 0x900090009000900010036001f001f, extendPacket4 0x1d001d001d001d00190066000f000f, extendPacket4 0x5500550055005514411e0010891089⟩,
      ⟨extendPacket4 0x100010001000100f5000500110011, extendPacket4 0x190019001900190005006b00110012, extendPacket4 0x240914411441⟩,
      ⟨extendPacket4 0x100010001000100f50004003c003c, extendPacket4 0x1900190019001900050072000a000c, extendPacket4 0x304800000000⟩], [
      ⟨0, 1, extendPacket4 0x1d301d301d301d3000005c0918795c09⟩,
      ⟨0, 2, extendPacket4 0x5310531053105311801440818010078⟩,
      ⟨0, 3, extendPacket4 0x1c821c821c821c825c09420904834408⟩,
      ⟨0, 4, extendPacket4 0x5c091c4c18014408⟩,
      ⟨0, 5, extendPacket4 0xdc⟩,
      ⟨0, 6, extendPacket4 0x280200000000⟩,
      ⟨1, 2, extendPacket4 0xc350c350c350c3505314045403c5c09⟩,
      ⟨1, 3, extendPacket4 0x1d301d301d301d300000468a447019b3⟩,
      ⟨1, 4, extendPacket4 0xce4044196f⟩,
      ⟨1, 6, extendPacket4 0x180100000000⟩,
      ⟨2, 3, extendPacket4 0x90409040904090441412a8068894141⟩,
      ⟨2, 4, extendPacket4 0x78007800780078404728cc00004141⟩,
      ⟨2, 6, extendPacket4 0x180100000000⟩,
      ⟨3, 4, extendPacket4 0x48344080000⟩,
      ⟨3, 6, extendPacket4 0x30030000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x7000700070007001f00f500a3000e, extendPacket4 0x23002300230023000f00030045001d, extendPacket4 0x4848484848484848244214410303001e⟩,
      ⟨extendPacket4 0x340034003400340022000f00350002, extendPacket4 0x28002800280028001a000700530029, extendPacket4 0x48484848484848482442300309090606⟩,
      ⟨extendPacket4 0x7000700070007001f00320016000c, extendPacket4 0x23002300230023000f001400560034, extendPacket4 0x24420a0a0618⟩], [
      ⟨0, 1, extendPacket4 0x503c503c503c503c2802447043bb0000⟩,
      ⟨0, 2, extendPacket4 0x4470740b3003076f⟩,
      ⟨0, 3, extendPacket4 0x588a588a588a588a00000000588a0601⟩,
      ⟨0, 4, extendPacket4 0x4408440803874656⟩,
      ⟨0, 5, extendPacket4 0x780078007800780000000000000116⟩,
      ⟨0, 6, extendPacket4 0x28020000⟩,
      ⟨1, 2, extendPacket4 0x2802684700cf0000⟩,
      ⟨1, 3, extendPacket4 0x18011801180118010000000000000000⟩,
      ⟨1, 4, extendPacket4 0x2802404500000000⟩,
      ⟨1, 5, extendPacket4 0x780078007800780000000000000000⟩,
      ⟨2, 3, extendPacket4 0x29b000dc⟩,
      ⟨2, 4, extendPacket4 0x4047280200cf4141⟩,
      ⟨2, 5, extendPacket4 0xdc⟩,
      ⟨2, 6, extendPacket4 0x18010000⟩,
      ⟨3, 4, extendPacket4 0xdc⟩,
      ⟨3, 5, extendPacket4 0x780078007800780000000000000116⟩,
      ⟨3, 6, extendPacket4 0x30030000⟩,
      ⟨4, 5, extendPacket4 0xdc⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x60006000600060024002f00090013, extendPacket4 0x3a003a003a003a004400370059003b, extendPacket4 0x1e001e001e001e4848004b08c43003⟩,
      ⟨extendPacket4 0xe000e000e000e00070024002a0024, extendPacket4 0x3e003e003e003e00470042005c0044, extendPacket4 0x1e001e001e001e4848484808c47800⟩,
      ⟨extendPacket4 0x60006000600060024002b00090007, extendPacket4 0x3a003a003a003a0044004500590047, extendPacket4 0x480300004803⟩], [
      ⟨0, 1, extendPacket4 0x703c5c094044702c⟩,
      ⟨0, 2, extendPacket4 0x78708830b42802⟩,
      ⟨0, 3, extendPacket4 0x403c2802⟩,
      ⟨0, 4, extendPacket4 0x48300002802⟩,
      ⟨0, 5, extendPacket4 0x44d00002802⟩,
      ⟨0, 6, extendPacket4 0x28022c3728022802⟩,
      ⟨1, 2, extendPacket4 0x2802280228022802007800ce40441801⟩,
      ⟨1, 3, extendPacket4 0x29b029b029b029b00000048300001801⟩,
      ⟨1, 4, extendPacket4 0xce00001801⟩,
      ⟨1, 5, extendPacket4 0xce00001801⟩,
      ⟨1, 6, extendPacket4 0x1801187900001801⟩,
      ⟨2, 3, extendPacket4 0x90409040904090400000000403c0000⟩,
      ⟨2, 4, extendPacket4 0x78007800780078000000ce00000000⟩,
      ⟨2, 5, extendPacket4 0x78007800780078000000ce00000000⟩,
      ⟨2, 6, extendPacket4 0x18b718010000⟩,
      ⟨3, 4, extendPacket4 0x48300000000⟩,
      ⟨3, 5, extendPacket4 0x48300000000⟩,
      ⟨3, 6, extendPacket4 0x48300000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_477

namespace Levine.ChartWalshPrice.SignedPivot4_477

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 4 477 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 477 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_477

namespace Levine.ChartWalshPrice.SignedPivot4_477

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 4 477 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_477
