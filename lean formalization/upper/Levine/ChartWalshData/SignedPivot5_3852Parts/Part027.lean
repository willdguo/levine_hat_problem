import Levine.ChartWalshData.SignedPivot5_3852Parts.Part026

namespace Levine.ChartWalshPrice.SignedPivot5_3852

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 9 0 0

def packet3 : Section.Packet :=
  ⟨0, masks 9 0 [0x101], 8, ![
    ⟨extendPacket3 0x62, extendPacket3 0x6022⟩,
    ⟨extendPacket3 0xb4, extendPacket3 0x6028⟩,
    ⟨extendPacket3 0xc8, extendPacket3 0x6180⟩,
    ⟨extendPacket3 0x20, extendPacket3 0x44⟩,
    ⟨extendPacket3 0x30, extendPacket3 0x50⟩,
    ⟨extendPacket3 0x40, extendPacket3 0x600⟩,
    ⟨extendPacket3 0x80, extendPacket3 0x1800⟩,
    ⟨extendPacket3 0x131, extendPacket3 0x3501⟩], [
    ⟨16, [
      ⟨extendPacket3 0x42, extendPacket3 0x9, extendPacket3 0x6006⟩,
      ⟨extendPacket3 0x3e, extendPacket3 0xf, extendPacket3 0x210c⟩,
      ⟨extendPacket3 0x84, extendPacket3 0x12, extendPacket3 0x6018⟩,
      ⟨extendPacket3 0x2e, extendPacket3 0x17, extendPacket3 0x4092⟩,
      ⟨extendPacket3 0x88, extendPacket3 0x24, extendPacket3 0x780⟩,
      ⟨extendPacket3 0x2, extendPacket3 0x29, extendPacket3 0x2424⟩,
      ⟨extendPacket3 0xd4, extendPacket3 0x2a, extendPacket3 0x4224⟩], [
      ⟨0, 1, extendPacket3 0x602b⟩,
      ⟨0, 2, extendPacket3 0x408a⟩,
      ⟨0, 3, extendPacket3 0x7e⟩,
      ⟨0, 4, extendPacket3 0x7e⟩,
      ⟨0, 5, extendPacket3 0x6001⟩,
      ⟨0, 7, extendPacket3 0x780⟩,
      ⟨1, 2, extendPacket3 0x208b⟩,
      ⟨1, 3, extendPacket3 0x2a⟩,
      ⟨1, 4, extendPacket3 0x2a⟩,
      ⟨1, 5, extendPacket3 0x601⟩,
      ⟨1, 7, extendPacket3 0x780⟩,
      ⟨2, 3, extendPacket3 0x215e⟩,
      ⟨2, 4, extendPacket3 0x20df⟩,
      ⟨2, 5, extendPacket3 0x780⟩,
      ⟨3, 5, extendPacket3 0x601⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xc8, extendPacket3 0x4, extendPacket3 0x6180⟩,
      ⟨extendPacket3 0xc6, extendPacket3 0x1b, extendPacket3 0x1e⟩,
      ⟨extendPacket3 0x48, extendPacket3 0x44, extendPacket3 0x1980⟩,
      ⟨extendPacket3 0x14, extendPacket3 0x4a, extendPacket3 0x6060⟩,
      ⟨extendPacket3 0xa, extendPacket3 0x4d, extendPacket3 0x1e0⟩,
      ⟨extendPacket3 0x24, extendPacket3 0x5a, extendPacket3 0x1818⟩,
      ⟨extendPacket3 0x3a, extendPacket3 0x5d, extendPacket3 0x186⟩], [
      ⟨0, 1, extendPacket3 0x602b⟩,
      ⟨0, 2, extendPacket3 0x602b⟩,
      ⟨0, 3, extendPacket3 0x6001⟩,
      ⟨0, 4, extendPacket3 0x54⟩,
      ⟨0, 6, extendPacket3 0x602b⟩,
      ⟨1, 3, extendPacket3 0x54⟩,
      ⟨1, 6, extendPacket3 0x182b⟩,
      ⟨2, 3, extendPacket3 0x54⟩,
      ⟨2, 4, extendPacket3 0x181⟩,
      ⟨2, 6, extendPacket3 0x1980⟩,
      ⟨3, 6, extendPacket3 0x1855⟩,
      ⟨4, 6, extendPacket3 0x1855⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x8a, extendPacket3 0xd, extendPacket3 0x66⟩,
      ⟨extendPacket3 0x4c, extendPacket3 0x16, extendPacket3 0x78⟩,
      ⟨extendPacket3 0xd8, extendPacket3 0x1c, extendPacket3 0x2094⟩,
      ⟨extendPacket3 0x1c, extendPacket3 0x2e, extendPacket3 0x2a8⟩,
      ⟨extendPacket3 0x12, extendPacket3 0x31, extendPacket3 0x2222⟩], [
      ⟨0, 2, extendPacket3 0x2a⟩,
      ⟨0, 3, extendPacket3 0x7e⟩,
      ⟨0, 4, extendPacket3 0x2a⟩,
      ⟨0, 5, extendPacket3 0x62b⟩,
      ⟨0, 7, extendPacket3 0x6600⟩,
      ⟨1, 2, extendPacket3 0x181⟩,
      ⟨1, 3, extendPacket3 0x2a⟩,
      ⟨1, 4, extendPacket3 0x7e⟩,
      ⟨1, 5, extendPacket3 0x62b⟩,
      ⟨1, 7, extendPacket3 0x780⟩,
      ⟨2, 3, extendPacket3 0x210a⟩,
      ⟨2, 4, extendPacket3 0x181⟩,
      ⟨2, 5, extendPacket3 0x268a⟩,
      ⟨2, 7, extendPacket3 0x6600⟩,
      ⟨3, 4, extendPacket3 0x54⟩,
      ⟨3, 5, extendPacket3 0x601⟩,
      ⟨3, 7, extendPacket3 0x780⟩,
      ⟨4, 5, extendPacket3 0x601⟩,
      ⟨4, 7, extendPacket3 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xe, extendPacket3 0x1f, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0xda, extendPacket3 0x35, extendPacket3 0x2d0⟩,
      ⟨extendPacket3 0xc, extendPacket3 0x36, extendPacket3 0x78⟩,
      ⟨extendPacket3 0x32, extendPacket3 0x39, extendPacket3 0x2222⟩], [
      ⟨0, 1, extendPacket3 0x2a⟩,
      ⟨0, 2, extendPacket3 0x210a⟩,
      ⟨0, 4, extendPacket3 0x54⟩,
      ⟨0, 5, extendPacket3 0x2a⟩,
      ⟨0, 7, extendPacket3 0x6180⟩,
      ⟨1, 2, extendPacket3 0x20a1⟩,
      ⟨1, 3, extendPacket3 0x2a⟩,
      ⟨1, 4, extendPacket3 0x54⟩,
      ⟨1, 5, extendPacket3 0x2a⟩,
      ⟨2, 3, extendPacket3 0x181⟩,
      ⟨2, 5, extendPacket3 0x268a⟩,
      ⟨2, 7, extendPacket3 0x6600⟩,
      ⟨3, 5, extendPacket3 0x601⟩,
      ⟨3, 7, extendPacket3 0x780⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x86, extendPacket3 0x3b, extendPacket3 0x1e⟩,
      ⟨extendPacket3 0xdc, extendPacket3 0x4e, extendPacket3 0x8c4⟩,
      ⟨extendPacket3 0xd2, extendPacket3 0x51, extendPacket3 0x2850⟩,
      ⟨extendPacket3 0x8e, extendPacket3 0x5f, extendPacket3 0x208a⟩], [
      ⟨0, 2, extendPacket3 0x208b⟩,
      ⟨0, 3, extendPacket3 0x54⟩,
      ⟨0, 5, extendPacket3 0x2a⟩,
      ⟨0, 6, extendPacket3 0x182b⟩,
      ⟨0, 7, extendPacket3 0x7800⟩,
      ⟨1, 2, extendPacket3 0x210a⟩,
      ⟨1, 4, extendPacket3 0x54⟩,
      ⟨1, 5, extendPacket3 0x2a⟩,
      ⟨1, 6, extendPacket3 0x182b⟩,
      ⟨1, 7, extendPacket3 0x1980⟩,
      ⟨2, 3, extendPacket3 0x215e⟩,
      ⟨2, 4, extendPacket3 0x181⟩,
      ⟨2, 6, extendPacket3 0x1801⟩,
      ⟨2, 7, extendPacket3 0x7800⟩,
      ⟨3, 4, extendPacket3 0x54⟩,
      ⟨3, 5, extendPacket3 0x54⟩,
      ⟨3, 6, extendPacket3 0x1855⟩,
      ⟨3, 7, extendPacket3 0x1980⟩,
      ⟨4, 5, extendPacket3 0x54⟩,
      ⟨4, 6, extendPacket3 0x1855⟩,
      ⟨4, 7, extendPacket3 0x1980⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1e, extendPacket3 0x7, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0x22, extendPacket3 0x21, extendPacket3 0x2222⟩,
      ⟨extendPacket3 0x3c, extendPacket3 0x26, extendPacket3 0x2a8⟩], [
      ⟨0, 1, extendPacket3 0x2a⟩,
      ⟨0, 2, extendPacket3 0x208b⟩,
      ⟨0, 5, extendPacket3 0x62b⟩,
      ⟨0, 7, extendPacket3 0x6600⟩,
      ⟨1, 2, extendPacket3 0x2120⟩,
      ⟨1, 5, extendPacket3 0x62b⟩,
      ⟨1, 7, extendPacket3 0x780⟩,
      ⟨2, 5, extendPacket3 0x268a⟩,
      ⟨2, 7, extendPacket3 0x6600⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x4e, extendPacket3 0x3f, extendPacket3 0x208a⟩,
      ⟨extendPacket3 0x34, extendPacket3 0x42, extendPacket3 0x2828⟩,
      ⟨extendPacket3 0x2a, extendPacket3 0x45, extendPacket3 0x8a2⟩], [
      ⟨0, 1, extendPacket3 0x2a⟩,
      ⟨0, 3, extendPacket3 0x2a⟩,
      ⟨0, 4, extendPacket3 0x2a⟩,
      ⟨0, 5, extendPacket3 0x2a⟩,
      ⟨0, 6, extendPacket3 0x182b⟩,
      ⟨0, 7, extendPacket3 0x7800⟩,
      ⟨1, 2, extendPacket3 0x1ab⟩,
      ⟨1, 3, extendPacket3 0x2a⟩,
      ⟨1, 4, extendPacket3 0x2a⟩,
      ⟨1, 5, extendPacket3 0x2a⟩,
      ⟨1, 6, extendPacket3 0x182b⟩,
      ⟨1, 7, extendPacket3 0x1980⟩,
      ⟨2, 3, extendPacket3 0x208b⟩,
      ⟨2, 4, extendPacket3 0x208b⟩,
      ⟨2, 5, extendPacket3 0x208b⟩,
      ⟨2, 6, extendPacket3 0x388a⟩,
      ⟨2, 7, extendPacket3 0x7800⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3852
