import Levine.ChartWalshData.SignedPivot4_457Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_457

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 457 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 457 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_457

namespace Levine.ChartWalshPrice.SignedPivot4_457

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 457 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_457

namespace Levine.ChartWalshPrice.SignedPivot4_457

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

end Levine.ChartWalshPrice.SignedPivot4_457

namespace Levine.ChartWalshPrice.SignedPivot4_457

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0x11001100d700b1, 0xaa00aa00aa00aa], 6, ![
    ⟨extendPacket1 0xa400a400d900a4, extendPacket1 0x6008600833c16008⟩,
    ⟨extendPacket1 0x62006200fa0072, extendPacket1 0x6706670600c26702⟩,
    ⟨extendPacket1 0x51005100980051, extendPacket1 0x5401540167c45401⟩,
    ⟨extendPacket1 0xc800c800c80098, extendPacket1 0x66906690669067c4⟩,
    ⟨extendPacket1 0xe000e000a40040, extendPacket1 0x1920192060080150⟩,
    ⟨extendPacket1 0x88008800e000e0, extendPacket1 0x67c067c019201920⟩], [
    ⟨16, [
      ⟨extendPacket1 0xf500f5002300f5, extendPacket1 0x5000500030005, extendPacket1 0x2409240903032409⟩,
      ⟨extendPacket1 0x33003300410023, extendPacket1 0x6000600050006, extendPacket1 0x303030350050303⟩,
      ⟨extendPacket1 0x6c006c0011003c, extendPacket1 0x9000900090009, extendPacket1 0x618061855000348⟩,
      ⟨extendPacket1 0xaa00aa00aa0032, extendPacket1 0xa000a000e0012, extendPacket1 0x186018601862442⟩,
      ⟨extendPacket1 0xe000e003c00f5, extendPacket1 0xb000b00140005, extendPacket1 0x2094209407800000⟩], [
      ⟨0, 1, extendPacket1 0x6255625500470330⟩,
      ⟨0, 2, extendPacket1 0x405b405b16672409⟩,
      ⟨0, 3, extendPacket1 0x208a208a1066205a⟩,
      ⟨0, 4, extendPacket1 0x3e00000⟩,
      ⟨1, 2, extendPacket1 0x6163616300470737⟩,
      ⟨1, 3, extendPacket1 0x252025202822208⟩,
      ⟨1, 4, extendPacket1 0x256b⟩,
      ⟨2, 3, extendPacket1 0x16201620444f0000⟩,
      ⟨2, 4, extendPacket1 0x4530000⟩,
      ⟨3, 4, extendPacket1 0x1143114300000162⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x3d003d002d000e, extendPacket1 0xd000d001d001b, extendPacket1 0x5280528052806006⟩,
      ⟨extendPacket1 0x260026000e002d, extendPacket1 0x130013001e001d, extendPacket1 0x1e001e0061805005⟩,
      ⟨extendPacket1 0x15001500390036, extendPacket1 0x15001500210023, extendPacket1 0x2d002d002a80140a⟩,
      ⟨extendPacket1 0x280028001a0015, extendPacket1 0x18001800220025, extendPacket1 0x6180618019802409⟩], [
      ⟨0, 1, extendPacket1 0x63316331303c4408⟩,
      ⟨0, 2, extendPacket1 0x22084408⟩,
      ⟨0, 3, extendPacket1 0x2820282330c0000⟩,
      ⟨0, 4, extendPacket1 0x6001600173100000⟩,
      ⟨0, 5, extendPacket1 0x3a4e0000⟩,
      ⟨1, 2, extendPacket1 0x6530653041393428⟩,
      ⟨1, 3, extendPacket1 0x220822080000200e⟩,
      ⟨1, 4, extendPacket1 0x3c083c080000200e⟩,
      ⟨1, 5, extendPacket1 0x905200e⟩,
      ⟨2, 3, extendPacket1 0x282028200001117⟩,
      ⟨2, 4, extendPacket1 0x1c521c5200001021⟩,
      ⟨2, 5, extendPacket1 0x11431117⟩,
      ⟨3, 4, extendPacket1 0x13c113c100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2c002c0032001f, extendPacket1 0x210021000a000f, extendPacket1 0x4c804c824421441⟩,
      ⟨extendPacket1 0x1f001f001f0011, extendPacket1 0x27002700170014, extendPacket1 0x208a208a24421441⟩,
      ⟨extendPacket1 0x2200220032001f, extendPacket1 0x2a002a000a000f, extendPacket1 0x2442244200000000⟩], [
      ⟨0, 1, extendPacket1 0x265b265b01620531⟩,
      ⟨0, 2, extendPacket1 0x205a205a64821021⟩,
      ⟨0, 3, extendPacket1 0x2820282208a0162⟩,
      ⟨0, 4, extendPacket1 0x60460000⟩,
      ⟨0, 5, extendPacket1 0xd000d000000000⟩,
      ⟨1, 2, extendPacket1 0x252025201621021⟩,
      ⟨1, 3, extendPacket1 0x256b256b00470531⟩,
      ⟨1, 4, extendPacket1 0x470565⟩,
      ⟨1, 5, extendPacket1 0xd000d000000000⟩,
      ⟨2, 3, extendPacket1 0x282028204831021⟩,
      ⟨2, 4, extendPacket1 0x4531021⟩,
      ⟨3, 4, extendPacket1 0x162⟩,
      ⟨3, 5, extendPacket1 0x162016200000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_457

namespace Levine.ChartWalshPrice.SignedPivot4_457

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 457 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 457 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_457

namespace Levine.ChartWalshPrice.SignedPivot4_457

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 457 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_457

namespace Levine.ChartWalshPrice.SignedPivot4_457

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_457

namespace Levine.ChartWalshPrice.SignedPivot4_457

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0x2e002e00aa0024], 7, ![
    ⟨extendPacket2 0x51005100510051, extendPacket2 0x5401540154015401⟩,
    ⟨extendPacket2 0x72007200a40092, extendPacket2 0x6702670260087e22⟩,
    ⟨extendPacket2 0xa400a400720008, extendPacket2 0x6008600867027f80⟩,
    ⟨extendPacket2 0x10001000100010, extendPacket2 0x4000400040004⟩,
    ⟨extendPacket2 0xc000c000c800a4, extendPacket2 0x1910191066906008⟩,
    ⟨extendPacket2 0xe800e800e000c0, extendPacket2 0x66a066a019201910⟩,
    ⟨extendPacket2 0x80008000880080, extendPacket2 0x1840184067c01840⟩], [
    ⟨16, [
      ⟨extendPacket2 0x4c004c00f50008, extendPacket2 0x24002400030004, extendPacket2 0x2a802a824092d00⟩,
      ⟨extendPacket2 0xd000d002300f5, extendPacket2 0x2d002d00050011, extendPacket2 0x40a140a130032409⟩,
      ⟨extendPacket2 0x2e002e006c0036, extendPacket2 0x2e002e00120012, extendPacket2 0x410a410a06180a0a⟩,
      ⟨extendPacket2 0xb000b003d0003, extendPacket2 0x33003300130023, extendPacket2 0x483048352800303⟩,
      ⟨extendPacket2 0x380038001e0008, extendPacket2 0x38003800160004, extendPacket2 0x780078040920000⟩], [
      ⟨0, 1, extendPacket2 0x307b307b307b0483⟩,
      ⟨0, 2, extendPacket2 0x60016001307b0312⟩,
      ⟨0, 3, extendPacket2 0x423042300000000⟩,
      ⟨0, 4, extendPacket2 0x4230423468a2409⟩,
      ⟨0, 5, extendPacket2 0x1472147200000483⟩,
      ⟨1, 2, extendPacket2 0x431b431b62532409⟩,
      ⟨1, 3, extendPacket2 0x202a202a00000000⟩,
      ⟨1, 4, extendPacket2 0x1742174242092ada⟩,
      ⟨1, 5, extendPacket2 0x591059100000f43⟩,
      ⟨2, 3, extendPacket2 0x202a202a00000000⟩,
      ⟨2, 4, extendPacket2 0x1b20000⟩,
      ⟨2, 5, extendPacket2 0x942⟩,
      ⟨3, 5, extendPacket2 0x222022200000000⟩,
      ⟨4, 5, extendPacket2 0x1143114311430000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1b001b002d003e, extendPacket2 0x3b003b001b0016, extendPacket2 0xc120c120285208a⟩,
      ⟨extendPacket2 0x240024000e0026, extendPacket2 0x440044001e001a, extendPacket2 0x304830480186140a⟩,
      ⟨extendPacket2 0x7000700050035, extendPacket2 0x470047002b0031, extendPacket2 0x909090905052409⟩,
      ⟨extendPacket2 0x1100110026003d, extendPacket2 0x510051002e0035, extendPacket2 0x1111111106061089⟩,
      ⟨extendPacket2 0x320032002d003e, extendPacket2 0x520052001b0016, extendPacket2 0x2442244200000000⟩], [
      ⟨0, 1, extendPacket2 0x334b334b00003658⟩,
      ⟨0, 2, extendPacket2 0x307b307b151013c1⟩,
      ⟨0, 3, extendPacket2 0x1450⟩,
      ⟨0, 4, extendPacket2 0x1143114312a30000⟩,
      ⟨0, 5, extendPacket2 0x16501650045315c0⟩,
      ⟨1, 2, extendPacket2 0x213821380000208a⟩,
      ⟨1, 3, extendPacket2 0x42304230000208a⟩,
      ⟨1, 4, extendPacket2 0x3939393900000000⟩,
      ⟨1, 5, extendPacket2 0x112011200002208⟩,
      ⟨1, 6, extendPacket2 0xc730c7300000000⟩,
      ⟨2, 4, extendPacket2 0x2820000⟩,
      ⟨2, 5, extendPacket2 0x17420282⟩,
      ⟨2, 6, extendPacket2 0x850085000000000⟩,
      ⟨3, 4, extendPacket2 0x85008500000208a⟩,
      ⟨4, 5, extendPacket2 0x1913191311430000⟩,
      ⟨4, 6, extendPacket2 0x850085000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x2500250033000a, extendPacket2 0x1d001d000d004e, extendPacket2 0x2409240930031980⟩,
      ⟨extendPacket2 0x1d001d00150024, extendPacket2 0x25002500230050, extendPacket2 0x4209420924094848⟩,
      ⟨extendPacket2 0x3e003e0036002c, extendPacket2 0x26002600260054, extendPacket2 0x61806180140a04c8⟩,
      ⟨extendPacket2 0x28002800330011, extendPacket2 0x300030000d0061, extendPacket2 0x780078000005500⟩], [
      ⟨0, 1, extendPacket2 0x16501650307b5a08⟩,
      ⟨0, 2, extendPacket2 0x64226422256b1742⟩,
      ⟨0, 3, extendPacket2 0x423042354291450⟩,
      ⟨0, 4, extendPacket2 0x423042300000000⟩,
      ⟨0, 5, extendPacket2 0x10511051554b4408⟩,
      ⟨0, 6, extendPacket2 0x1c82⟩,
      ⟨1, 2, extendPacket2 0x63316331205a29c8⟩,
      ⟨1, 3, extendPacket2 0x60010c51⟩,
      ⟨1, 4, extendPacket2 0x1560156000006c50⟩,
      ⟨1, 5, extendPacket2 0x591059160011801⟩,
      ⟨1, 6, extendPacket2 0x1e00⟩,
      ⟨2, 3, extendPacket2 0x202a202a04530190⟩,
      ⟨2, 4, extendPacket2 0x202a202a0000208a⟩,
      ⟨2, 5, extendPacket2 0x208a208a04530942⟩,
      ⟨2, 6, extendPacket2 0xa50⟩,
      ⟨4, 5, extendPacket2 0x13c113c100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x340034002c0025, extendPacket2 0x4c004c00420039, extendPacket2 0x3048304804c82409⟩,
      ⟨extendPacket2 0x170017000f002d, extendPacket2 0x4f004f0047003d, extendPacket2 0x348034810894209⟩,
      ⟨extendPacket2 0x1000100110012, extendPacket2 0x59005900510042, extendPacket2 0x5500550014416600⟩,
      ⟨extendPacket2 0x220022002c0025, extendPacket2 0x5a005a00420039, extendPacket2 0x6600660000000000⟩], [
      ⟨0, 1, extendPacket2 0x6600660054294408⟩,
      ⟨0, 2, extendPacket2 0x3458345854294209⟩,
      ⟨0, 3, extendPacket2 0x4408⟩,
      ⟨0, 4, extendPacket2 0x1c221c2210216482⟩,
      ⟨0, 5, extendPacket2 0x4408⟩,
      ⟨0, 6, extendPacket2 0x850085000d04408⟩,
      ⟨1, 2, extendPacket2 0x2739273942092208⟩,
      ⟨1, 3, extendPacket2 0x2208⟩,
      ⟨1, 4, extendPacket2 0x2f692f6902820000⟩,
      ⟨1, 5, extendPacket2 0x2208⟩,
      ⟨1, 6, extendPacket2 0x850085000d02208⟩,
      ⟨2, 4, extendPacket2 0x5e12208⟩,
      ⟨4, 6, extendPacket2 0x1620000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x390039003c002e, extendPacket2 0x610061004a001e, extendPacket2 0xa410a4104c86180⟩,
      ⟨extendPacket2 0x1a001a001f001a, extendPacket2 0x620062004f0046, extendPacket2 0x8a208a2208a01e0⟩,
      ⟨extendPacket2 0xc000c00320002, extendPacket2 0x7400740054004a, extendPacket2 0x660066024426060⟩,
      ⟨extendPacket2 0x2f002f003c002e, extendPacket2 0x770077004a001e, extendPacket2 0x483048300000000⟩], [
      ⟨0, 1, extendPacket2 0x12731273205a4e58⟩,
      ⟨0, 2, extendPacket2 0x4230423465a471a⟩,
      ⟨0, 3, extendPacket2 0x44080000⟩,
      ⟨0, 4, extendPacket2 0x18011801468a0000⟩,
      ⟨0, 5, extendPacket2 0x14d214d2000015c0⟩,
      ⟨0, 6, extendPacket2 0x147214720000588a⟩,
      ⟨1, 2, extendPacket2 0x7130713465a2d69⟩,
      ⟨1, 3, extendPacket2 0x600108f0⟩,
      ⟨1, 4, extendPacket2 0x1a231a2362836001⟩,
      ⟨1, 5, extendPacket2 0x5310531000015c0⟩,
      ⟨1, 6, extendPacket2 0x531053100d03a09⟩,
      ⟨2, 3, extendPacket2 0x2520190⟩,
      ⟨2, 4, extendPacket2 0x942094201620190⟩,
      ⟨2, 5, extendPacket2 0xa000a000000000⟩,
      ⟨2, 6, extendPacket2 0x850085000d00bc0⟩,
      ⟨3, 4, extendPacket2 0x2820000⟩,
      ⟨3, 6, extendPacket2 0xd008d2⟩,
      ⟨4, 5, extendPacket2 0x11e311e300000000⟩,
      ⟨4, 6, extendPacket2 0x1143114301620000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x23002300280018, extendPacket2 0x300030030000c, extendPacket2 0x300330034c804c80⟩,
      ⟨extendPacket2 0xf500f5000b000b, extendPacket2 0x5000500350027, extendPacket2 0x240924094c804c80⟩,
      ⟨extendPacket2 0x16001600280018, extendPacket2 0x1600160030000c, extendPacket2 0x140a140a00000000⟩], [
      ⟨0, 1, extendPacket2 0x251b251b00004e58⟩,
      ⟨0, 2, extendPacket2 0x307b307b51180282⟩,
      ⟨0, 3, extendPacket2 0x4408⟩,
      ⟨0, 4, extendPacket2 0x1560156014a20000⟩,
      ⟨0, 5, extendPacket2 0x9424408⟩,
      ⟨1, 2, extendPacket2 0x202a202a00000190⟩,
      ⟨1, 3, extendPacket2 0xa50⟩,
      ⟨1, 4, extendPacket2 0x202a202a00000000⟩,
      ⟨1, 5, extendPacket2 0xbc0⟩,
      ⟨2, 3, extendPacket2 0x282⟩,
      ⟨2, 4, extendPacket2 0x202a202a05e10000⟩,
      ⟨2, 5, extendPacket2 0x18010282⟩,
      ⟨4, 5, extendPacket2 0x11430000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x33003300380013, extendPacket2 0xb000b0038002b, extendPacket2 0x330033004c800033⟩,
      ⟨extendPacket2 0x350035001b001b, extendPacket2 0x150015003d002f, extendPacket2 0x2d002d004c800033⟩,
      ⟨extendPacket2 0x6000600380013, extendPacket2 0x1e001e0038002b, extendPacket2 0x1e001e0000000000⟩], [
      ⟨0, 1, extendPacket2 0x6600660000001450⟩,
      ⟨0, 2, extendPacket2 0x7050705051180513⟩,
      ⟨0, 4, extendPacket2 0x1c221c2214a20000⟩,
      ⟨0, 5, extendPacket2 0x94215c0⟩,
      ⟨1, 2, extendPacket2 0x6331633100000c73⟩,
      ⟨1, 3, extendPacket2 0x2409240900000000⟩,
      ⟨1, 4, extendPacket2 0x2f692f6900000000⟩,
      ⟨1, 5, extendPacket2 0x1e00⟩,
      ⟨2, 4, extendPacket2 0x5e10000⟩,
      ⟨2, 5, extendPacket2 0x18010a50⟩,
      ⟨3, 4, extendPacket2 0x942094200000000⟩,
      ⟨4, 5, extendPacket2 0x11430000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_457

namespace Levine.ChartWalshPrice.SignedPivot4_457

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 457 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 457 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_457

namespace Levine.ChartWalshPrice.SignedPivot4_457

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 457 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_457
