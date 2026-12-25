import Levine.ChartWalshData.SignedPivot4_4330Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot4_4330

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 4330 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 0 0

def packet0 : Section.Packet :=
  ⟨0, masks 8 0 [0x34, 0x69], 6, ![
    ⟨extendPacket0 0x82, extendPacket0 0x5e42⟩,
    ⟨extendPacket0 0x31, extendPacket0 0x5401⟩,
    ⟨extendPacket0 0x48, extendPacket0 0x7bc4⟩,
    ⟨extendPacket0 0x94, extendPacket0 0x4048⟩,
    ⟨extendPacket0 0x70, extendPacket0 0x510⟩,
    ⟨extendPacket0 0xc8, extendPacket0 0x43e0⟩], [
    ⟨16, [
      ⟨extendPacket0 0xb3, extendPacket0 0x3, extendPacket0 0xa41⟩,
      ⟨extendPacket0 0x16, extendPacket0 0x9, extendPacket0 0xa0a⟩,
      ⟨extendPacket0 0x9, extendPacket0 0x16, extendPacket0 0x55⟩,
      ⟨extendPacket0 0x2e, extendPacket0 0x1d, extendPacket0 0x1e⟩], [
      ⟨0, 1, extendPacket0 0x5e75⟩,
      ⟨0, 2, extendPacket0 0x1007⟩,
      ⟨0, 3, extendPacket0 0x4c54⟩,
      ⟨0, 4, extendPacket0 0x413⟩,
      ⟨1, 2, extendPacket0 0x1007⟩,
      ⟨1, 3, extendPacket0 0x4452⟩,
      ⟨1, 4, extendPacket0 0x413⟩,
      ⟨2, 3, extendPacket0 0x37c⟩,
      ⟨3, 4, extendPacket0 0x15a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xa5, extendPacket0 0xa, extendPacket0 0x1441⟩,
      ⟨extendPacket0 0x27, extendPacket0 0xb, extendPacket0 0x4209⟩,
      ⟨extendPacket0 0x1f, extendPacket0 0x1f, extendPacket0 0x3048⟩,
      ⟨extendPacket0 0x2, extendPacket0 0x25, extendPacket0 0x6600⟩], [
      ⟨0, 1, extendPacket0 0x561d⟩,
      ⟨0, 2, extendPacket0 0x4209⟩,
      ⟨0, 3, extendPacket0 0x4674⟩,
      ⟨0, 4, extendPacket0 0x1069⟩,
      ⟨0, 5, extendPacket0 0x4e1c⟩,
      ⟨1, 2, extendPacket0 0x3410⟩,
      ⟨2, 3, extendPacket0 0x206a⟩,
      ⟨2, 4, extendPacket0 0x206a⟩,
      ⟨2, 5, extendPacket0 0x2802⟩,
      ⟨3, 4, extendPacket0 0x6e⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x41, extendPacket0 0x12, extendPacket0 0x1111⟩,
      ⟨extendPacket0 0xba, extendPacket0 0x15, extendPacket0 0x2094⟩,
      ⟨extendPacket0 0x1d, extendPacket0 0x3a, extendPacket0 0x1089⟩,
      ⟨extendPacket0 0xca, extendPacket0 0x5, extendPacket0 0x186⟩,
      ⟨extendPacket0 0x79, extendPacket0 0x6, extendPacket0 0x20c1⟩,
      ⟨extendPacket0 0x6f, extendPacket0 0xf, extendPacket0 0x4b⟩], [
      ⟨0, 1, extendPacket0 0x1007⟩,
      ⟨0, 2, extendPacket0 0x3410⟩,
      ⟨0, 3, extendPacket0 0x124f⟩,
      ⟨0, 4, extendPacket0 0x134⟩,
      ⟨0, 5, extendPacket0 0x1414⟩,
      ⟨1, 2, extendPacket0 0x3410⟩,
      ⟨1, 4, extendPacket0 0x134⟩,
      ⟨1, 5, extendPacket0 0x413⟩,
      ⟨2, 3, extendPacket0 0x248⟩,
      ⟨2, 4, extendPacket0 0x215e⟩,
      ⟨2, 5, extendPacket0 0xca⟩,
      ⟨3, 4, extendPacket0 0x6e⟩,
      ⟨3, 5, extendPacket0 0xca⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x14, extendPacket0 0x2c, extendPacket0 0x2828⟩,
      ⟨extendPacket0 0x25, extendPacket0 0x2e, extendPacket0 0x2d⟩,
      ⟨extendPacket0 0xb, extendPacket0 0x33, extendPacket0 0x4803⟩,
      ⟨extendPacket0 0x5e, extendPacket0 0xd, extendPacket0 0x6006⟩], [
      ⟨0, 1, extendPacket0 0xc7b⟩,
      ⟨0, 2, extendPacket0 0x6dae⟩,
      ⟨0, 3, extendPacket0 0x806⟩,
      ⟨0, 4, extendPacket0 0x4d0e⟩,
      ⟨0, 5, extendPacket0 0x408b⟩,
      ⟨1, 2, extendPacket0 0x527⟩,
      ⟨1, 3, extendPacket0 0x402f⟩,
      ⟨1, 4, extendPacket0 0x527⟩,
      ⟨1, 5, extendPacket0 0x6e⟩,
      ⟨2, 5, extendPacket0 0x2004⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4330
