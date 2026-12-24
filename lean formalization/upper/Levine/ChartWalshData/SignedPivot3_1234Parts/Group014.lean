import Levine.ChartWalshData.SignedPivot3_1234Parts.Group013


namespace Levine.ChartWalshPrice.SignedPivot3_1234

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 7 0 0

def packet1 : Section.Packet :=
  ⟨0, masks 7 0 [0x75], 6, ![
    ⟨extendPacket1 0x52, extendPacket1 0x6022⟩,
    ⟨extendPacket1 0x11, extendPacket1 0x5501⟩,
    ⟨extendPacket1 0x8, extendPacket1 0x7f80⟩,
    ⟨extendPacket1 0x50, extendPacket1 0x644⟩,
    ⟨extendPacket1 0x30, extendPacket1 0x170⟩,
    ⟨extendPacket1 0x44, extendPacket1 0x7e68⟩], [
    ⟨16, [
      ⟨extendPacket1 0x7, extendPacket1 0x23, extendPacket1 0x4b⟩,
      ⟨extendPacket1 0xf, extendPacket1 0x27, extendPacket1 0x4b⟩], [
      ⟨0, 2, extendPacket1 0x3a⟩,
      ⟨1, 2, extendPacket1 0x601⟩,
      ⟨1, 3, extendPacket1 0x790⟩,
      ⟨2, 3, extendPacket1 0x540⟩,
      ⟨2, 5, extendPacket1 0x3a⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x5, extendPacket1 0x2a, extendPacket1 0x2d⟩,
      ⟨extendPacket1 0xd, extendPacket1 0x2e, extendPacket1 0x2d⟩], [
      ⟨1, 2, extendPacket1 0x601⟩,
      ⟨1, 3, extendPacket1 0x790⟩,
      ⟨2, 3, extendPacket1 0x51c⟩,
      ⟨2, 5, extendPacket1 0x3a⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x5a, extendPacket1 0x5, extendPacket1 0x1980⟩,
      ⟨extendPacket1 0x60, extendPacket1 0x18, extendPacket1 0x330⟩,
      ⟨extendPacket1 0x68, extendPacket1 0x1c, extendPacket1 0x7800⟩,
      ⟨extendPacket1 0x2b, extendPacket1 0x1f, extendPacket1 0x4092⟩,
      ⟨extendPacket1 0x44, extendPacket1 0x20, extendPacket1 0x2828⟩,
      ⟨extendPacket1 0x16, extendPacket1 0x21, extendPacket1 0xa0a⟩], [
      ⟨0, 1, extendPacket1 0x5002⟩,
      ⟨0, 2, extendPacket1 0x6326⟩,
      ⟨0, 3, extendPacket1 0x603b⟩,
      ⟨0, 4, extendPacket1 0x603b⟩,
      ⟨0, 5, extendPacket1 0x603b⟩,
      ⟨1, 2, extendPacket1 0x468a⟩,
      ⟨1, 3, extendPacket1 0x5792⟩,
      ⟨1, 4, extendPacket1 0x5038⟩,
      ⟨1, 5, extendPacket1 0x4120⟩,
      ⟨2, 3, extendPacket1 0xe89⟩,
      ⟨2, 4, extendPacket1 0xb95⟩,
      ⟨2, 5, extendPacket1 0x327⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0xa, extendPacket1 0xd, extendPacket1 0x186⟩,
      ⟨extendPacket1 0x49, extendPacket1 0xe, extendPacket1 0x2805⟩,
      ⟨extendPacket1 0x1b, extendPacket1 0xf, extendPacket1 0x4c80⟩,
      ⟨extendPacket1 0x62, extendPacket1 0x11, extendPacket1 0x2112⟩,
      ⟨extendPacket1 0x21, extendPacket1 0x12, extendPacket1 0x4411⟩], [
      ⟨0, 1, extendPacket1 0x648c⟩,
      ⟨0, 2, extendPacket1 0x2802⟩,
      ⟨0, 3, extendPacket1 0x20d6⟩,
      ⟨0, 4, extendPacket1 0x20d6⟩,
      ⟨1, 2, extendPacket1 0x4597⟩,
      ⟨1, 3, extendPacket1 0x4597⟩,
      ⟨1, 4, extendPacket1 0x4597⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x11, extendPacket1 0x2, extendPacket1 0x5500⟩,
      ⟨extendPacket1 0x2, extendPacket1 0x9, extendPacket1 0x606⟩,
      ⟨extendPacket1 0x41, extendPacket1 0xa, extendPacket1 0x5005⟩,
      ⟨extendPacket1 0x13, extendPacket1 0xb, extendPacket1 0x303⟩], [
      ⟨0, 1, extendPacket1 0x2407⟩,
      ⟨0, 2, extendPacket1 0x31d⟩,
      ⟨0, 3, extendPacket1 0x28c⟩,
      ⟨1, 2, extendPacket1 0x2206⟩,
      ⟨1, 3, extendPacket1 0x551e⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x19, extendPacket1 0x6, extendPacket1 0x2a80⟩,
      ⟨extendPacket1 0x73, extendPacket1 0x13, extendPacket1 0x1441⟩,
      ⟨extendPacket1 0x6a, extendPacket1 0x15, extendPacket1 0x1e00⟩,
      ⟨extendPacket1 0x29, extendPacket1 0x16, extendPacket1 0x20c1⟩], [
      ⟨0, 1, extendPacket1 0x40b1⟩,
      ⟨0, 2, extendPacket1 0x4839⟩,
      ⟨0, 3, extendPacket1 0x2d0⟩,
      ⟨0, 4, extendPacket1 0x6001⟩,
      ⟨1, 2, extendPacket1 0x591b⟩,
      ⟨1, 3, extendPacket1 0x790⟩,
      ⟨1, 4, extendPacket1 0x4120⟩,
      ⟨2, 3, extendPacket1 0x540⟩,
      ⟨2, 4, extendPacket1 0xbaf⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x46, extendPacket1 0x29, extendPacket1 0x1806⟩,
      ⟨extendPacket1 0x32, extendPacket1 0x19, extendPacket1 0x6006⟩,
      ⟨extendPacket1 0x71, extendPacket1 0x1a, extendPacket1 0x5005⟩,
      ⟨extendPacket1 0x79, extendPacket1 0x1e, extendPacket1 0x2805⟩], [
      ⟨0, 1, extendPacket1 0x7088⟩,
      ⟨0, 2, extendPacket1 0x6a05⟩,
      ⟨0, 3, extendPacket1 0x4261⟩,
      ⟨0, 4, extendPacket1 0x408b⟩,
      ⟨0, 5, extendPacket1 0x40d7⟩,
      ⟨1, 2, extendPacket1 0x4803⟩,
      ⟨1, 3, extendPacket1 0x411a⟩,
      ⟨1, 4, extendPacket1 0x5002⟩,
      ⟨1, 5, extendPacket1 0x5002⟩,
      ⟨2, 3, extendPacket1 0x31d⟩,
      ⟨2, 4, extendPacket1 0xa04⟩,
      ⟨2, 5, extendPacket1 0xa04⟩,
      ⟨3, 4, extendPacket1 0x28c⟩,
      ⟨3, 5, extendPacket1 0x2b6⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x8, extendPacket1 0x4, extendPacket1 0x7800⟩,
      ⟨extendPacket1 0x43, extendPacket1 0x3, extendPacket1 0x3003⟩,
      ⟨extendPacket1 0x4b, extendPacket1 0x7, extendPacket1 0x4803⟩], [
      ⟨0, 1, extendPacket1 0x7088⟩,
      ⟨0, 2, extendPacket1 0x2802⟩,
      ⟨1, 2, extendPacket1 0x1801⟩]⟩,
    ⟨8, [
      ⟨extendPacket1 0x38, extendPacket1 0x14, extendPacket1 0x7800⟩,
      ⟨extendPacket1 0x7b, extendPacket1 0x17, extendPacket1 0x4803⟩,
      ⟨extendPacket1 0x23, extendPacket1 0x1b, extendPacket1 0x3003⟩], [
      ⟨0, 1, extendPacket1 0x7088⟩,
      ⟨0, 2, extendPacket1 0x2802⟩,
      ⟨0, 3, extendPacket1 0x208a⟩,
      ⟨1, 2, extendPacket1 0x1801⟩,
      ⟨1, 3, extendPacket1 0x1089⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1234
