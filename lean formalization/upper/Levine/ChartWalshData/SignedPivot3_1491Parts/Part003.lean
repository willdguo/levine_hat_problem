import Levine.ChartWalshData.SignedPivot3_1491Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 1491 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 7 2 [0x22002200270031], 6, ![
    ⟨extendPacket0 0x11001100310072, extendPacket0 0x5501550150114b02⟩,
    ⟨extendPacket0 0x44004400720044, extendPacket0 0x505850584b025058⟩,
    ⟨extendPacket0 0x8000800080008, extendPacket0 0x7f807f807f807f80⟩,
    ⟨extendPacket0 0x10001000100011, extendPacket0 0x54005400545501⟩,
    ⟨extendPacket0 0x72007200640030, extendPacket0 0x4b024b0255480544⟩,
    ⟨extendPacket0 0x40004000400040, extendPacket0 0x2820282028202820⟩], [
    ⟨16, [
      ⟨extendPacket0 0x11001100060006, extendPacket0 0x10001001a0013, extendPacket0 0x55005500001e001e⟩,
      ⟨extendPacket0 0x440044000e000e, extendPacket0 0x20002001e0017, extendPacket0 0x50505050001e001e⟩,
      ⟨extendPacket0 0x45004500060006, extendPacket0 0xb000b001a0013, extendPacket0 0x505050500000000⟩,
      ⟨extendPacket0 0x4000400060006, extendPacket0 0x220022001a0013, extendPacket0 0x78007800000000⟩,
      ⟨extendPacket0 0x5000500060006, extendPacket0 0x2b002b001a0013, extendPacket0 0x2d002d00000000⟩], [
      ⟨0, 1, extendPacket0 0x1408140851885185⟩,
      ⟨0, 2, extendPacket0 0xa200a2041145002⟩,
      ⟨0, 3, extendPacket0 0x1408140800000000⟩,
      ⟨0, 4, extendPacket0 0x5280528000000000⟩,
      ⟨0, 5, extendPacket0 0x182b182b00000000⟩,
      ⟨1, 2, extendPacket0 0x50024158⟩,
      ⟨1, 3, extendPacket0 0x1089108900000000⟩,
      ⟨1, 4, extendPacket0 0x5181518100000000⟩,
      ⟨1, 5, extendPacket0 0x10c510c500000000⟩,
      ⟨2, 3, extendPacket0 0x9210921004c0000⟩,
      ⟨2, 4, extendPacket0 0x4c004c⟩,
      ⟨3, 5, extendPacket0 0x8be08be00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8000800030002, extendPacket0 0x4000400230031, extendPacket0 0x780078000330066⟩,
      ⟨extendPacket0 0x10001000b000a, extendPacket0 0x9000900270035, extendPacket0 0x550055000330066⟩,
      ⟨extendPacket0 0xc000c00030002, extendPacket0 0x26002600230031, extendPacket0 0x78007800000000⟩,
      ⟨extendPacket0 0xd000d00030002, extendPacket0 0x2f002f00230031, extendPacket0 0x2a802a800000000⟩], [
      ⟨0, 1, extendPacket0 0x4158415800000000⟩,
      ⟨0, 2, extendPacket0 0xda00da000152802⟩,
      ⟨0, 3, extendPacket0 0x1408140800000000⟩,
      ⟨0, 4, extendPacket0 0x5280528000000000⟩,
      ⟨0, 5, extendPacket0 0x8a208a200002985⟩,
      ⟨1, 2, extendPacket0 0x2d202d228020000⟩,
      ⟨1, 3, extendPacket0 0x10d910d900000000⟩,
      ⟨1, 4, extendPacket0 0x5181518100000000⟩,
      ⟨1, 5, extendPacket0 0x50005029880000⟩,
      ⟨2, 3, extendPacket0 0xba30ba300000000⟩,
      ⟨2, 4, extendPacket0 0x4c⟩,
      ⟨2, 5, extendPacket0 0x282028209280925⟩,
      ⟨3, 5, extendPacket0 0x8a208a200000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x19001900720021, extendPacket0 0x5000500020018, extendPacket0 0x2a802a804b005005⟩,
      ⟨extendPacket0 0x900090021000c, extendPacket0 0xd000d00090026, extendPacket0 0x8c408c450050550⟩,
      ⟨extendPacket0 0x7a007a002c0063, extendPacket0 0x14001400340009, extendPacket0 0x3480348002a81e00⟩,
      ⟨extendPacket0 0x55005500050074, extendPacket0 0x3000300390012, extendPacket0 0x5500550002d4114⟩,
      ⟨extendPacket0 0x4c004c00620053, extendPacket0 0x60006000a0019, extendPacket0 0x198019809420942⟩,
      ⟨extendPacket0 0x4d004d006a0017, extendPacket0 0xf000f000e001b, extendPacket0 0x120c120c10c20303⟩], [
      ⟨0, 1, extendPacket0 0x551c551c483c5307⟩,
      ⟨0, 2, extendPacket0 0x2720272011160000⟩,
      ⟨0, 3, extendPacket0 0x110a110a00004589⟩,
      ⟨0, 4, extendPacket0 0x46884688019f4b60⟩,
      ⟨0, 5, extendPacket0 0x8b70000⟩,
      ⟨1, 2, extendPacket0 0x2d202d23b830556⟩,
      ⟨1, 3, extendPacket0 0x4c004c41580187⟩,
      ⟨1, 4, extendPacket0 0x5181518103445056⟩,
      ⟨1, 5, extendPacket0 0x2a800054⟩,
      ⟨2, 3, extendPacket0 0xba30ba301d30502⟩,
      ⟨2, 4, extendPacket0 0x20a020a0018a0000⟩,
      ⟨2, 5, extendPacket0 0x8a20502⟩,
      ⟨3, 4, extendPacket0 0x19f004c⟩,
      ⟨3, 5, extendPacket0 0x8b70000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x72007200450011, extendPacket0 0x10001000190008, extendPacket0 0x4b004b0005055500⟩,
      ⟨extendPacket0 0x5c005c000d0019, extendPacket0 0xe000e003d000c, extendPacket0 0x2d002d0002852a80⟩,
      ⟨extendPacket0 0x6b006b00390004, extendPacket0 0x15001500050022, extendPacket0 0x618061802a807800⟩,
      ⟨extendPacket0 0x73007300530042, extendPacket0 0x190019000b0011, extendPacket0 0x606060609420606⟩,
      ⟨extendPacket0 0x7b007b005b004a, extendPacket0 0x1d001d000f0015, extendPacket0 0x186018624420186⟩], [
      ⟨0, 1, extendPacket0 0x55005500109c19e0⟩,
      ⟨0, 2, extendPacket0 0x772277220015168e⟩,
      ⟨0, 3, extendPacket0 0xa20⟩,
      ⟨0, 4, extendPacket0 0x5500550000000349⟩,
      ⟨0, 5, extendPacket0 0x150000⟩,
      ⟨1, 2, extendPacket0 0x391439143c032127⟩,
      ⟨1, 3, extendPacket0 0xa795002⟩,
      ⟨1, 4, extendPacket0 0x5181518103440000⟩,
      ⟨1, 5, extendPacket0 0x3085002⟩,
      ⟨2, 3, extendPacket0 0x2a9c2a9c20b525a2⟩,
      ⟨2, 4, extendPacket0 0x2802280204c40485⟩,
      ⟨2, 5, extendPacket0 0x18a2802⟩,
      ⟨3, 5, extendPacket0 0x150000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x180018007a0072, extendPacket0 0xc000c00060001, extendPacket0 0x1980198034804b00⟩,
      ⟨extendPacket0 0x62006200180008, extendPacket0 0x180018000c0004, extendPacket0 0x94209421e006180⟩,
      ⟨extendPacket0 0x6a006a00290036, extendPacket0 0x1c001c000d0003, extendPacket0 0x10c210c220c10a0a⟩,
      ⟨extendPacket0 0x1800180016003e, extendPacket0 0xc000c00120007, extendPacket0 0xa0a208a⟩,
      ⟨extendPacket0 0x18001800270072, extendPacket0 0xc000c00130001, extendPacket0 0x4b0000⟩], [
      ⟨0, 1, extendPacket0 0x50025002019f5ba5⟩,
      ⟨0, 2, extendPacket0 0x110a110a20b531ae⟩,
      ⟨0, 3, extendPacket0 0x10890000⟩,
      ⟨0, 4, extendPacket0 0x41084108019f0000⟩,
      ⟨1, 2, extendPacket0 0x114611463e8161ac⟩,
      ⟨1, 3, extendPacket0 0xa790000⟩,
      ⟨1, 4, extendPacket0 0x518151810a200000⟩,
      ⟨2, 3, extendPacket0 0x25fb0000⟩,
      ⟨2, 4, extendPacket0 0x8a208a200000000⟩,
      ⟨3, 4, extendPacket0 0x1d30000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x360036005d004c, extendPacket0 0x12001200150006, extendPacket0 0xa0a0a0a285002d0⟩,
      ⟨extendPacket0 0x270027002f007c, extendPacket0 0x13001300170016, extendPacket0 0xa0a0a0a20c12094⟩,
      ⟨extendPacket0 0x360036007c0029, extendPacket0 0x120012001c001c, extendPacket0 0xa142244⟩,
      ⟨extendPacket0 0x360036004d004c, extendPacket0 0x120012001d0006, extendPacket0 0x2850000⟩], [
      ⟨0, 1, extendPacket0 0x410841080a354245⟩,
      ⟨0, 2, extendPacket0 0xa200a200000410c⟩,
      ⟨0, 3, extendPacket0 0x150000⟩,
      ⟨0, 4, extendPacket0 0x5002500200000349⟩,
      ⟨1, 2, extendPacket0 0x20a06067⟩,
      ⟨1, 3, extendPacket0 0x9710000⟩,
      ⟨1, 4, extendPacket0 0x5181518100000054⟩,
      ⟨2, 3, extendPacket0 0x18a2222⟩,
      ⟨2, 4, extendPacket0 0x1cb⟩,
      ⟨3, 4, extendPacket0 0x4c⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x3e003e00080038, extendPacket0 0x16001600040014, extendPacket0 0x208a208a07802a80⟩,
      ⟨extendPacket0 0x2f002f00430032, extendPacket0 0x17001700030021, extendPacket0 0x208a208a03032222⟩,
      ⟨extendPacket0 0x3e003e004b003a, extendPacket0 0x16001600070025, extendPacket0 0x48308a2⟩], [
      ⟨0, 1, extendPacket0 0x4108410852800000⟩,
      ⟨0, 2, extendPacket0 0x20a020a045890282⟩,
      ⟨0, 4, extendPacket0 0x5002500200000a20⟩,
      ⟨0, 5, extendPacket0 0x2a80⟩,
      ⟨1, 2, extendPacket0 0x57820000⟩,
      ⟨1, 4, extendPacket0 0x5181518100000000⟩,
      ⟨2, 4, extendPacket0 0x20a0⟩,
      ⟨2, 5, extendPacket0 0x20a0⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x260026006c0027, extendPacket0 0x1a001a0014000b, extendPacket0 0xa0a0a0a2a80004b⟩,
      ⟨extendPacket0 0x370037001e002f, extendPacket0 0x1b001b0016000f, extendPacket0 0xa0a0a0a208a004b⟩,
      ⟨extendPacket0 0x26002600370027, extendPacket0 0x1a001a001b000b, extendPacket0 0xa0a0000⟩], [
      ⟨0, 1, extendPacket0 0x410841085a220000⟩,
      ⟨0, 2, extendPacket0 0xa200a2041140502⟩,
      ⟨0, 3, extendPacket0 0x780⟩,
      ⟨0, 4, extendPacket0 0x50025002018a0000⟩,
      ⟨1, 2, extendPacket0 0x7a82004c⟩,
      ⟨1, 3, extendPacket0 0xbaa0000⟩,
      ⟨1, 4, extendPacket0 0x5181518100000000⟩,
      ⟨2, 3, extendPacket0 0x590305⟩,
      ⟨2, 4, extendPacket0 0x4c0000⟩,
      ⟨3, 4, extendPacket0 0x18a0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1491


namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 1491 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1491 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1491


namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 1491 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1491


namespace Levine.ChartWalshPrice.SignedPivot3_1491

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

end Levine.ChartWalshPrice.SignedPivot3_1491
