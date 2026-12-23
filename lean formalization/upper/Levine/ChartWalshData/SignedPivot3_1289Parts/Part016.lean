import Levine.ChartWalshData.SignedPivot3_1289Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot3_1289

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 1289 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 7 1 [0x710021, 0x3e0032], 5, ![
    ⟨extendPacket0 0x620004, extendPacket0 0x49427878⟩,
    ⟨extendPacket0 0x3c0048, extendPacket0 0x6885180⟩,
    ⟨extendPacket0 0x190052, extendPacket0 0x2a814832⟩,
    ⟨extendPacket0 0x300031, extendPacket0 0x1705425⟩,
    ⟨extendPacket0 0x680040, extendPacket0 0x50a42e00⟩], [
    ⟨8, [
      ⟨extendPacket0 0x190004, extendPacket0 0x40001, extendPacket0 0x2a806018⟩,
      ⟨extendPacket0 0x25000c, extendPacket0 0x60013, extendPacket0 0x24090198⟩,
      ⟨extendPacket0 0x68001e, extendPacket0 0x100007, extendPacket0 0x10a46180⟩,
      ⟨extendPacket0 0xa0004, extendPacket0 0x110001, extendPacket0 0x18600000⟩,
      ⟨extendPacket0 0x60004, extendPacket0 0x1b0001, extendPacket0 0x6060000⟩,
      ⟨extendPacket0 0x470004, extendPacket0 0x70001, extendPacket0 0x4b0000⟩], [
      ⟨0, 1, extendPacket0 0x68c2208⟩,
      ⟨0, 2, extendPacket0 0x8033281⟩,
      ⟨0, 3, extendPacket0 0x8030000⟩,
      ⟨0, 4, extendPacket0 0x10ef001a⟩,
      ⟨1, 2, extendPacket0 0x26005198⟩,
      ⟨1, 3, extendPacket0 0x6670000⟩,
      ⟨1, 4, extendPacket0 0x6350180⟩,
      ⟨2, 3, extendPacket0 0x8e80000⟩,
      ⟨2, 4, extendPacket0 0x8ba0000⟩,
      ⟨3, 4, extendPacket0 0x8d0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x620079, extendPacket0 0x1000a, extendPacket0 0x9420505⟩,
      ⟨extendPacket0 0x52007d, extendPacket0 0x9000b, extendPacket0 0x48301111⟩,
      ⟨extendPacket0 0xc0063, extendPacket0 0xa000c, extendPacket0 0x781414⟩,
      ⟨extendPacket0 0x5e0079, extendPacket0 0x3000a, extendPacket0 0x410a0000⟩], [
      ⟨0, 1, extendPacket0 0x41cb1113⟩,
      ⟨0, 2, extendPacket0 0x31⟩,
      ⟨0, 3, extendPacket0 0x40540031⟩,
      ⟨0, 4, extendPacket0 0xb90000⟩,
      ⟨1, 3, extendPacket0 0xb90604⟩,
      ⟨2, 3, extendPacket0 0x88e16bc⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x150052, extendPacket0 0xe0004, extendPacket0 0x9094830⟩,
      ⟨extendPacket0 0x540067, extendPacket0 0x12000d, extendPacket0 0x120c4422⟩,
      ⟨extendPacket0 0x36002b, extendPacket0 0x13000e, extendPacket0 0x18060c12⟩,
      ⟨extendPacket0 0x130052, extendPacket0 0x150004, extendPacket0 0x3030000⟩], [
      ⟨0, 1, extendPacket0 0x3960a21⟩,
      ⟨0, 2, extendPacket0 0x80310a2⟩,
      ⟨0, 3, extendPacket0 0x9254c80⟩,
      ⟨0, 4, extendPacket0 0x19ac0000⟩,
      ⟨1, 2, extendPacket0 0x209001a⟩,
      ⟨1, 3, extendPacket0 0x8d062a⟩,
      ⟨1, 4, extendPacket0 0x2090000⟩,
      ⟨2, 3, extendPacket0 0x8d10b8⟩,
      ⟨2, 4, extendPacket0 0x2090000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x7b0008, extendPacket0 0x50012, extendPacket0 0x42421980⟩,
      ⟨extendPacket0 0x6e001a, extendPacket0 0xb0006, extendPacket0 0x40921980⟩,
      ⟨extendPacket0 0x290008, extendPacket0 0xc0012, extendPacket0 0x2d00000⟩], [
      ⟨0, 1, extendPacket0 0x42820000⟩,
      ⟨0, 2, extendPacket0 0x40060a21⟩,
      ⟨0, 3, extendPacket0 0x48570630⟩,
      ⟨0, 4, extendPacket0 0x1c82⟩,
      ⟨1, 2, extendPacket0 0x180⟩,
      ⟨1, 3, extendPacket0 0x2b00000⟩,
      ⟨1, 4, extendPacket0 0x2b00180⟩,
      ⟨2, 3, extendPacket0 0x8ba10b8⟩,
      ⟨2, 4, extendPacket0 0x2b00000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1289
