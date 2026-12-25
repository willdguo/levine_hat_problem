import Levine.ChartWalshData.SignedPivot4_1263Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_1263

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 1263 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1263 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1263


namespace Levine.ChartWalshPrice.SignedPivot4_1263

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 1263 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1263


namespace Levine.ChartWalshPrice.SignedPivot4_1263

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

end Levine.ChartWalshPrice.SignedPivot4_1263


namespace Levine.ChartWalshPrice.SignedPivot4_1263

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 3 0

def packet3 : Section.Packet :=
  ⟨3, masks 8 3 [0x2600260084008e00ab008a0009000d], 7, ![
    ⟨extendPacket3 0xd100d1003100310031003100b200b2, extendPacket3 0x4a414a4155015501550155017f027f02⟩,
    ⟨extendPacket3 0xb200b2005200b2006c006400640039, extendPacket3 0x7f027f0260427f0201887e087e082a81⟩,
    ⟨extendPacket3 0x800080008006c00ba00b20039006c, extendPacket3 0x7f807f807f80018800827f022a810188⟩,
    ⟨extendPacket3 0x100010001000100010001000100010, extendPacket3 0x40004000400040004000400040004⟩,
    ⟨extendPacket3 0x640064002000c800c800c800c000c0, extendPacket3 0x7e087e0800506090609060901f101f10⟩,
    ⟨extendPacket3 0x400040004000400040004000400040, extendPacket3 0x6200620062006200620062006200620⟩,
    ⟨extendPacket3 0xc000c0008400e800e000e800e000e0, extendPacket3 0x1f101f10614860c01f4060c01f401f40⟩], [
    ⟨16, [
      ⟨extendPacket3 0x1f001f00310031001e003100390027, extendPacket3 0x1f001f000100010016000100040017, extendPacket3 0x3048304855005500618055002a80410a⟩,
      ⟨extendPacket3 0x620062002100b200d800b2002f00b7, extendPacket3 0x4a004a00090002001800040017002f, extendPacket3 0x6006600605054b002094780034805028⟩,
      ⟨extendPacket3 0xd800d80029001600b4001e00b400b9, extendPacket3 0x4c004c000d0016001a0016001a0032, extendPacket3 0x2094209402850a0a210c208a60181111⟩,
      ⟨extendPacket3 0x90009001200270062002f0006000b, extendPacket3 0x4d004d00220017001c0017001b0033, extendPacket3 0x2d002d0424203036006048306180033⟩,
      ⟨extendPacket3 0xa400a4001a002c000e001500240027, extendPacket3 0x50005000260024001e002300220017, extendPacket3 0x6018601810c20780001e090978000000⟩,
      ⟨extendPacket3 0x600060002001d001e003100390027, extendPacket3 0x5a005a002a00250016000100040017, extendPacket3 0x1e001e006610890000000000000000⟩,
      ⟨extendPacket3 0xbc00bc000a0031001e003100390027, extendPacket3 0x5c005c002e00010016000100040017, extendPacket3 0x120c120c006600000000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x714871487080670b00004c7a2b7905a1⟩,
      ⟨0, 2, extendPacket3 0x192019232ab11084158547b188013f2⟩,
      ⟨0, 3, extendPacket3 0x42304230052800004158000066005050⟩,
      ⟨0, 4, extendPacket3 0x40ca40ca000021810000408b50505050⟩,
      ⟨0, 5, extendPacket3 0x500a10030000010378004002⟩,
      ⟨0, 6, extendPacket3 0x2fa02fa000000000000000000000000⟩,
      ⟨1, 2, extendPacket3 0x2a00f08009a090906800000⟩,
      ⟨1, 3, extendPacket3 0x211821180000000000000000000002fa⟩,
      ⟨1, 4, extendPacket3 0x1920192000009094011642a232203a0⟩,
      ⟨1, 5, extendPacket3 0x6010000080a00000688⟩,
      ⟨1, 6, extendPacket3 0x30103010000000000000000000000000⟩,
      ⟨2, 3, extendPacket3 0x2a000000000000000000089⟩,
      ⟨2, 4, extendPacket3 0x10b40110000208a0089⟩,
      ⟨2, 5, extendPacket3 0x2a0010b00000000000002fa⟩,
      ⟨3, 4, extendPacket3 0x2bb02bb00000000208a000000000000⟩,
      ⟨3, 5, extendPacket3 0x273⟩,
      ⟨3, 6, extendPacket3 0x1920192000000000000000000000000⟩,
      ⟨4, 5, extendPacket3 0x329⟩,
      ⟨4, 6, extendPacket3 0x3290329000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xd100d100080021000d002100b20015, extendPacket3 0x1000100040009002b000900010026, extendPacket3 0xa410a41198055001089550078002828⟩,
      ⟨extendPacket3 0xb200b2001100a4000300bc00a4001b, extendPacket3 0x20002001100140035001a0012003b, extendPacket3 0x1e001e00111160180303141460180033⟩,
      ⟨extendPacket3 0xb500b5001900b400d1000e00160007, extendPacket3 0x1100110015001c0041001e00130047, extendPacket3 0x240924090891210c0a4141141818004b⟩,
      ⟨extendPacket3 0x70007000800060007000500b20019, extendPacket3 0x1300130004001e0047002b00010052, extendPacket3 0x4b004b00001414004b002d00002850⟩,
      ⟨extendPacket3 0x2300230008000d002800b700b20015, extendPacket3 0x2300230004002d0050002f00010026, extendPacket3 0x300330030000002d1980002d00000000⟩,
      ⟨extendPacket3 0xd100d1000800bf000d002100b20015, extendPacket3 0x100010004002f002b000900010026, extendPacket3 0x2d0000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x1840184061881221119214207b290000⟩,
      ⟨0, 2, extendPacket3 0x798955a0447047590000290a⟩,
      ⟨0, 3, extendPacket3 0x4158104100000000015a⟩,
      ⟨0, 4, extendPacket3 0x6400640110855a0156914205a700b7a⟩,
      ⟨0, 5, extendPacket3 0x89b089b0000070a1640070200002a23⟩,
      ⟨0, 6, extendPacket3 0x1e00000000000853⟩,
      ⟨1, 2, extendPacket3 0x415800d8009a275800000273⟩,
      ⟨1, 3, extendPacket3 0x2159009a000000000273⟩,
      ⟨1, 4, extendPacket3 0x268b268b000000d80000600123222003⟩,
      ⟨1, 5, extendPacket3 0x388b388b000005280149060100000089⟩,
      ⟨1, 6, extendPacket3 0x149000000002003⟩,
      ⟨2, 3, extendPacket3 0xd80000000000000000⟩,
      ⟨2, 4, extendPacket3 0x8da0000408b215900000000⟩,
      ⟨2, 5, extendPacket3 0x69b0329000002fa⟩,
      ⟨2, 6, extendPacket3 0x1d300000000015a⟩,
      ⟨3, 4, extendPacket3 0xd8000000000000015a⟩,
      ⟨3, 5, extendPacket3 0x273⟩,
      ⟨4, 5, extendPacket3 0x601000000000273⟩,
      ⟨4, 6, extendPacket3 0x90900000000015a⟩,
      ⟨5, 6, extendPacket3 0x601000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x180018001800b9002100b900290022, extendPacket3 0xc000c000c003100090031000c0039, extendPacket3 0x5280528019801111550011112a806600⟩,
      ⟨extendPacket3 0x1700170001000b0022000b001d00b5, extendPacket3 0x1b001b00190033003c003500260046, extendPacket3 0xa410a41111108914422089102a82409⟩,
      ⟨extendPacket3 0x1900190009002a0017002a00bf0017, extendPacket3 0x450045001d003a004f003c002f004f, extendPacket3 0x891089108911980480319802828004b⟩,
      ⟨extendPacket3 0x10001001800b9001a00b900290012, extendPacket3 0x490049000c003100640031000c0061, extendPacket3 0x50505050000000001122000000004242⟩,
      ⟨extendPacket3 0x180018001800b9002b00b900290022, extendPacket3 0xc000c000c003100650031000c0039, extendPacket3 0x4803000000000000⟩], [
      ⟨0, 1, extendPacket3 0x1b691b696188180101d34e502b792003⟩,
      ⟨0, 2, extendPacket3 0x4aab4aab798905f0142017090528252b⟩,
      ⟨0, 3, extendPacket3 0x89b089b00001108543111080000675a⟩,
      ⟨0, 4, extendPacket3 0xa610a611108000041c2418800006600⟩,
      ⟨0, 5, extendPacket3 0x1041000022702f0b⟩,
      ⟨0, 6, extendPacket3 0x49c349c3000000001420000000006529⟩,
      ⟨1, 2, extendPacket3 0x11081108415805f001d3247106800000⟩,
      ⟨1, 3, extendPacket3 0x90900002850027b0089⟩,
      ⟨1, 4, extendPacket3 0xd841c2600123220000⟩,
      ⟨1, 5, extendPacket3 0x1d3000000000e52⟩,
      ⟨1, 6, extendPacket3 0x110811080000000009930000000002fa⟩,
      ⟨2, 3, extendPacket3 0x1920192000001d30000000002fa0089⟩,
      ⟨2, 4, extendPacket3 0x8da0000408b215923220000⟩,
      ⟨2, 5, extendPacket3 0x9a000008da0000⟩,
      ⟨2, 6, extendPacket3 0x192019200000000009a0000000001d3⟩,
      ⟨3, 4, extendPacket3 0x208a00000000⟩,
      ⟨3, 5, extendPacket3 0x4610000027b0000⟩,
      ⟨3, 6, extendPacket3 0x192019200000000090900000000015a⟩,
      ⟨4, 5, extendPacket3 0x461000000000000⟩,
      ⟨5, 6, extendPacket3 0xc2100000000015a⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xbd00bd002800b5003100bd00b900b2, extendPacket3 0x150015001400450001004300340001, extendPacket3 0x48484848078014415500414122114b00⟩,
      ⟨extendPacket3 0xf000f0023000700a4002e00220039, extendPacket3 0x170017002300470012004e00390002, extendPacket3 0x4b004b03030a416018410a22222a80⟩,
      ⟨extendPacket3 0x2b002b002b0026002f001f001b001e, extendPacket3 0x2700270027004e0017004f003d0015, extendPacket3 0x4803480304831e002409004b00336180⟩,
      ⟨extendPacket3 0xbd00bd002800b500b900bd00b900b2, extendPacket3 0x150015001400450031004300340001, extendPacket3 0x1111000000000000⟩], [
      ⟨0, 1, extendPacket3 0x4e504e5064a03f5904fb642a00002850⟩,
      ⟨0, 2, extendPacket3 0x678905f045394573252363a1⟩,
      ⟨0, 3, extendPacket3 0x14200000457321590000⟩,
      ⟨0, 4, extendPacket3 0x4e114e110528208a75f2610222706328⟩,
      ⟨0, 5, extendPacket3 0x408b408b000000001041000000000000⟩,
      ⟨1, 2, extendPacket3 0x43a205f001492471000003a0⟩,
      ⟨1, 3, extendPacket3 0xa200000247100000000⟩,
      ⟨1, 4, extendPacket3 0x2bb02bb0000000040116001000003a0⟩,
      ⟨1, 5, extendPacket3 0x89b089b0000000001d3000000000000⟩,
      ⟨1, 6, extendPacket3 0xd80000000000000000⟩,
      ⟨2, 3, extendPacket3 0x27b0000⟩,
      ⟨2, 4, extendPacket3 0x2a000006001218923220000⟩,
      ⟨2, 5, extendPacket3 0x788000000000000047a0000⟩,
      ⟨2, 6, extendPacket3 0xd000000000⟩,
      ⟨3, 4, extendPacket3 0x208a01520000⟩,
      ⟨3, 6, extendPacket3 0xd000000000⟩,
      ⟨4, 5, extendPacket3 0x9a000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2400240003001b002c001100bd00bc, extendPacket3 0x3000300033003b002200510046001c, extendPacket3 0x7800780000330c12078044110a410618⟩,
      ⟨extendPacket3 0xb300b3000b0017001d00b3000f000e, extendPacket3 0x4b004b0037004f0023005d0047001d, extendPacket3 0x28502850003309421089221114410198⟩,
      ⟨extendPacket3 0xbb00bb0003001100bd00b80026002c, extendPacket3 0x4f004f0033005100430068004b0024, extendPacket3 0x5050505000000550090966001e000780⟩,
      ⟨extendPacket3 0x2400240003001b0026001100bd00bc, extendPacket3 0x3000300033003b004e00510046001c, extendPacket3 0x1e00000000000000⟩], [
      ⟨0, 1, extendPacket3 0x780078000000275805b2000000000000⟩,
      ⟨0, 2, extendPacket3 0x41584158060105f0110806011d290089⟩,
      ⟨0, 3, extendPacket3 0x48104810000005281108405b1e000528⟩,
      ⟨0, 4, extendPacket3 0x481048100000208a0000610200002758⟩,
      ⟨0, 5, extendPacket3 0x481048100788070a1041505000000f08⟩,
      ⟨0, 6, extendPacket3 0x49824982000005281801000022700000⟩,
      ⟨1, 2, extendPacket3 0x11081108005a2c730000060100000000⟩,
      ⟨1, 3, extendPacket3 0x301030100000000000002471000002fa⟩,
      ⟨1, 4, extendPacket3 0x30103010000008da000006012322208a⟩,
      ⟨1, 5, extendPacket3 0x301030100000080207483650000008da⟩,
      ⟨1, 6, extendPacket3 0x11081108000008da0329000023220000⟩,
      ⟨2, 4, extendPacket3 0x5a21810000215923220000⟩,
      ⟨2, 5, extendPacket3 0x52801d30601000000000000⟩,
      ⟨2, 6, extendPacket3 0x21182118000001d30909000000000000⟩,
      ⟨3, 4, extendPacket3 0xd80000205a00000000⟩,
      ⟨3, 5, extendPacket3 0x601000000000000⟩,
      ⟨3, 6, extendPacket3 0xd80909000000000000⟩,
      ⟨4, 5, extendPacket3 0xd80000000000000000⟩,
      ⟨4, 6, extendPacket3 0xd80000000000000000⟩,
      ⟨5, 6, extendPacket3 0x601000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x800080013000100b7001b000d0005, extendPacket3 0x40004003b0059002f003d002e002e, extendPacket3 0x55005500003344115028048340a10909⟩,
      ⟨extendPacket3 0x110011001b00b30013000f000b004c, extendPacket3 0x410041003f005b003d004700350054, extendPacket3 0x55005500003322113030048340a10198⟩,
      ⟨extendPacket3 0x80008001300b80004001b000d0009, extendPacket3 0x40004003b00680072003d002e005a, extendPacket3 0x66006018000000000891⟩], [
      ⟨0, 1, extendPacket3 0x142014200000060114ba6703427103a0⟩,
      ⟨0, 2, extendPacket3 0x42304230060100004158000005a90980⟩,
      ⟨0, 3, extendPacket3 0x4158010342710000⟩,
      ⟨0, 4, extendPacket3 0x642275f2652960010a20⟩,
      ⟨0, 5, extendPacket3 0x78841580000170903290909⟩,
      ⟨0, 6, extendPacket3 0x43a243a2000000000000010300000909⟩,
      ⟨1, 2, extendPacket3 0x17091709005a00000149010300810089⟩,
      ⟨1, 3, extendPacket3 0x149247100000000⟩,
      ⟨1, 4, extendPacket3 0x22702159600100000273⟩,
      ⟨1, 5, extendPacket3 0x2758046130510a200089⟩,
      ⟨1, 6, extendPacket3 0x1709170900000000009a24a100000089⟩,
      ⟨2, 3, extendPacket3 0x10300810089⟩,
      ⟨2, 4, extendPacket3 0x5a00002010010323a3015a⟩,
      ⟨2, 5, extendPacket3 0x5280000000001030e5a0089⟩,
      ⟨2, 6, extendPacket3 0x10300000089⟩,
      ⟨3, 4, extendPacket3 0x2010208a0000015a⟩,
      ⟨3, 5, extendPacket3 0x27b0000⟩,
      ⟨4, 5, extendPacket3 0x461208a03290000⟩,
      ⟨4, 6, extendPacket3 0x609b208a00000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1263
