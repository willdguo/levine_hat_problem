import Levine.ChartWalshData.SignedPivot3_669Parts.Part031

namespace Levine.ChartWalshPrice.SignedPivot3_669

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 0 0

def packet4 : Section.Packet :=
  ⟨0, masks 7 0 [0x17], 6, ![
    ⟨extendPacket4 0x11, extendPacket4 0x5541⟩,
    ⟨extendPacket4 0x72, extendPacket4 0x7112⟩,
    ⟨extendPacket4 0x48, extendPacket4 0x6980⟩,
    ⟨extendPacket4 0x34, extendPacket4 0x790c⟩,
    ⟨extendPacket4 0x20, extendPacket4 0x160⟩,
    ⟨extendPacket4 0x40, extendPacket4 0x1600⟩], [
    ⟨16, [
      ⟨extendPacket4 0x11, extendPacket4 0x1, extendPacket4 0x5500⟩,
      ⟨extendPacket4 0x48, extendPacket4 0x4, extendPacket4 0x6180⟩,
      ⟨extendPacket4 0x46, extendPacket4 0xa, extendPacket4 0x1e⟩,
      ⟨extendPacket4 0xe, extendPacket4 0xe, extendPacket4 0x210c⟩,
      ⟨extendPacket4 0x1f, extendPacket4 0xf, extendPacket4 0x483⟩,
      ⟨extendPacket4 0x1a, extendPacket4 0x16, extendPacket4 0x1122⟩,
      ⟨extendPacket4 0xb, extendPacket4 0x17, extendPacket4 0x33⟩], [
      ⟨0, 1, extendPacket4 0x1414⟩,
      ⟨0, 2, extendPacket4 0x4686⟩,
      ⟨0, 3, extendPacket4 0x601⟩,
      ⟨0, 4, extendPacket4 0x1a7⟩,
      ⟨1, 2, extendPacket4 0x896⟩,
      ⟨1, 3, extendPacket4 0x2810⟩,
      ⟨1, 4, extendPacket4 0x1215⟩,
      ⟨2, 3, extendPacket4 0x13ac⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x51, extendPacket4 0x21, extendPacket4 0x4141⟩,
      ⟨extendPacket4 0x8, extendPacket4 0x24, extendPacket4 0x4b00⟩,
      ⟨extendPacket4 0x19, extendPacket4 0x25, extendPacket4 0xa41⟩], [
      ⟨0, 1, extendPacket4 0x3480⟩,
      ⟨0, 2, extendPacket4 0x6943⟩,
      ⟨0, 5, extendPacket4 0x13a0⟩,
      ⟨1, 5, extendPacket4 0x15a1⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x14, extendPacket4 0x18, extendPacket4 0x2828⟩,
      ⟨extendPacket4 0x5, extendPacket4 0x19, extendPacket4 0x2828⟩], [
      ⟨0, 1, extendPacket4 0x2140⟩,
      ⟨0, 3, extendPacket4 0x888⟩,
      ⟨0, 4, extendPacket4 0x13a0⟩,
      ⟨1, 4, extendPacket4 0x13c1⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x6, extendPacket4 0x2a, extendPacket4 0xa0a⟩,
      ⟨extendPacket4 0x17, extendPacket4 0x2b, extendPacket4 0xa0a⟩], [
      ⟨0, 1, extendPacket4 0x1406⟩,
      ⟨0, 3, extendPacket4 0x888⟩,
      ⟨0, 5, extendPacket4 0x13a0⟩,
      ⟨1, 5, extendPacket4 0x15a1⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x12, extendPacket4 0x32, extendPacket4 0x2442⟩,
      ⟨extendPacket4 0x3, extendPacket4 0x33, extendPacket4 0x303⟩,
      ⟨extendPacket4 0x1c, extendPacket4 0x3c, extendPacket4 0x780⟩,
      ⟨extendPacket4 0x59, extendPacket4 0x5, extendPacket4 0x20c1⟩], [
      ⟨0, 1, extendPacket4 0x1467⟩,
      ⟨0, 2, extendPacket4 0x3281⟩,
      ⟨0, 4, extendPacket4 0x13c1⟩,
      ⟨0, 5, extendPacket4 0x13c1⟩,
      ⟨1, 2, extendPacket4 0x2121⟩,
      ⟨1, 4, extendPacket4 0x3281⟩,
      ⟨1, 5, extendPacket4 0x3281⟩,
      ⟨2, 3, extendPacket4 0x13a0⟩,
      ⟨2, 4, extendPacket4 0x1c6⟩,
      ⟨2, 5, extendPacket4 0x7a6⟩,
      ⟨3, 5, extendPacket4 0x601⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0xd, extendPacket4 0x3d, extendPacket4 0x408c⟩,
      ⟨extendPacket4 0x2b, extendPacket4 0x7, extendPacket4 0x4c80⟩,
      ⟨extendPacket4 0x25, extendPacket4 0x9, extendPacket4 0xc0c⟩], [
      ⟨0, 1, extendPacket4 0x4740⟩,
      ⟨0, 2, extendPacket4 0x1d44⟩,
      ⟨0, 3, extendPacket4 0x4e02⟩,
      ⟨0, 4, extendPacket4 0x5280⟩,
      ⟨0, 5, extendPacket4 0x4120⟩,
      ⟨1, 2, extendPacket4 0x884⟩,
      ⟨1, 4, extendPacket4 0x13c1⟩,
      ⟨2, 3, extendPacket4 0x1a8f⟩,
      ⟨2, 4, extendPacket4 0x1c6⟩,
      ⟨2, 5, extendPacket4 0x1a7⟩,
      ⟨3, 4, extendPacket4 0xc⟩,
      ⟨3, 5, extendPacket4 0xc⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_669
