import Levine.ChartWalshData.SignedPivot4_458Parts.Part040

namespace Levine.ChartWalshPrice.SignedPivot4_458

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket6 := widen 8 2 0

def packet6 : Section.Packet :=
  ⟨2, masks 8 2 [0x2e002a00630067], 7, ![
    ⟨extendPacket6 0x51005100510051, extendPacket6 0x5401540154015401⟩,
    ⟨extendPacket6 0xb200ec00e400b2, extendPacket6 0x7e021ec861487e02⟩,
    ⟨extendPacket6 0x2400b200080008, extendPacket6 0x78487e027f807f80⟩,
    ⟨extendPacket6 0x10001000100010, extendPacket6 0x4000400040004⟩,
    ⟨extendPacket6 0x80008000b20024, extendPacket6 0x185018507e027848⟩,
    ⟨extendPacket6 0x68006800600060, extendPacket6 0x7ee07ee001600160⟩,
    ⟨extendPacket6 0xc000c000800080, extendPacket6 0x1900190018501850⟩], [
    ⟨16, [
      ⟨extendPacket6 0x24006c0008002c, extendPacket6 0x4001200040014, extendPacket6 0x78000618078004c8⟩,
      ⟨extendPacket6 0xa4003900070039, extendPacket6 0x14002100130025, extendPacket6 0x601820c1030320c1⟩,
      ⟨extendPacket6 0x60026000f0015, extendPacket6 0x1e002e00170031, extendPacket6 0xc120a0a04832409⟩,
      ⟨extendPacket6 0xd00040008002c, extendPacket6 0x2d003200040014, extendPacket6 0x1089285000000000⟩,
      ⟨extendPacket6 0x3f001b0008002c, extendPacket6 0x3f003d00040014, extendPacket6 0x483048300000000⟩], [
      ⟨0, 1, extendPacket6 0x113b533200000000⟩,
      ⟨0, 2, extendPacket6 0x1518262343a10483⟩,
      ⟨0, 3, extendPacket6 0x1518042b00000000⟩,
      ⟨0, 4, extendPacket6 0x402b1143440804fb⟩,
      ⟨0, 5, extendPacket6 0x1518000000000000⟩,
      ⟨1, 2, extendPacket6 0x1e004b9b45a02810⟩,
      ⟨1, 3, extendPacket6 0xd190bb800000000⟩,
      ⟨1, 4, extendPacket6 0xb181a2b43a12e11⟩,
      ⟨1, 5, extendPacket6 0x99a265b00000601⟩,
      ⟨2, 3, extendPacket6 0x78000000000000⟩,
      ⟨2, 4, extendPacket6 0x202a202202820bb8⟩,
      ⟨2, 5, extendPacket6 0xb18000000000282⟩,
      ⟨3, 4, extendPacket6 0x78000000000000⟩,
      ⟨4, 5, extendPacket6 0x28200d0000001d8⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x32001f0018003c, extendPacket6 0x12000f000c001c, extendPacket6 0x2442240907800780⟩,
      ⟨extendPacket6 0x39003d0017004c, extendPacket6 0x210013001b0034, extendPacket6 0x20c14209030302a8⟩,
      ⟨extendPacket6 0xb0022001f0005, extendPacket6 0x33001c001f0039, extendPacket6 0x483660004830528⟩], [
      ⟨0, 1, extendPacket6 0x2d33462200001e00⟩,
      ⟨0, 2, extendPacket6 0x942600143a10322⟩,
      ⟨0, 3, extendPacket6 0x402300000000⟩,
      ⟨0, 4, extendPacket6 0x423042b44081cfa⟩,
      ⟨0, 5, extendPacket6 0x78⟩,
      ⟨1, 2, extendPacket6 0x220845a00c19⟩,
      ⟨1, 3, extendPacket6 0x22a00000000⟩,
      ⟨1, 4, extendPacket6 0x2f69022a43a11e00⟩,
      ⟨1, 5, extendPacket6 0x2d93000000000601⟩,
      ⟨2, 3, extendPacket6 0x282⟩,
      ⟨2, 4, extendPacket6 0x942220802820a18⟩,
      ⟨2, 5, extendPacket6 0x9420000000001a0⟩,
      ⟨3, 4, extendPacket6 0x78⟩,
      ⟨3, 5, extendPacket6 0x78⟩,
      ⟨4, 5, extendPacket6 0x282000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x16002d00310008, extendPacket6 0x16001b00210004, extendPacket6 0x140a108914415500⟩,
      ⟨extendPacket6 0x1d003600390031, extendPacket6 0x25002600250021, extendPacket6 0x1089140a0a415500⟩,
      ⟨extendPacket6 0x2f000b00360008, extendPacket6 0x37003500320004, extendPacket6 0x48304831e000000⟩], [
      ⟨0, 1, extendPacket6 0x113b042b51b01e00⟩,
      ⟨0, 2, extendPacket6 0x78113b4b335332⟩,
      ⟨0, 3, extendPacket6 0x113b00000000⟩,
      ⟨0, 4, extendPacket6 0x1143156814101c82⟩,
      ⟨0, 5, extendPacket6 0x1518114300005010⟩,
      ⟨1, 2, extendPacket6 0xb18208a4e600c19⟩,
      ⟨1, 3, extendPacket6 0xa800000000⟩,
      ⟨1, 4, extendPacket6 0x2208022a00001e00⟩,
      ⟨1, 5, extendPacket6 0x99a208a00000601⟩,
      ⟨2, 4, extendPacket6 0x202a022a0a100a60⟩,
      ⟨2, 5, extendPacket6 0xb1800000000035a⟩,
      ⟨4, 5, extendPacket6 0x282000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket6 0x22000f00210018, extendPacket6 0x1a00070029000c, extendPacket6 0x2442244214415500⟩,
      ⟨extendPacket6 0x29003200290021, extendPacket6 0x290014002d0029, extendPacket6 0x20c124420a415500⟩,
      ⟨extendPacket6 0x1b000f00260018, extendPacket6 0x3b0007003a000c, extendPacket6 0x48300001e000000⟩], [
      ⟨0, 1, extendPacket6 0x2d33151051b01e00⟩,
      ⟨0, 2, extendPacket6 0x94220224b335332⟩,
      ⟨0, 4, extendPacket6 0x423156814101c82⟩,
      ⟨0, 5, extendPacket6 0x5010⟩,
      ⟨1, 2, extendPacket6 0x20224e600c19⟩,
      ⟨1, 4, extendPacket6 0x2f69114300001e00⟩,
      ⟨1, 5, extendPacket6 0x2d93000000000601⟩,
      ⟨2, 4, extendPacket6 0x94220220a100a60⟩,
      ⟨2, 5, extendPacket6 0x94200000000035a⟩,
      ⟨4, 5, extendPacket6 0x282000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_458
