import Levine.ChartWalshData.SignedPivot4_5422Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_5422

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 5422 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 1 0

def packet0 : Section.Packet :=
  ⟨1, masks 8 1 [0xbd00a7], 7, ![
    ⟨extendPacket0 0x6a0021, extendPacket0 0x3e825411⟩,
    ⟨extendPacket0 0xb10062, extendPacket0 0x1c014102⟩,
    ⟨extendPacket0 0x7c0008, extendPacket0 0x20887f80⟩,
    ⟨extendPacket0 0x880010, extendPacket0 0x37840014⟩,
    ⟨extendPacket0 0x900074, extendPacket0 0x48105f08⟩,
    ⟨extendPacket0 0x400040, extendPacket0 0x26202620⟩,
    ⟨extendPacket0 0xa000a0, extendPacket0 0x49404940⟩], [
    ⟨16, [
      ⟨extendPacket0 0x880021, extendPacket0 0x80001, extendPacket0 0x33004411⟩,
      ⟨extendPacket0 0x210008, extendPacket0 0x120004, extendPacket0 0x44115500⟩,
      ⟨extendPacket0 0x860031, extendPacket0 0x150009, extendPacket0 0x12125005⟩,
      ⟨extendPacket0 0x180072, extendPacket0 0x18000a, extendPacket0 0x61804114⟩,
      ⟨extendPacket0 0x9b0021, extendPacket0 0x230001, extendPacket0 0x4830000⟩], [
      ⟨0, 1, extendPacket0 0x68f0000⟩,
      ⟨0, 2, extendPacket0 0x1a721420⟩,
      ⟨0, 3, extendPacket0 0x1bb85057⟩,
      ⟨0, 4, extendPacket0 0x725f0000⟩,
      ⟨0, 5, extendPacket0 0x8e0000⟩,
      ⟨0, 6, extendPacket0 0x41140000⟩,
      ⟨1, 2, extendPacket0 0x4101⟩,
      ⟨1, 3, extendPacket0 0x4114⟩,
      ⟨1, 4, extendPacket0 0x44770000⟩,
      ⟨1, 5, extendPacket0 0x6010000⟩,
      ⟨2, 4, extendPacket0 0x8530000⟩,
      ⟨3, 4, extendPacket0 0x49c90000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x720003, extendPacket0 0x190023, extendPacket0 0x41140303⟩,
      ⟨extendPacket0 0xe002a, extendPacket0 0x1d0026, extendPacket0 0x619e08a2⟩,
      ⟨extendPacket0 0x8d0015, extendPacket0 0x260031, extendPacket0 0x10890909⟩,
      ⟨extendPacket0 0x13003c, extendPacket0 0x2b0034, extendPacket0 0x300302a8⟩], [
      ⟨0, 1, extendPacket0 0x24870563⟩,
      ⟨0, 2, extendPacket0 0x14ae4d60⟩,
      ⟨0, 3, extendPacket0 0x14200000⟩,
      ⟨0, 4, extendPacket0 0x202e40cb⟩,
      ⟨0, 5, extendPacket0 0x8e46ca⟩,
      ⟨1, 2, extendPacket0 0x4a94caa⟩,
      ⟨1, 3, extendPacket0 0x4a90000⟩,
      ⟨1, 4, extendPacket0 0x4101⟩,
      ⟨1, 5, extendPacket0 0x43a9⟩,
      ⟨2, 3, extendPacket0 0x3ec0000⟩,
      ⟨2, 4, extendPacket0 0x40de08c8⟩,
      ⟨2, 5, extendPacket0 0x22080601⟩,
      ⟨4, 5, extendPacket0 0x362⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x160018, extendPacket0 0x5000c, extendPacket0 0x140a2a80⟩,
      ⟨extendPacket0 0xc80016, extendPacket0 0x280012, extendPacket0 0x10a40a0a⟩,
      ⟨extendPacket0 0x5001e, extendPacket0 0x2e0016, extendPacket0 0x2d208a⟩,
      ⟨extendPacket0 0xb0018, extendPacket0 0x33000c, extendPacket0 0x4830000⟩], [
      ⟨0, 1, extendPacket0 0x42745a8⟩,
      ⟨0, 2, extendPacket0 0x12af4700⟩,
      ⟨0, 3, extendPacket0 0x14200000⟩,
      ⟨0, 4, extendPacket0 0x8e0000⟩,
      ⟨0, 5, extendPacket0 0x18da46ca⟩,
      ⟨1, 2, extendPacket0 0x4a96ea2⟩,
      ⟨1, 3, extendPacket0 0x4270000⟩,
      ⟨1, 4, extendPacket0 0x4270000⟩,
      ⟨1, 5, extendPacket0 0xc744101⟩,
      ⟨2, 3, extendPacket0 0x8e2ac0⟩,
      ⟨2, 4, extendPacket0 0x8c8⟩,
      ⟨2, 5, extendPacket0 0x2a80601⟩,
      ⟨4, 5, extendPacket0 0x23c2⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1d0006, extendPacket0 0x36001a, extendPacket0 0x4209001e⟩,
      ⟨extendPacket0 0x83000e, extendPacket0 0x3b001e, extendPacket0 0x303001e⟩,
      ⟨extendPacket0 0x110006, extendPacket0 0x42001a, extendPacket0 0x41410000⟩,
      ⟨extendPacket0 0x70006, extendPacket0 0x47001a, extendPacket0 0x4b0000⟩], [
      ⟨0, 1, extendPacket0 0x2a845a8⟩,
      ⟨0, 2, extendPacket0 0x2a5b4700⟩,
      ⟨0, 3, extendPacket0 0xe520000⟩,
      ⟨0, 4, extendPacket0 0x48030000⟩,
      ⟨0, 5, extendPacket0 0x248746ca⟩,
      ⟨0, 6, extendPacket0 0x49470000⟩,
      ⟨1, 2, extendPacket0 0x4462⟩,
      ⟨1, 3, extendPacket0 0x4a90000⟩,
      ⟨1, 5, extendPacket0 0xe524101⟩,
      ⟨2, 3, extendPacket0 0x3620015⟩,
      ⟨2, 4, extendPacket0 0x488d2208⟩,
      ⟨2, 5, extendPacket0 0x22080601⟩,
      ⟨2, 6, extendPacket0 0x1ca0000⟩,
      ⟨3, 4, extendPacket0 0x1ca0000⟩,
      ⟨3, 5, extendPacket0 0x1ca0000⟩,
      ⟨3, 6, extendPacket0 0x9990000⟩,
      ⟨4, 5, extendPacket0 0x480323c2⟩,
      ⟨4, 6, extendPacket0 0x48030000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5422
