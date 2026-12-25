import Levine.ChartWalshData.SignedPivot4_3328Parts.Part034

namespace Levine.ChartWalshPrice.SignedPivot4_3328

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 0 0

def packet5 : Section.Packet :=
  ⟨0, masks 8 0 [], 8, ![
    ⟨extendPacket5 0xb1, extendPacket5 0x3d01⟩,
    ⟨extendPacket5 0x62, extendPacket5 0x6002⟩,
    ⟨extendPacket5 0x74, extendPacket5 0x7e08⟩,
    ⟨extendPacket5 0x8, extendPacket5 0x7f80⟩,
    ⟨extendPacket5 0x40, extendPacket5 0x604⟩,
    ⟨extendPacket5 0x80, extendPacket5 0x6820⟩,
    ⟨extendPacket5 0x50, extendPacket5 0x610⟩,
    ⟨extendPacket5 0xa0, extendPacket5 0x6840⟩], [
    ⟨16, [
      ⟨extendPacket5 0x1e, extendPacket5 0xe, extendPacket5 0x208a⟩,
      ⟨extendPacket5 0x22, extendPacket5 0x12, extendPacket5 0x6006⟩,
      ⟨extendPacket5 0x56, extendPacket5 0x16, extendPacket5 0x1806⟩,
      ⟨extendPacket5 0x1b, extendPacket5 0x3b, extendPacket5 0x483⟩,
      ⟨extendPacket5 0x24, extendPacket5 0x44, extendPacket5 0x1818⟩,
      ⟨extendPacket5 0xe9, extendPacket5 0x49, extendPacket5 0x4411⟩], [
      ⟨0, 1, extendPacket5 0x5063⟩,
      ⟨0, 2, extendPacket5 0x6600⟩,
      ⟨0, 3, extendPacket5 0x29c⟩,
      ⟨0, 4, extendPacket5 0x31e3⟩,
      ⟨0, 5, extendPacket5 0x651d⟩,
      ⟨0, 6, extendPacket5 0x3d97⟩,
      ⟨1, 2, extendPacket5 0x49d⟩,
      ⟨1, 3, extendPacket5 0x6001⟩,
      ⟨1, 4, extendPacket5 0x40ea⟩,
      ⟨1, 5, extendPacket5 0x2802⟩,
      ⟨1, 6, extendPacket5 0x6001⟩,
      ⟨2, 3, extendPacket5 0x29c⟩,
      ⟨2, 4, extendPacket5 0xc74⟩,
      ⟨2, 6, extendPacket5 0x29c⟩,
      ⟨3, 4, extendPacket5 0x181⟩,
      ⟨3, 5, extendPacket5 0x181⟩,
      ⟨3, 6, extendPacket5 0x31d⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xc8, extendPacket5 0x38, extendPacket5 0x10a4⟩,
      ⟨extendPacket5 0x72, extendPacket5 0x52, extendPacket5 0x6006⟩,
      ⟨extendPacket5 0x18, extendPacket5 0x58, extendPacket5 0x6180⟩,
      ⟨extendPacket5 0x6c, extendPacket5 0x5c, extendPacket5 0x198⟩,
      ⟨extendPacket5 0xe, extendPacket5 0x5e, extendPacket5 0x208a⟩,
      ⟨extendPacket5 0x3, extendPacket5 0x63, extendPacket5 0x3030⟩], [
      ⟨0, 1, extendPacket5 0x1860⟩,
      ⟨0, 2, extendPacket5 0x45f6⟩,
      ⟨0, 3, extendPacket5 0x1860⟩,
      ⟨0, 4, extendPacket5 0x390a⟩,
      ⟨0, 5, extendPacket5 0x68e8⟩,
      ⟨0, 6, extendPacket5 0x1414⟩,
      ⟨1, 2, extendPacket5 0x20eb⟩,
      ⟨1, 3, extendPacket5 0x40ea⟩,
      ⟨1, 4, extendPacket5 0x29c⟩,
      ⟨1, 5, extendPacket5 0x8e9⟩,
      ⟨1, 6, extendPacket5 0x29c⟩,
      ⟨2, 6, extendPacket5 0xc74⟩,
      ⟨3, 4, extendPacket5 0x31d⟩,
      ⟨3, 5, extendPacket5 0x8e9⟩,
      ⟨3, 6, extendPacket5 0x29c⟩,
      ⟨4, 5, extendPacket5 0xa75⟩,
      ⟨4, 6, extendPacket5 0x29c⟩,
      ⟨5, 6, extendPacket5 0xa75⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0xc5, extendPacket5 0x5, extendPacket5 0x4209⟩,
      ⟨extendPacket5 0x16, extendPacket5 0x6, extendPacket5 0xa0a⟩,
      ⟨extendPacket5 0x8, extendPacket5 0x8, extendPacket5 0x4c80⟩,
      ⟨extendPacket5 0x2f, extendPacket5 0x2f, extendPacket5 0x483⟩], [
      ⟨0, 1, extendPacket5 0x4477⟩,
      ⟨0, 2, extendPacket5 0x6f68⟩,
      ⟨0, 3, extendPacket5 0x8e9⟩,
      ⟨0, 5, extendPacket5 0x651d⟩,
      ⟨1, 2, extendPacket5 0x629d⟩,
      ⟨1, 3, extendPacket5 0x40ea⟩,
      ⟨1, 5, extendPacket5 0x2802⟩,
      ⟨2, 3, extendPacket5 0x181⟩,
      ⟨3, 5, extendPacket5 0x181⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2a, extendPacket5 0x1a, extendPacket5 0x1806⟩,
      ⟨extendPacket5 0x46, extendPacket5 0x46, extendPacket5 0x1818⟩,
      ⟨extendPacket5 0x6, extendPacket5 0x56, extendPacket5 0x1e⟩], [
      ⟨0, 1, extendPacket5 0x51c⟩,
      ⟨0, 2, extendPacket5 0x3c16⟩,
      ⟨0, 3, extendPacket5 0x3c16⟩,
      ⟨0, 4, extendPacket5 0x1fe0⟩,
      ⟨0, 6, extendPacket5 0x3e8a⟩,
      ⟨1, 2, extendPacket5 0x2476⟩,
      ⟨1, 3, extendPacket5 0x216a⟩,
      ⟨1, 6, extendPacket5 0x20eb⟩,
      ⟨2, 3, extendPacket5 0x601⟩,
      ⟨2, 4, extendPacket5 0x49d⟩,
      ⟨2, 6, extendPacket5 0x601⟩,
      ⟨3, 4, extendPacket5 0x31d⟩,
      ⟨4, 6, extendPacket5 0x29c⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x2c, extendPacket5 0x4c, extendPacket5 0x198⟩,
      ⟨extendPacket5 0x15, extendPacket5 0x65, extendPacket5 0x528⟩,
      ⟨extendPacket5 0xb, extendPacket5 0x6b, extendPacket5 0x4b0⟩], [
      ⟨0, 1, extendPacket5 0x968⟩,
      ⟨0, 2, extendPacket5 0xee8⟩,
      ⟨0, 3, extendPacket5 0xbf4⟩,
      ⟨0, 5, extendPacket5 0x51c⟩,
      ⟨0, 6, extendPacket5 0xc74⟩,
      ⟨1, 2, extendPacket5 0x601⟩,
      ⟨1, 3, extendPacket5 0x181⟩,
      ⟨1, 5, extendPacket5 0x8e9⟩,
      ⟨1, 6, extendPacket5 0x29c⟩,
      ⟨2, 3, extendPacket5 0x49d⟩,
      ⟨2, 5, extendPacket5 0xee8⟩,
      ⟨2, 6, extendPacket5 0xc74⟩,
      ⟨3, 5, extendPacket5 0x8e9⟩,
      ⟨5, 6, extendPacket5 0x29c⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1d, extendPacket5 0x6d, extendPacket5 0x5280⟩,
      ⟨extendPacket5 0x21, extendPacket5 0x71, extendPacket5 0x5005⟩,
      ⟨extendPacket5 0x29, extendPacket5 0x79, extendPacket5 0x285⟩], [
      ⟨0, 2, extendPacket5 0x37e2⟩,
      ⟨0, 3, extendPacket5 0x3663⟩,
      ⟨0, 4, extendPacket5 0x3062⟩,
      ⟨1, 2, extendPacket5 0x6001⟩,
      ⟨1, 3, extendPacket5 0x6001⟩,
      ⟨1, 4, extendPacket5 0x6001⟩,
      ⟨2, 3, extendPacket5 0x780⟩,
      ⟨3, 4, extendPacket5 0x29c⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x27, extendPacket5 0x27, extendPacket5 0x303⟩,
      ⟨extendPacket5 0x13, extendPacket5 0x33, extendPacket5 0x303⟩], [
      ⟨0, 1, extendPacket5 0x649c⟩,
      ⟨0, 2, extendPacket5 0x6781⟩,
      ⟨0, 4, extendPacket5 0x276b⟩,
      ⟨1, 2, extendPacket5 0x2476⟩,
      ⟨1, 4, extendPacket5 0x20eb⟩,
      ⟨2, 4, extendPacket5 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x5, extendPacket5 0x35, extendPacket5 0x2d⟩,
      ⟨extendPacket5 0xd, extendPacket5 0x3d, extendPacket5 0x2d⟩], [
      ⟨0, 2, extendPacket5 0x45f6⟩,
      ⟨0, 3, extendPacket5 0xa75⟩,
      ⟨0, 4, extendPacket5 0x780⟩,
      ⟨0, 5, extendPacket5 0x4982⟩,
      ⟨2, 3, extendPacket5 0x31d⟩,
      ⟨2, 4, extendPacket5 0x601⟩,
      ⟨3, 4, extendPacket5 0x31d⟩,
      ⟨3, 5, extendPacket5 0x968⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3328
