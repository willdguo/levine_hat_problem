import Levine.ChartWalshData.SignedPivot4_514Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet6_ok : packet6.valid 4 514 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 514 ledger0.rates packet6 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block6 : Section.Block 4 514 := ⟨ledger0, packet6, ⟨packet6_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid6 : Section.Scores.paid block6 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514


namespace Levine.ChartWalshPrice.SignedPivot4_514

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket7 := widen 8 2 0

def packet7 : Section.Packet :=
  ⟨2, masks 8 2 [0xad00ad000500a9], 7, ![
    ⟨extendPacket7 0xb200b200b200b2, extendPacket7 0x7b027b027b027b02⟩,
    ⟨extendPacket7 0x91009100f5006c, extendPacket7 0x4801480133090488⟩,
    ⟨extendPacket7 0x64006400080091, extendPacket7 0x7b087b087f804801⟩,
    ⟨extendPacket7 0x10001000100010, extendPacket7 0x4000400040004⟩,
    ⟨extendPacket7 0xc800c800c000c8, extendPacket7 0x619061901e106190⟩,
    ⟨extendPacket7 0x40004000400040, extendPacket7 0x340034003400340⟩,
    ⟨extendPacket7 0xe000e000e000e0, extendPacket7 0x1e201e201e201e20⟩], [
    ⟨16, [
      ⟨extendPacket7 0x470047000800de, extendPacket7 0x7000700040003, extendPacket7 0x480348032d004c80⟩,
      ⟨extendPacket7 0x3d003d00d00023, extendPacket7 0x16001600180005, extendPacket7 0x420942090a140303⟩,
      ⟨extendPacket7 0xd800d800250016, extendPacket7 0x180018001a0013, extendPacket7 0x6180618005050a0a⟩,
      ⟨extendPacket7 0xe000e00d8002c, extendPacket7 0x1d001d001c0022, extendPacket7 0x208a208a209404c8⟩,
      ⟨extendPacket7 0x960096002d00d1, extendPacket7 0x250025001e0024, extendPacket7 0x348034802854141⟩,
      ⟨extendPacket7 0x340034000800de, extendPacket7 0x2c002c00040003, extendPacket7 0x4848484800000000⟩], [
      ⟨0, 1, extendPacket7 0xb1b0b1b0000470b⟩,
      ⟨0, 2, extendPacket7 0x600160010a414323⟩,
      ⟨0, 3, extendPacket7 0x82b082b28310000⟩,
      ⟨0, 4, extendPacket7 0xb8b0b8b2b010b8b⟩,
      ⟨0, 5, extendPacket7 0x6a406a4000004830⟩,
      ⟨1, 2, extendPacket7 0x15a015a01c30000⟩,
      ⟨1, 4, extendPacket7 0x82b082b07800428⟩,
      ⟨1, 5, extendPacket7 0x57a⟩,
      ⟨2, 3, extendPacket7 0x5730000⟩,
      ⟨2, 4, extendPacket7 0x3a003a005730000⟩,
      ⟨2, 5, extendPacket7 0x971⟩,
      ⟨3, 5, extendPacket7 0x15a015a00000000⟩,
      ⟨4, 5, extendPacket7 0x232a232a000003a8⟩,
      ⟨4, 6, extendPacket7 0x64a⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x9000900180063, extendPacket7 0x3a003a000c0025, extendPacket7 0x55005507803003⟩,
      ⟨extendPacket7 0xdf00df00220009, extendPacket7 0x3f003f0039003c, extendPacket7 0x550055060602d0⟩,
      ⟨extendPacket7 0xd300d300d700d7, extendPacket7 0x4b004b003b003f, extendPacket7 0x2805280500555050⟩,
      ⟨extendPacket7 0x260026002a003e, extendPacket7 0x4d004d003d0043, extendPacket7 0xa0a0a0a0186208a⟩,
      ⟨extendPacket7 0x5000500df001d, extendPacket7 0x4e004e003f0046, extendPacket7 0x2d002d00554209⟩,
      ⟨extendPacket7 0x2000200180063, extendPacket7 0x690069000c0025, extendPacket7 0x2222222200000000⟩], [
      ⟨0, 1, extendPacket7 0x2140214003303bbb⟩,
      ⟨0, 2, extendPacket7 0x82b082b02f32a53⟩,
      ⟨0, 3, extendPacket7 0x5301⟩,
      ⟨0, 4, extendPacket7 0x330033007805031⟩,
      ⟨0, 5, extendPacket7 0x296b296b00004a52⟩,
      ⟨0, 6, extendPacket7 0x4830483000006b12⟩,
      ⟨1, 2, extendPacket7 0x15a015a057308bb⟩,
      ⟨1, 4, extendPacket7 0x78004b0⟩,
      ⟨1, 5, extendPacket7 0x152⟩,
      ⟨1, 6, extendPacket7 0x4830483000000000⟩,
      ⟨2, 4, extendPacket7 0x330033004b00000⟩,
      ⟨2, 5, extendPacket7 0x971097101c30823⟩,
      ⟨2, 6, extendPacket7 0x330033000000a41⟩,
      ⟨3, 4, extendPacket7 0x1ca⟩,
      ⟨4, 5, extendPacket7 0x780208a⟩,
      ⟨4, 6, extendPacket7 0x780⟩,
      ⟨5, 6, extendPacket7 0x330033000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x23002300470033, extendPacket7 0x300030003000d, extendPacket7 0x303030348033003⟩,
      ⟨extendPacket7 0xc800c800c80035, extendPacket7 0x10001000140016, extendPacket7 0x6180618061802409⟩,
      ⟨extendPacket7 0x1e001e00b5001f, extendPacket7 0x1500150022002f, extendPacket7 0x208a208a304804c8⟩,
      ⟨extendPacket7 0xd100d1003a003a, extendPacket7 0x22002200350031, extendPacket7 0xa410a4110c210c2⟩,
      ⟨extendPacket7 0x24002400050033, extendPacket7 0x240024004a000d, extendPacket7 0x4848484809090000⟩], [
      ⟨0, 1, extendPacket7 0x82b082b7af32c19⟩,
      ⟨0, 2, extendPacket7 0x682a682a70b25163⟩,
      ⟨0, 3, extendPacket7 0x9713813⟩,
      ⟨0, 4, extendPacket7 0x408b408b74027023⟩,
      ⟨0, 5, extendPacket7 0x4b004b002ac21022⟩,
      ⟨0, 6, extendPacket7 0xdc10000⟩,
      ⟨1, 2, extendPacket7 0xc020823⟩,
      ⟨1, 3, extendPacket7 0x90428⟩,
      ⟨1, 4, extendPacket7 0x78001ca⟩,
      ⟨1, 5, extendPacket7 0x971097101ca057a⟩,
      ⟨1, 6, extendPacket7 0x90000⟩,
      ⟨2, 3, extendPacket7 0x823⟩,
      ⟨2, 4, extendPacket7 0x1ca01ca0000408b⟩,
      ⟨2, 5, extendPacket7 0x15a015a0dc10152⟩,
      ⟨3, 4, extendPacket7 0x1ca⟩,
      ⟨3, 5, extendPacket7 0x152⟩,
      ⟨4, 5, extendPacket7 0x6430262⟩,
      ⟨4, 6, extendPacket7 0x64a⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x33003300c00006, extendPacket7 0xb000b0010001b, extendPacket7 0x300330031e00140a⟩,
      ⟨extendPacket7 0xb500b500320025, extendPacket7 0x2600260031001e, extendPacket7 0x3048304866002409⟩,
      ⟨extendPacket7 0x70007000d0019, extendPacket7 0x270027004e0034, extendPacket7 0x4b004b528020c1⟩,
      ⟨extendPacket7 0x33003300d5002a, extendPacket7 0xb000b00520039, extendPacket7 0x221110c2⟩,
      ⟨extendPacket7 0x33003300dd0006, extendPacket7 0xb000b0056001b, extendPacket7 0x8910000⟩], [
      ⟨0, 1, extendPacket7 0x483048307b303c3b⟩,
      ⟨0, 2, extendPacket7 0x381b381b59400000⟩,
      ⟨0, 3, extendPacket7 0x381b381b53012831⟩,
      ⟨0, 4, extendPacket7 0x4b004b00548103a8⟩,
      ⟨0, 5, extendPacket7 0x195b195b60011953⟩,
      ⟨0, 6, extendPacket7 0x78000000⟩,
      ⟨1, 2, extendPacket7 0x971097105730c0b⟩,
      ⟨1, 3, extendPacket7 0x82b082b00000000⟩,
      ⟨1, 4, extendPacket7 0x496a496a07800000⟩,
      ⟨1, 5, extendPacket7 0x82b082b00000000⟩,
      ⟨2, 3, extendPacket7 0x1c30823⟩,
      ⟨2, 4, extendPacket7 0x2f301ca⟩,
      ⟨2, 5, extendPacket7 0x971⟩,
      ⟨3, 4, extendPacket7 0x1ca⟩,
      ⟨3, 5, extendPacket7 0x152⟩,
      ⟨4, 5, extendPacket7 0x232a232a07802322⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x2d002d002800c8, extendPacket7 0x1e001e00540010, extendPacket7 0x108910892a806180⟩,
      ⟨extendPacket7 0x170017001200d3, extendPacket7 0x2f002f0061004d, extendPacket7 0x4b004b22222121⟩,
      ⟨extendPacket7 0x3a003a001a000d, extendPacket7 0x3100310065004e, extendPacket7 0x10c210c208a240a1⟩], [
      ⟨0, 1, extendPacket7 0x516b516b00004fb0⟩,
      ⟨0, 2, extendPacket7 0x102a102a20836001⟩,
      ⟨0, 3, extendPacket7 0x102a102a00006001⟩,
      ⟨0, 4, extendPacket7 0x408b408b2c8163a9⟩,
      ⟨0, 5, extendPacket7 0x1801180128310000⟩,
      ⟨0, 6, extendPacket7 0x7806429⟩,
      ⟨1, 2, extendPacket7 0x823⟩,
      ⟨1, 4, extendPacket7 0x408b408b000005e2⟩,
      ⟨1, 5, extendPacket7 0x971097100000000⟩,
      ⟨1, 6, extendPacket7 0x262⟩,
      ⟨2, 4, extendPacket7 0x1ca01ca01c301ca⟩,
      ⟨2, 5, extendPacket7 0x15a015a04b00000⟩,
      ⟨2, 6, extendPacket7 0x3300000⟩,
      ⟨3, 4, extendPacket7 0x1ca01ca000001ca⟩,
      ⟨3, 5, extendPacket7 0x15a015a00000000⟩,
      ⟨4, 5, extendPacket7 0x1ca01ca07800000⟩,
      ⟨4, 6, extendPacket7 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x63006300350028, extendPacket7 0x23002300120050, extendPacket7 0x3003300309091980⟩,
      ⟨extendPacket7 0x1900190007000b, extendPacket7 0x32003200230055, extendPacket7 0x20c120c109090891⟩,
      ⟨extendPacket7 0x2a002a003500d5, extendPacket7 0x39003900120056, extendPacket7 0x10c210c200001111⟩], [
      ⟨0, 1, extendPacket7 0x516b516b00091801⟩,
      ⟨0, 2, extendPacket7 0x1801⟩,
      ⟨0, 3, extendPacket7 0x102a102a00000000⟩,
      ⟨0, 4, extendPacket7 0x738b738b0a410098⟩,
      ⟨0, 5, extendPacket7 0x2140214003300000⟩,
      ⟨1, 2, extendPacket7 0x823⟩,
      ⟨1, 4, extendPacket7 0x408b408b00090152⟩,
      ⟨1, 5, extendPacket7 0x15a015a00090000⟩,
      ⟨2, 4, extendPacket7 0x1ca⟩,
      ⟨2, 5, extendPacket7 0xc020000⟩,
      ⟨3, 4, extendPacket7 0x1ca01ca00000000⟩,
      ⟨3, 5, extendPacket7 0x15a015a00000000⟩,
      ⟨4, 5, extendPacket7 0x232a232a07800000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x360036003d0038, extendPacket7 0x45004500160058, extendPacket7 0xa0a0a0a10892a80⟩,
      ⟨extendPacket7 0x150015000f001b, extendPacket7 0x4600460027005d, extendPacket7 0x28282828108908a2⟩,
      ⟨extendPacket7 0x120012003d0012, extendPacket7 0x61006100160061, extendPacket7 0x2222222200002222⟩], [
      ⟨0, 1, extendPacket7 0x21402140000904b0⟩,
      ⟨0, 2, extendPacket7 0x201a201a04b04a52⟩,
      ⟨0, 3, extendPacket7 0x2012⟩,
      ⟨0, 4, extendPacket7 0x15c06822⟩,
      ⟨0, 5, extendPacket7 0x201a201a18012012⟩,
      ⟨0, 6, extendPacket7 0x4830483000000718⟩,
      ⟨1, 2, extendPacket7 0x15a015a00000000⟩,
      ⟨1, 4, extendPacket7 0x90000⟩,
      ⟨1, 5, extendPacket7 0x90000⟩,
      ⟨1, 6, extendPacket7 0x4830483000000000⟩,
      ⟨2, 4, extendPacket7 0x1c348a8⟩,
      ⟨2, 5, extendPacket7 0x8b20000⟩,
      ⟨2, 6, extendPacket7 0x330033000000262⟩,
      ⟨3, 6, extendPacket7 0x262⟩,
      ⟨4, 6, extendPacket7 0x262⟩,
      ⟨5, 6, extendPacket7 0x330033000000330⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0xb000b001700d8, extendPacket7 0x530053002b0018, extendPacket7 0x33003309096180⟩,
      ⟨extendPacket7 0xc000c00150002, extendPacket7 0x74007400420069, extendPacket7 0x78007809096060⟩,
      ⟨extendPacket7 0x2f002f001700dc, extendPacket7 0x770077002b006a, extendPacket7 0x4b004b000001e0⟩], [
      ⟨0, 1, extendPacket7 0x90780⟩,
      ⟨0, 2, extendPacket7 0xb1b0b1b00000000⟩,
      ⟨0, 3, extendPacket7 0x9710000⟩,
      ⟨0, 4, extendPacket7 0x3300330078063a9⟩,
      ⟨0, 5, extendPacket7 0x2a5b2a5b03304141⟩,
      ⟨0, 6, extendPacket7 0x483048300dc16429⟩,
      ⟨1, 2, extendPacket7 0x82b082b00000000⟩,
      ⟨1, 3, extendPacket7 0x90000⟩,
      ⟨1, 4, extendPacket7 0x15a015a000005e2⟩,
      ⟨1, 5, extendPacket7 0x971097100090152⟩,
      ⟨1, 6, extendPacket7 0x4830483000090262⟩,
      ⟨2, 4, extendPacket7 0x330033000000000⟩,
      ⟨2, 5, extendPacket7 0xc020000⟩,
      ⟨2, 6, extendPacket7 0x330033000000000⟩,
      ⟨4, 5, extendPacket7 0x201a201a0780208a⟩,
      ⟨4, 6, extendPacket7 0x780⟩,
      ⟨5, 6, extendPacket7 0x330033000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket7 0x1b001b001f000f, extendPacket7 0x5b005b002f0027, extendPacket7 0x330033108904c8⟩,
      ⟨extendPacket7 0x1c001c001d003c, extendPacket7 0x7c007c0046002a, extendPacket7 0x780078108904c8⟩,
      ⟨extendPacket7 0x3f003f001f000f, extendPacket7 0x7f007f002f0027, extendPacket7 0x4b004b00000000⟩], [
      ⟨0, 1, extendPacket7 0x90428⟩,
      ⟨0, 2, extendPacket7 0xb1b0b1b04b00000⟩,
      ⟨0, 3, extendPacket7 0x11700000⟩,
      ⟨0, 4, extendPacket7 0x3300330000003a8⟩,
      ⟨0, 5, extendPacket7 0x2a5b2a5b18012140⟩,
      ⟨0, 6, extendPacket7 0x4830483015c00000⟩,
      ⟨1, 2, extendPacket7 0x82b082b00000428⟩,
      ⟨1, 3, extendPacket7 0x90428⟩,
      ⟨1, 4, extendPacket7 0x15a015a00000000⟩,
      ⟨1, 5, extendPacket7 0x971097100090000⟩,
      ⟨1, 6, extendPacket7 0x4830483000090000⟩,
      ⟨2, 3, extendPacket7 0x1c30000⟩,
      ⟨2, 4, extendPacket7 0x3300330000001ca⟩,
      ⟨2, 5, extendPacket7 0x8b20152⟩,
      ⟨2, 6, extendPacket7 0x330033001c30000⟩,
      ⟨3, 4, extendPacket7 0x1ca⟩,
      ⟨3, 5, extendPacket7 0x152⟩,
      ⟨4, 5, extendPacket7 0x201a201a00002322⟩,
      ⟨5, 6, extendPacket7 0x330033000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_514
