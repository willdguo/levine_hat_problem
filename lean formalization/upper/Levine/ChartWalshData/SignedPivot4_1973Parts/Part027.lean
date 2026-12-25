import Levine.ChartWalshData.SignedPivot4_1973Parts.Part026

namespace Levine.ChartWalshPrice.SignedPivot4_1973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 1 0

def packet3 : Section.Packet :=
  ⟨1, masks 8 1 [0x3b00d8], 7, ![
    ⟨extendPacket3 0xd100d9, extendPacket3 0x12016d81⟩,
    ⟨extendPacket3 0xf400e2, extendPacket3 0x3f082102⟩,
    ⟨extendPacket3 0xe200fc, extendPacket3 0x21024088⟩,
    ⟨extendPacket3 0x800088, extendPacket3 0x47043884⟩,
    ⟨extendPacket3 0x980090, extendPacket3 0x38904710⟩,
    ⟨extendPacket3 0xa800a8, extendPacket3 0x38a038a0⟩,
    ⟨extendPacket3 0xc000c0, extendPacket3 0x47404740⟩], [
    ⟨16, [
      ⟨extendPacket3 0x510025, extendPacket3 0x90005, extendPacket3 0x55000909⟩,
      ⟨extendPacket3 0xec001e, extendPacket3 0x1a0006, extendPacket3 0x408c208a⟩,
      ⟨extendPacket3 0xe0049, extendPacket3 0x1e0011, extendPacket3 0x1862a80⟩,
      ⟨extendPacket3 0x5c0057, extendPacket3 0x220017, extendPacket3 0x5280303⟩,
      ⟨extendPacket3 0x4a0025, extendPacket3 0x240005, extendPacket3 0x11220000⟩], [
      ⟨0, 1, extendPacket3 0x17762027⟩,
      ⟨0, 2, extendPacket3 0x127429fc⟩,
      ⟨0, 3, extendPacket3 0x52300000⟩,
      ⟨0, 4, extendPacket3 0x12c428af⟩,
      ⟨0, 5, extendPacket3 0x12c40000⟩,
      ⟨1, 2, extendPacket3 0x30300ad⟩,
      ⟨1, 3, extendPacket3 0x470b0000⟩,
      ⟨1, 4, extendPacket3 0x138a0303⟩,
      ⟨1, 5, extendPacket3 0x7ff0000⟩,
      ⟨2, 3, extendPacket3 0x14e0000⟩,
      ⟨2, 4, extendPacket3 0x14e0303⟩,
      ⟨2, 5, extendPacket3 0x1fe0000⟩,
      ⟨3, 4, extendPacket3 0x410a0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x33004a, extendPacket3 0x50022, extendPacket3 0x30031980⟩,
      ⟨extendPacket3 0x160054, extendPacket3 0x60024, extendPacket3 0xa0a7800⟩,
      ⟨extendPacket3 0x4900dc, extendPacket3 0x11002c, extendPacket3 0x2a80408c⟩,
      ⟨extendPacket3 0x5f0005, extendPacket3 0x17002d, extendPacket3 0x1089210c⟩], [
      ⟨0, 1, extendPacket3 0xb3b29fc⟩,
      ⟨0, 2, extendPacket3 0x14e01fe⟩,
      ⟨0, 3, extendPacket3 0x40f4⟩,
      ⟨0, 4, extendPacket3 0x24d0000⟩,
      ⟨1, 2, extendPacket3 0x22770000⟩,
      ⟨1, 3, extendPacket3 0x3150⟩,
      ⟨1, 4, extendPacket3 0x388b0000⟩,
      ⟨2, 3, extendPacket3 0x1801⟩,
      ⟨2, 4, extendPacket3 0x8880000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x62006a, extendPacket3 0xc000a, extendPacket3 0x6061806⟩,
      ⟨extendPacket3 0x3d0023, extendPacket3 0x1b001b, extendPacket3 0x2851212⟩,
      ⟨extendPacket3 0x2b0006, extendPacket3 0x1d001e, extendPacket3 0x4830a14⟩], [
      ⟨0, 1, extendPacket3 0x1d03208a⟩,
      ⟨0, 2, extendPacket3 0x3030000⟩,
      ⟨0, 3, extendPacket3 0x12743150⟩,
      ⟨0, 4, extendPacket3 0x1a4c2a52⟩,
      ⟨1, 2, extendPacket3 0xa750000⟩,
      ⟨1, 3, extendPacket3 0x127421d9⟩,
      ⟨1, 4, extendPacket3 0x14c52027⟩,
      ⟨2, 3, extendPacket3 0x24d0825⟩,
      ⟨2, 4, extendPacket3 0x9c60250⟩,
      ⟨3, 4, extendPacket3 0x14e1024⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xdc003b, extendPacket3 0x2a0003, extendPacket3 0x408c0483⟩,
      ⟨extendPacket3 0xd004f, extendPacket3 0x2b000f, extendPacket3 0x2d0483⟩,
      ⟨extendPacket3 0x1b003b, extendPacket3 0x2d0003, extendPacket3 0x40a10000⟩], [
      ⟨0, 1, extendPacket3 0xb3b0000⟩,
      ⟨0, 2, extendPacket3 0x24d0d27⟩,
      ⟨0, 3, extendPacket3 0x537e455b⟩,
      ⟨0, 4, extendPacket3 0x8880000⟩,
      ⟨1, 2, extendPacket3 0x153⟩,
      ⟨1, 3, extendPacket3 0x52300153⟩,
      ⟨1, 5, extendPacket3 0xb00000⟩,
      ⟨2, 3, extendPacket3 0x420948d1⟩,
      ⟨2, 5, extendPacket3 0xb00000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x25006c, extendPacket3 0x30014, extendPacket3 0x9090780⟩,
      ⟨extendPacket3 0x470018, extendPacket3 0xf0018, extendPacket3 0x9090780⟩], [
      ⟨0, 2, extendPacket3 0x24d0c74⟩,
      ⟨0, 3, extendPacket3 0x10394408⟩,
      ⟨1, 2, extendPacket3 0x8380000⟩,
      ⟨1, 3, extendPacket3 0x383b0000⟩,
      ⟨2, 3, extendPacket3 0x233948d1⟩,
      ⟨2, 4, extendPacket3 0x303⟩,
      ⟨3, 4, extendPacket3 0x303⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x6c0051, extendPacket3 0x120009, extendPacket3 0x7805005⟩,
      ⟨extendPacket3 0x18003d, extendPacket3 0x18001d, extendPacket3 0x7805005⟩], [
      ⟨0, 1, extendPacket3 0x1b022588⟩,
      ⟨0, 2, extendPacket3 0x48d1⟩,
      ⟨0, 3, extendPacket3 0x133a6180⟩,
      ⟨0, 4, extendPacket3 0x1a4c612d⟩,
      ⟨1, 3, extendPacket3 0x1d0321d9⟩,
      ⟨1, 4, extendPacket3 0x12c42525⟩,
      ⟨2, 3, extendPacket3 0x58f5⟩,
      ⟨3, 4, extendPacket3 0x8881024⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x6f006f, extendPacket3 0x270027, extendPacket3 0x34800483⟩,
      ⟨extendPacket3 0x28001b, extendPacket3 0x28002b, extendPacket3 0x34800483⟩], [
      ⟨0, 1, extendPacket3 0x24760000⟩,
      ⟨0, 2, extendPacket3 0x12740d27⟩,
      ⟨0, 3, extendPacket3 0x455b⟩,
      ⟨0, 4, extendPacket3 0x12c40000⟩,
      ⟨1, 2, extendPacket3 0x2d000153⟩,
      ⟨1, 3, extendPacket3 0x1d030153⟩,
      ⟨1, 4, extendPacket3 0x12c40000⟩,
      ⟨2, 3, extendPacket3 0x233948d1⟩,
      ⟨2, 4, extendPacket3 0x8880000⟩,
      ⟨3, 4, extendPacket3 0x8880000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1973
