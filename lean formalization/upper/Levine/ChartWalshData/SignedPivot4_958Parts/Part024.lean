import Levine.ChartWalshData.SignedPivot4_958Parts.Part023

namespace Levine.ChartWalshPrice.SignedPivot4_958

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 0 0

def packet2 : Section.Packet :=
  ⟨0, masks 8 0 [0x11], 7, ![
    ⟨extendPacket2 0x42, extendPacket2 0x6546⟩,
    ⟨extendPacket2 0xa4, extendPacket2 0x6508⟩,
    ⟨extendPacket2 0xc8, extendPacket2 0x6180⟩,
    ⟨extendPacket2 0x31, extendPacket2 0x5501⟩,
    ⟨extendPacket2 0x20, extendPacket2 0x50⟩,
    ⟨extendPacket2 0x80, extendPacket2 0x1d20⟩,
    ⟨extendPacket2 0xc0, extendPacket2 0x1e00⟩], [
    ⟨16, [
      ⟨extendPacket2 0xc8, extendPacket2 0x4, extendPacket2 0x6180⟩,
      ⟨extendPacket2 0x2e, extendPacket2 0x7, extendPacket2 0x210c⟩,
      ⟨extendPacket2 0x31, extendPacket2 0x8, extendPacket2 0x5500⟩,
      ⟨extendPacket2 0x1f, extendPacket2 0xf, extendPacket2 0x4b⟩,
      ⟨extendPacket2 0xc6, extendPacket2 0x13, extendPacket2 0x1e⟩,
      ⟨extendPacket2 0x4c, extendPacket2 0x16, extendPacket2 0x4c8⟩,
      ⟨extendPacket2 0x11, extendPacket2 0x18, extendPacket2 0x1111⟩], [
      ⟨0, 1, extendPacket2 0x2758⟩,
      ⟨0, 2, extendPacket2 0x4126⟩,
      ⟨0, 3, extendPacket2 0x470b⟩,
      ⟨0, 4, extendPacket2 0x67f⟩,
      ⟨1, 2, extendPacket2 0x1ab⟩,
      ⟨1, 3, extendPacket2 0x1ab⟩,
      ⟨1, 4, extendPacket2 0x52⟩,
      ⟨2, 3, extendPacket2 0x62b⟩,
      ⟨2, 4, extendPacket2 0x1ab⟩,
      ⟨3, 4, extendPacket2 0x1273⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0xf9, extendPacket2 0xc, extendPacket2 0x3480⟩,
      ⟨extendPacket2 0xe, extendPacket2 0x17, extendPacket2 0x186⟩,
      ⟨extendPacket2 0x24, extendPacket2 0x22, extendPacket2 0x2828⟩,
      ⟨extendPacket2 0xa, extendPacket2 0x25, extendPacket2 0x66⟩,
      ⟨extendPacket2 0xc0, extendPacket2 0x40, extendPacket2 0x1e00⟩,
      ⟨extendPacket2 0x17, extendPacket2 0x4b, extendPacket2 0x348⟩], [
      ⟨0, 1, extendPacket2 0x275e⟩,
      ⟨0, 2, extendPacket2 0x20d8⟩,
      ⟨0, 3, extendPacket2 0x1458⟩,
      ⟨0, 4, extendPacket2 0x6⟩,
      ⟨0, 5, extendPacket2 0x357f⟩,
      ⟨0, 6, extendPacket2 0x679⟩,
      ⟨1, 2, extendPacket2 0x780⟩,
      ⟨1, 3, extendPacket2 0x138a⟩,
      ⟨1, 5, extendPacket2 0x19aa⟩,
      ⟨1, 6, extendPacket2 0x62b⟩,
      ⟨2, 3, extendPacket2 0x3480⟩,
      ⟨2, 4, extendPacket2 0x1ab⟩,
      ⟨2, 5, extendPacket2 0x62b⟩,
      ⟨3, 6, extendPacket2 0x138a⟩,
      ⟨5, 6, extendPacket2 0xc0b⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x15, extendPacket2 0x2a, extendPacket2 0x2828⟩,
      ⟨extendPacket2 0x4, extendPacket2 0x32, extendPacket2 0x78⟩,
      ⟨extendPacket2 0x19, extendPacket2 0x5c, extendPacket2 0x2850⟩], [
      ⟨0, 1, extendPacket2 0x2121⟩,
      ⟨0, 2, extendPacket2 0x2121⟩,
      ⟨0, 3, extendPacket2 0x3300⟩,
      ⟨0, 4, extendPacket2 0x2121⟩,
      ⟨0, 5, extendPacket2 0x7f80⟩,
      ⟨0, 6, extendPacket2 0x2c81⟩,
      ⟨1, 3, extendPacket2 0x138a⟩,
      ⟨1, 4, extendPacket2 0x1f9⟩,
      ⟨1, 5, extendPacket2 0x1801⟩,
      ⟨2, 3, extendPacket2 0x270a⟩,
      ⟨2, 4, extendPacket2 0x52⟩,
      ⟨2, 5, extendPacket2 0xc0b⟩,
      ⟨3, 4, extendPacket2 0x52⟩,
      ⟨3, 5, extendPacket2 0x4120⟩,
      ⟨4, 5, extendPacket2 0xa72⟩,
      ⟨4, 6, extendPacket2 0x52⟩,
      ⟨5, 6, extendPacket2 0xc0b⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x2a, extendPacket2 0x35, extendPacket2 0x924⟩,
      ⟨extendPacket2 0x1b, extendPacket2 0x3d, extendPacket2 0x483⟩,
      ⟨extendPacket2 0x26, extendPacket2 0x43, extendPacket2 0xa0a⟩,
      ⟨extendPacket2 0x60, extendPacket2 0x70, extendPacket2 0x330⟩,
      ⟨extendPacket2 0xc, extendPacket2 0x76, extendPacket2 0x198⟩,
      ⟨extendPacket2 0xd7, extendPacket2 0xb, extendPacket2 0x505⟩], [
      ⟨0, 1, extendPacket2 0x1ff⟩,
      ⟨0, 2, extendPacket2 0x1ff⟩,
      ⟨0, 3, extendPacket2 0x6⟩,
      ⟨0, 4, extendPacket2 0x6⟩,
      ⟨0, 5, extendPacket2 0x46a6⟩,
      ⟨0, 6, extendPacket2 0x62b⟩,
      ⟨1, 2, extendPacket2 0x1ab⟩,
      ⟨1, 3, extendPacket2 0x2121⟩,
      ⟨1, 4, extendPacket2 0x1f9⟩,
      ⟨1, 5, extendPacket2 0xb8b⟩,
      ⟨1, 6, extendPacket2 0x780⟩,
      ⟨2, 3, extendPacket2 0x26a1⟩,
      ⟨2, 4, extendPacket2 0x52⟩,
      ⟨2, 5, extendPacket2 0xa20⟩,
      ⟨2, 6, extendPacket2 0x1ab⟩,
      ⟨3, 4, extendPacket2 0x1ab⟩,
      ⟨3, 5, extendPacket2 0x408b⟩,
      ⟨4, 5, extendPacket2 0xb8b⟩,
      ⟨4, 6, extendPacket2 0x62b⟩,
      ⟨5, 6, extendPacket2 0xa20⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_958
