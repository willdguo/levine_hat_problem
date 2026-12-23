import Levine.ChartWalshData.SignedPivot3_188Parts.Part023

namespace Levine.ChartWalshPrice.SignedPivot3_188

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 7 2 [0x2b002b00210023], 6, ![
    ⟨extendPacket2 0x31003100520031, extendPacket2 0x540154017e225401⟩,
    ⟨extendPacket2 0x2c002c00440044, extendPacket2 0x6a806a860386038⟩,
    ⟨extendPacket2 0x5a005a00080008, extendPacket2 0x1a201a27f807f80⟩,
    ⟨extendPacket2 0x10001000100010, extendPacket2 0x4000400040004⟩,
    ⟨extendPacket2 0x68006800310032, extendPacket2 0x6690669054016732⟩,
    ⟨extendPacket2 0x40004000400040, extendPacket2 0x1840184018401840⟩], [
    ⟨16, [
      ⟨extendPacket2 0x2c002c00080044, extendPacket2 0x2000200040002, extendPacket2 0x2a802a866006018⟩,
      ⟨extendPacket2 0x1d001d001e0018, extendPacket2 0x300030007000c, extendPacket2 0x5280528060184c80⟩,
      ⟨extendPacket2 0x4400440002001b, extendPacket2 0x1200120029001d, extendPacket2 0x60186018066004b0⟩,
      ⟨extendPacket2 0x3000300140004, extendPacket2 0x150015002a0022, extendPacket2 0x3030303000782828⟩], [
      ⟨0, 1, extendPacket2 0x526252622cf90030⟩,
      ⟨0, 2, extendPacket2 0x1458145806011c82⟩,
      ⟨0, 3, extendPacket2 0x6014408⟩,
      ⟨0, 4, extendPacket2 0x70da70da58a00000⟩,
      ⟨0, 5, extendPacket2 0x1241588a⟩,
      ⟨1, 2, extendPacket2 0x6b106b100184861⟩,
      ⟨1, 3, extendPacket2 0x180030⟩,
      ⟨1, 4, extendPacket2 0x609b609b44220030⟩,
      ⟨1, 5, extendPacket2 0x8da602b⟩,
      ⟨2, 3, extendPacket2 0xc43⟩,
      ⟨2, 4, extendPacket2 0x22b822b800000499⟩,
      ⟨2, 5, extendPacket2 0x1801⟩,
      ⟨4, 5, extendPacket2 0x1c820000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x7000700060008, extendPacket2 0x270027000b0004, extendPacket2 0x909090906183300⟩,
      ⟨extendPacket2 0xa000a00180003, extendPacket2 0x2c002c000c0011, extendPacket2 0x1e001e007803300⟩,
      ⟨extendPacket2 0x190019000a0008, extendPacket2 0x310031002d0004, extendPacket2 0x891089101e00000⟩,
      ⟨extendPacket2 0x140014001c0008, extendPacket2 0x3a003a002e0004, extendPacket2 0x78007800780000⟩], [
      ⟨0, 1, extendPacket2 0x4a904a94af92090⟩,
      ⟨0, 2, extendPacket2 0x53105310781534a⟩,
      ⟨0, 4, extendPacket2 0x419041958a05050⟩,
      ⟨0, 5, extendPacket2 0x14400000⟩,
      ⟨1, 2, extendPacket2 0x729072900186001⟩,
      ⟨1, 3, extendPacket2 0x2a002a00000000⟩,
      ⟨1, 4, extendPacket2 0x419041944226001⟩,
      ⟨1, 5, extendPacket2 0x840084008da0000⟩,
      ⟨2, 3, extendPacket2 0x128012800000000⟩,
      ⟨2, 4, extendPacket2 0x2a802a800000300⟩,
      ⟨2, 5, extendPacket2 0x840084001800000⟩,
      ⟨3, 4, extendPacket2 0x9a009a00000000⟩,
      ⟨4, 5, extendPacket2 0x84008401c820000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xd000d0044000b, extendPacket2 0xb000b00020015, extendPacket2 0x40a140a160180033⟩,
      ⟨extendPacket2 0x1e001e00120013, extendPacket2 0x16001600210019, extendPacket2 0x4092409260600033⟩,
      ⟨extendPacket2 0x1300130004000b, extendPacket2 0x1d001d00220015, extendPacket2 0x33003300780000⟩], [
      ⟨0, 1, extendPacket2 0x40a140a12ce16482⟩,
      ⟨0, 2, extendPacket2 0x403b403b00006001⟩,
      ⟨0, 3, extendPacket2 0x440844080000408b⟩,
      ⟨0, 4, extendPacket2 0x4011401158a00000⟩,
      ⟨0, 5, extendPacket2 0x74410000⟩,
      ⟨1, 2, extendPacket2 0x232023200004422⟩,
      ⟨1, 3, extendPacket2 0x4330433000040a1⟩,
      ⟨1, 4, extendPacket2 0x4011401144220000⟩,
      ⟨1, 5, extendPacket2 0x8da0000⟩,
      ⟨2, 3, extendPacket2 0x2a002a00000000⟩,
      ⟨2, 4, extendPacket2 0x2a802a80000001a⟩,
      ⟨3, 4, extendPacket2 0x9a009a0000001a⟩,
      ⟨4, 5, extendPacket2 0x1c820000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xe000e0016000c, extendPacket2 0x1e001e00030026, extendPacket2 0x198019818180348⟩,
      ⟨extendPacket2 0x1a001a001a0007, extendPacket2 0x24002400250033, extendPacket2 0x1e001e018600348⟩,
      ⟨extendPacket2 0x40004000c000c, extendPacket2 0x32003200260026, extendPacket2 0x78007800780000⟩], [
      ⟨0, 1, extendPacket2 0x14c214c254f94408⟩,
      ⟨0, 2, extendPacket2 0x1458145818011742⟩,
      ⟨0, 4, extendPacket2 0x14c214c258a04408⟩,
      ⟨0, 5, extendPacket2 0xc411442⟩,
      ⟨1, 2, extendPacket2 0x72907290018051b⟩,
      ⟨1, 3, extendPacket2 0x2a002a00000000⟩,
      ⟨1, 4, extendPacket2 0x483048344224109⟩,
      ⟨1, 5, extendPacket2 0x106b106b08da0000⟩,
      ⟨2, 3, extendPacket2 0x128012800000000⟩,
      ⟨2, 4, extendPacket2 0x330033000000f59⟩,
      ⟨2, 5, extendPacket2 0x1169116900001442⟩,
      ⟨3, 4, extendPacket2 0x9a009a00000000⟩,
      ⟨4, 5, extendPacket2 0x10db10db1c8208c0⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_188
