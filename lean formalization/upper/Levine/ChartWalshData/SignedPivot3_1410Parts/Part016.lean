import Levine.ChartWalshData.SignedPivot3_1410Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot3_1410

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 1410 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 7 2 [0x11001100240071, 0x7e007e0078001e], 5, ![
    ⟨extendPacket0 0x22002200190052, extendPacket0 0x654665462a816322⟩,
    ⟨extendPacket0 0x6c006c0052006c, extendPacket0 0x1c801c8632201c8⟩,
    ⟨extendPacket0 0x19001900500019, extendPacket0 0x2a812a8105442a81⟩,
    ⟨extendPacket0 0x28002800640058, extendPacket0 0x7ca07ca07e487ac4⟩,
    ⟨extendPacket0 0x48004800480060, extendPacket0 0x7a907a907a900630⟩], [
    ⟨16, [
      ⟨extendPacket0 0xa000a0002000a, extendPacket0 0x9000900060009, extendPacket0 0x1860186060601e0⟩,
      ⟨extendPacket0 0x600060003000c, extendPacket0 0x13001300130012, extendPacket0 0x1e001e030301e0⟩,
      ⟨extendPacket0 0xc000c0001000a, extendPacket0 0x1a001a00150009, extendPacket0 0x198019805050000⟩], [
      ⟨0, 1, extendPacket0 0x52e052e0a930174⟩,
      ⟨0, 2, extendPacket0 0x4680468061702a8⟩,
      ⟨0, 3, extendPacket0 0x6000600000138⟩,
      ⟨0, 4, extendPacket0 0x1ff01ff00000225⟩,
      ⟨1, 2, extendPacket0 0x2e202e205460000⟩,
      ⟨1, 3, extendPacket0 0x49b049b085500c1⟩,
      ⟨1, 4, extendPacket0 0x2e202e2028a0146⟩,
      ⟨2, 3, extendPacket0 0x68a068a00000000⟩,
      ⟨2, 4, extendPacket0 0x40c02a8⟩,
      ⟨3, 4, extendPacket0 0x211021100000000⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x22002200520041, extendPacket0 0x100010002000c, extendPacket0 0x2442244222225005⟩,
      ⟨extendPacket0 0x57005700640006, extendPacket0 0x700070008001b, extendPacket0 0xa0a0a0a78001806⟩,
      ⟨extendPacket0 0x2800280036003e, extendPacket0 0x80008000a0003, extendPacket0 0x4c804c8011224242⟩,
      ⟨extendPacket0 0x44004400340075, extendPacket0 0xa000a000c0006, extendPacket0 0x606060604b000a41⟩,
      ⟨extendPacket0 0x5d005d00520041, extendPacket0 0xe000e0002000c, extendPacket0 0x2a802a800000000⟩], [
      ⟨0, 1, extendPacket0 0x604b604b22004211⟩,
      ⟨0, 2, extendPacket0 0xa6a0a6a0a024a14⟩,
      ⟨0, 3, extendPacket0 0x241124112200504e⟩,
      ⟨0, 4, extendPacket0 0x10a⟩,
      ⟨1, 2, extendPacket0 0x8c208c241500217⟩,
      ⟨1, 3, extendPacket0 0x4a004a10761004⟩,
      ⟨1, 4, extendPacket0 0x187⟩,
      ⟨2, 3, extendPacket0 0xa200a200000184d⟩,
      ⟨2, 4, extendPacket0 0x888⟩,
      ⟨3, 4, extendPacket0 0x1004⟩]⟩,
    ⟨8, [
      ⟨extendPacket0 0x190019002c004b, extendPacket0 0x4000400180005, extendPacket0 0x2a802a8004c84803⟩,
      ⟨extendPacket0 0x4e004e001b0034, extendPacket0 0x300030007000a, extendPacket0 0x208a208a04837800⟩,
      ⟨extendPacket0 0x3b003b002f0013, extendPacket0 0x50005000b000d, extendPacket0 0x3030303004b3003⟩,
      ⟨extendPacket0 0x750075002c004b, extendPacket0 0x6000600180005, extendPacket0 0x909090900000000⟩], [
      ⟨0, 1, extendPacket0 0x10a010a0b046001⟩,
      ⟨0, 2, extendPacket0 0x229b229b059b6804⟩,
      ⟨0, 3, extendPacket0 0xdd5002⟩,
      ⟨0, 4, extendPacket0 0x28a0000⟩,
      ⟨1, 2, extendPacket0 0x28bb28bb065b0a12⟩,
      ⟨1, 3, extendPacket0 0x91f1213⟩,
      ⟨1, 4, extendPacket0 0x38c0000⟩,
      ⟨2, 3, extendPacket0 0x7111801⟩,
      ⟨2, 4, extendPacket0 0x50a0000⟩,
      ⟨3, 4, extendPacket0 0x4c0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1410
