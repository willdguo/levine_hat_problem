import Levine.ChartWalshData.SignedPivot4_3903Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 4 3903 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3903 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903


namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 4 3903 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903


namespace Levine.ChartWalshPrice.SignedPivot4_3903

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

end Levine.ChartWalshPrice.SignedPivot4_3903


namespace Levine.ChartWalshPrice.SignedPivot4_3903

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0xbe00be009e0021], 7, ![
    ⟨extendPacket2 0xd100d100d10042, extendPacket2 0x4a414a414a416062⟩,
    ⟨extendPacket2 0x22002200e20054, extendPacket2 0x6602660279027e68⟩,
    ⟨extendPacket2 0xf400f4003400c8, extendPacket2 0x6708670878086080⟩,
    ⟨extendPacket2 0x40004000400040, extendPacket2 0x604060406040604⟩,
    ⟨extendPacket2 0x900090009000b1, extendPacket2 0x1910191019104c21⟩,
    ⟨extendPacket2 0xa000a000600050, extendPacket2 0x1960196006600610⟩,
    ⟨extendPacket2 0xc800c800c800c0, extendPacket2 0x6080608060801f00⟩], [
    ⟨16, [
      ⟨extendPacket2 0xd100d100060016, extendPacket2 0x10001001e0003, extendPacket2 0xa410a411e000a0a⟩,
      ⟨extendPacket2 0x22002200b10002, extendPacket2 0x2000200210009, extendPacket2 0x660066000c212222⟩,
      ⟨extendPacket2 0xa000a000130014, extendPacket2 0x200020002b000a, extendPacket2 0x1860186030032828⟩,
      ⟨extendPacket2 0x14001400120016, extendPacket2 0x2c002c00320003, extendPacket2 0x5028502822220000⟩,
      ⟨extendPacket2 0x15001500060016, extendPacket2 0x350035001e0003, extendPacket2 0x2409240900000000⟩], [
      ⟨0, 1, extendPacket2 0x660066003acf2c9e⟩,
      ⟨0, 2, extendPacket2 0x48db48db00000000⟩,
      ⟨0, 3, extendPacket2 0x40ea40ea081b002b⟩,
      ⟨0, 4, extendPacket2 0x20f020f0244057c⟩,
      ⟨0, 5, extendPacket2 0x48db48db04240000⟩,
      ⟨1, 2, extendPacket2 0x2484248418010000⟩,
      ⟨1, 3, extendPacket2 0x268b0f08⟩,
      ⟨1, 4, extendPacket2 0x24842484388b0660⟩,
      ⟨1, 5, extendPacket2 0x2484248418600000⟩,
      ⟨2, 3, extendPacket2 0x138013806010000⟩,
      ⟨2, 4, extendPacket2 0x1a0e1a0e00000000⟩,
      ⟨2, 5, extendPacket2 0x61006100000000⟩,
      ⟨3, 4, extendPacket2 0x110811080601062a⟩,
      ⟨3, 5, extendPacket2 0x61006106010000⟩,
      ⟨4, 5, extendPacket2 0x610000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x7000700140056, extendPacket2 0x70007002c000b, extendPacket2 0x4848484818601806⟩,
      ⟨extendPacket2 0x46004600150004, extendPacket2 0x16001600350022, extendPacket2 0x1818181821211818⟩,
      ⟨extendPacket2 0x1000100190006, extendPacket2 0x1900190041002b, extendPacket2 0x5050505020c1001e⟩,
      ⟨extendPacket2 0x70007002a0056, extendPacket2 0x700070042000b, extendPacket2 0x19800000⟩], [
      ⟨0, 1, extendPacket2 0x44e444e421981b1d⟩,
      ⟨0, 2, extendPacket2 0x45dc45dc00610000⟩,
      ⟨0, 3, extendPacket2 0x40ea40ea00000000⟩,
      ⟨0, 4, extendPacket2 0x5bdc5bdc00610000⟩,
      ⟨0, 5, extendPacket2 0x610337⟩,
      ⟨0, 6, extendPacket2 0x20eb0000⟩,
      ⟨1, 2, extendPacket2 0x30900000⟩,
      ⟨1, 3, extendPacket2 0x18011e2b⟩,
      ⟨1, 4, extendPacket2 0x1030103009090000⟩,
      ⟨1, 5, extendPacket2 0x39991e00⟩,
      ⟨1, 6, extendPacket2 0x39990000⟩,
      ⟨2, 4, extendPacket2 0x123f123f29830000⟩,
      ⟨3, 4, extendPacket2 0x103010300000062a⟩,
      ⟨3, 5, extendPacket2 0x61031c⟩,
      ⟨4, 5, extendPacket2 0x61062a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xb400b400340012, extendPacket2 0xc000c00040021, extendPacket2 0x210c210c78006600⟩,
      ⟨extendPacket2 0x6000600a40008, extendPacket2 0x1e001e00140044, extendPacket2 0x120c120c60180780⟩,
      ⟨extendPacket2 0x1300130046001e, extendPacket2 0x2b002b00160047, extendPacket2 0x3300330018186180⟩], [
      ⟨0, 1, extendPacket2 0x24842484000040a0⟩,
      ⟨0, 2, extendPacket2 0x40a0⟩,
      ⟨0, 3, extendPacket2 0x468a468a00000000⟩,
      ⟨0, 4, extendPacket2 0x110811080000057c⟩,
      ⟨0, 5, extendPacket2 0x6001⟩,
      ⟨0, 6, extendPacket2 0x631d⟩,
      ⟨1, 2, extendPacket2 0x23bd23bd090926a0⟩,
      ⟨1, 3, extendPacket2 0x4284428400000000⟩,
      ⟨1, 4, extendPacket2 0x50910660⟩,
      ⟨1, 5, extendPacket2 0x2285228500000601⟩,
      ⟨1, 6, extendPacket2 0x337⟩,
      ⟨2, 4, extendPacket2 0x1108110829830000⟩,
      ⟨3, 4, extendPacket2 0x20f020f00000000⟩,
      ⟨4, 5, extendPacket2 0x1108110800000000⟩,
      ⟨4, 6, extendPacket2 0x62a⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x12001200d100c0, extendPacket2 0x32003200010040, extendPacket2 0x660066000a411e00⟩,
      ⟨extendPacket2 0x3c003c0007001c, extendPacket2 0x4400440007004e, extendPacket2 0x78007804b000780⟩,
      ⟨extendPacket2 0x1e001e0001001a, extendPacket2 0x46004600190065, extendPacket2 0x6180618041411980⟩], [
      ⟨0, 1, extendPacket2 0x2ab42ab452b43ea1⟩,
      ⟨0, 2, extendPacket2 0x4284428452b420a1⟩,
      ⟨0, 3, extendPacket2 0x48f120a1⟩,
      ⟨0, 4, extendPacket2 0x428442840061057c⟩,
      ⟨0, 5, extendPacket2 0x42844284000020a1⟩,
      ⟨0, 6, extendPacket2 0x620e620e0000031c⟩,
      ⟨1, 2, extendPacket2 0x2484248400003ea1⟩,
      ⟨1, 3, extendPacket2 0x9090f23⟩,
      ⟨1, 4, extendPacket2 0x2d8d2d8d69080660⟩,
      ⟨1, 5, extendPacket2 0x2484248400001123⟩,
      ⟨1, 6, extendPacket2 0x2484248400000536⟩,
      ⟨2, 3, extendPacket2 0x208a⟩,
      ⟨2, 4, extendPacket2 0x29830000⟩,
      ⟨2, 5, extendPacket2 0x208a⟩,
      ⟨3, 6, extendPacket2 0x909⟩,
      ⟨4, 6, extendPacket2 0x62a⟩,
      ⟨5, 6, extendPacket2 0x909⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x620062001f0046, extendPacket2 0xa000a005f0023, extendPacket2 0x6006600610891818⟩,
      ⟨extendPacket2 0x180018000a000c, extendPacket2 0x580058006a0066, extendPacket2 0x6180618010a40198⟩,
      ⟨extendPacket2 0xa000a000d0018, extendPacket2 0x6a006a006d006c, extendPacket2 0x1860186002d1980⟩], [
      ⟨0, 1, extendPacket2 0x6830683052d53bbc⟩,
      ⟨0, 2, extendPacket2 0x850085002446001⟩,
      ⟨0, 3, extendPacket2 0x42420a1⟩,
      ⟨0, 4, extendPacket2 0x42844284408b6060⟩,
      ⟨0, 5, extendPacket2 0xc3f031c⟩,
      ⟨0, 6, extendPacket2 0x620e620e48900000⟩,
      ⟨1, 2, extendPacket2 0x39993bbc⟩,
      ⟨1, 3, extendPacket2 0x2251123⟩,
      ⟨1, 4, extendPacket2 0x909090978000660⟩,
      ⟨1, 5, extendPacket2 0x208a208a30f10f23⟩,
      ⟨1, 6, extendPacket2 0x208a208a60011b1d⟩,
      ⟨2, 3, extendPacket2 0x225208a⟩,
      ⟨2, 4, extendPacket2 0xb060b060909602a⟩,
      ⟨2, 5, extendPacket2 0x3560356087a031c⟩,
      ⟨2, 6, extendPacket2 0x28910000⟩,
      ⟨3, 5, extendPacket2 0x20f020f00000000⟩,
      ⟨3, 6, extendPacket2 0x20f020f00000909⟩,
      ⟨4, 5, extendPacket2 0x62a⟩,
      ⟨4, 6, extendPacket2 0x208a208a208a0000⟩,
      ⟨5, 6, extendPacket2 0x208a208a208a0a15⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x190019001e005c, extendPacket2 0x41004100460046, extendPacket2 0x20c120c1618001e0⟩,
      ⟨extendPacket2 0x1f001f0018000a, extendPacket2 0x5f005f0058004d, extendPacket2 0x30483048618001e0⟩,
      ⟨extendPacket2 0xd000d001e005c, extendPacket2 0x6d006d00460046, extendPacket2 0x1089108900000000⟩], [
      ⟨0, 1, extendPacket2 0x60606060489026c1⟩,
      ⟨0, 2, extendPacket2 0x8310831489020a1⟩,
      ⟨0, 3, extendPacket2 0x610061489020c0⟩,
      ⟨0, 4, extendPacket2 0x26e026e0000057c⟩,
      ⟨0, 5, extendPacket2 0x20f020f00000000⟩,
      ⟨0, 6, extendPacket2 0x620e620e0000031c⟩,
      ⟨1, 2, extendPacket2 0x1380138000020a1⟩,
      ⟨1, 3, extendPacket2 0x9090922⟩,
      ⟨1, 4, extendPacket2 0x338d338d69080660⟩,
      ⟨1, 5, extendPacket2 0x2285228500000000⟩,
      ⟨1, 6, extendPacket2 0x6001600128910536⟩,
      ⟨2, 3, extendPacket2 0x208a⟩,
      ⟨2, 4, extendPacket2 0x909090929830000⟩,
      ⟨2, 5, extendPacket2 0x159015900000000⟩,
      ⟨2, 6, extendPacket2 0x2285228528910000⟩,
      ⟨3, 6, extendPacket2 0x208a208a208a0909⟩,
      ⟨4, 5, extendPacket2 0x1108110800000000⟩,
      ⟨4, 6, extendPacket2 0x208a062a⟩,
      ⟨5, 6, extendPacket2 0x208a208a00000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0xb000b000b0054, extendPacket2 0x73007300730002, extendPacket2 0x33003348302828⟩,
      ⟨extendPacket2 0xc000c000c009c, extendPacket2 0x74007400740006, extendPacket2 0x780078007802a8⟩,
      ⟨extendPacket2 0xf300f300e200de, extendPacket2 0x3000300020007, extendPacket2 0x2442244278002a80⟩,
      ⟨extendPacket2 0x25002500e50054, extendPacket2 0x5000500050002, extendPacket2 0x2409240930480000⟩], [
      ⟨0, 1, extendPacket2 0x831083118600a15⟩,
      ⟨0, 2, extendPacket2 0x9090909087a20a1⟩,
      ⟨0, 4, extendPacket2 0x1590159087a0000⟩,
      ⟨0, 5, extendPacket2 0x61006140ea0000⟩,
      ⟨0, 6, extendPacket2 0x61006160600000⟩,
      ⟨1, 2, extendPacket2 0x2484248430900909⟩,
      ⟨1, 4, extendPacket2 0xa3e0a3e48900000⟩,
      ⟨1, 5, extendPacket2 0x26e026e00610000⟩,
      ⟨1, 6, extendPacket2 0x20f020f00000000⟩,
      ⟨2, 4, extendPacket2 0xa3e0a3e081b0000⟩,
      ⟨2, 5, extendPacket2 0x26e026e087a0000⟩,
      ⟨2, 6, extendPacket2 0x20f020f081b0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3903
