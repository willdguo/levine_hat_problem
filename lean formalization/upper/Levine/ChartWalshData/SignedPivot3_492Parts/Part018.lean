import Levine.ChartWalshData.SignedPivot3_492Parts.Part017

namespace Levine.ChartWalshPrice.SignedPivot3_492

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 1 0

def packet1 : Section.Packet :=
  ⟨1, masks 7 1 [0x260021], 6, ![
    ⟨extendPacket1 0x110052, extendPacket1 0x55414872⟩,
    ⟨extendPacket1 0x720004, extendPacket1 0x49327878⟩,
    ⟨extendPacket1 0x480048, extendPacket1 0x51805180⟩,
    ⟨extendPacket1 0x100010, extendPacket1 0x140014⟩,
    ⟨extendPacket1 0x240031, extendPacket1 0x79385401⟩,
    ⟨extendPacket1 0x400040, extendPacket1 0x2e002e00⟩], [
    ⟨16, [
      ⟨extendPacket1 0x11001e, extendPacket1 0x10007, extendPacket1 0x14416180⟩,
      ⟨extendPacket1 0x2b0014, extendPacket1 0x7000a, extendPacket1 0xc126060⟩,
      ⟨extendPacket1 0x1000a, extendPacket1 0x9000d, extendPacket1 0x5501e0⟩,
      ⟨extendPacket1 0x2a001e, extendPacket1 0xe0007, extendPacket1 0x18060000⟩], [
      ⟨0, 1, extendPacket1 0xd9e32e1⟩,
      ⟨0, 2, extendPacket1 0x1102507c⟩,
      ⟨0, 3, extendPacket1 0x115d40a1⟩,
      ⟨1, 2, extendPacket1 0x1b082396⟩,
      ⟨1, 3, extendPacket1 0xb9f2222⟩,
      ⟨2, 3, extendPacket1 0x1e0180⟩,
      ⟨2, 5, extendPacket1 0xc0b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x250025, extendPacket1 0x19001a, extendPacket1 0x24092828⟩,
      ⟨extendPacket1 0xe0012, extendPacket1 0x1e0021, extendPacket1 0x208a2222⟩,
      ⟨extendPacket1 0x1f0016, extendPacket1 0x1f0023, extendPacket1 0x4830a0a⟩], [
      ⟨0, 1, extendPacket1 0x170332ab⟩,
      ⟨0, 2, extendPacket1 0x18b0000⟩,
      ⟨0, 3, extendPacket1 0xa20⟩,
      ⟨0, 4, extendPacket1 0x22081ca8⟩,
      ⟨0, 5, extendPacket1 0xc21⟩,
      ⟨1, 2, extendPacket1 0x1b080000⟩,
      ⟨1, 3, extendPacket1 0x2208⟩,
      ⟨1, 4, extendPacket1 0x22082208⟩,
      ⟨1, 5, extendPacket1 0x2208⟩,
      ⟨2, 4, extendPacket1 0x22080000⟩,
      ⟨2, 5, extendPacket1 0xc0b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x240004, extendPacket1 0x100002, extendPacket1 0x78001860⟩,
      ⟨extendPacket1 0x22001a, extendPacket1 0x2a0005, extendPacket1 0x66001860⟩,
      ⟨extendPacket1 0x180004, extendPacket1 0x2c0002, extendPacket1 0x1e000000⟩], [
      ⟨0, 1, extendPacket1 0x46944ae1⟩,
      ⟨0, 2, extendPacket1 0x11025a68⟩,
      ⟨0, 3, extendPacket1 0x50020000⟩,
      ⟨0, 4, extendPacket1 0x57960000⟩,
      ⟨0, 5, extendPacket1 0x50020000⟩,
      ⟨1, 2, extendPacket1 0x1b085002⟩,
      ⟨1, 3, extendPacket1 0xa200000⟩,
      ⟨1, 4, extendPacket1 0x39000000⟩,
      ⟨1, 5, extendPacket1 0xa140000⟩,
      ⟨2, 5, extendPacket1 0x6010000⟩,
      ⟨3, 4, extendPacket1 0x22220000⟩,
      ⟨4, 5, extendPacket1 0x24170000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x1e002b, extendPacket1 0x160015, extendPacket1 0x208a0483⟩,
      ⟨extendPacket1 0xf002f, extendPacket1 0x170017, extendPacket1 0x208a0483⟩], [
      ⟨0, 1, extendPacket1 0x11025002⟩,
      ⟨0, 2, extendPacket1 0x78a501c⟩,
      ⟨0, 4, extendPacket1 0x22080000⟩,
      ⟨1, 2, extendPacket1 0x1b084095⟩,
      ⟨1, 4, extendPacket1 0x601⟩,
      ⟨2, 5, extendPacket1 0xc0b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x8000e, extendPacket1 0x24000f, extendPacket1 0x2a806180⟩,
      ⟨extendPacket1 0x190008, extendPacket1 0x250024, extendPacket1 0x2a806180⟩], [
      ⟨0, 1, extendPacket1 0x111c3281⟩,
      ⟨0, 2, extendPacket1 0x78a0180⟩,
      ⟨0, 3, extendPacket1 0x40a1⟩,
      ⟨0, 4, extendPacket1 0x2216501c⟩,
      ⟨0, 5, extendPacket1 0xa0a4095⟩,
      ⟨1, 2, extendPacket1 0x1b080180⟩,
      ⟨1, 3, extendPacket1 0x2222⟩,
      ⟨1, 4, extendPacket1 0x4694⟩,
      ⟨1, 5, extendPacket1 0x2417⟩,
      ⟨2, 3, extendPacket1 0x180⟩,
      ⟨2, 5, extendPacket1 0xc0b0180⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_492
