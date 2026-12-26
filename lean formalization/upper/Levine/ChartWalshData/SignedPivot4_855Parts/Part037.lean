import Levine.ChartWalshData.SignedPivot4_855Parts.Part036

namespace Levine.ChartWalshPrice.SignedPivot4_855

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 8 2 0

def packet5 : Section.Packet :=
  ⟨2, masks 8 2 [0x170017001200f2], 7, ![
    ⟨extendPacket5 0xf100f100e100f1, extendPacket5 0x3801380138053801⟩,
    ⟨extendPacket5 0xb200b2008400a4, extendPacket5 0xa020a0214481418⟩,
    ⟨extendPacket5 0xc800c800c800c8, extendPacket5 0x1280128012801280⟩,
    ⟨extendPacket5 0x94009400b200b2, extendPacket5 0x144c144c0a020a02⟩,
    ⟨extendPacket5 0x20002000200030, extendPacket5 0x50005000500054⟩,
    ⟨extendPacket5 0xa000a000a000a0, extendPacket5 0x6c606c606c606c60⟩,
    ⟨extendPacket5 0xc000c000c000c0, extendPacket5 0x6d006d006d006d00⟩], [
    ⟨16, [
      ⟨extendPacket5 0x43004300240009, extendPacket5 0x3000300220015, extendPacket5 0x3003300350280a41⟩,
      ⟨extendPacket5 0x390039000d0026, extendPacket5 0x500050027001a, extendPacket5 0x2a802a8010890a0a⟩,
      ⟨extendPacket5 0x2600260012001f, extendPacket5 0xa000a0028001f, extendPacket5 0x1e001e004422004b⟩,
      ⟨extendPacket5 0x1f001f001b0009, extendPacket5 0xf000f003d0015, extendPacket5 0x483048304830000⟩], [
      ⟨0, 1, extendPacket5 0x2a802a800c0b1089⟩,
      ⟨0, 2, extendPacket5 0x212121211b281b28⟩,
      ⟨0, 3, extendPacket5 0x15a115a1120b0923⟩,
      ⟨0, 4, extendPacket5 0x10890000⟩,
      ⟨1, 2, extendPacket5 0x282028207aa120b⟩,
      ⟨1, 3, extendPacket5 0x92309230ba11095⟩,
      ⟨1, 4, extendPacket5 0x15a10000⟩,
      ⟨1, 5, extendPacket5 0x41200947⟩,
      ⟨2, 3, extendPacket5 0x7d207d219aa120b⟩,
      ⟨2, 4, extendPacket5 0x2820000⟩,
      ⟨2, 5, extendPacket5 0x957095700000000⟩,
      ⟨3, 4, extendPacket5 0x2820078⟩,
      ⟨3, 5, extendPacket5 0x41200000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x190019004c006c, extendPacket5 0x15001500060006, extendPacket5 0x2a802a8004c80618⟩,
      ⟨extendPacket5 0xd000d001f0016, extendPacket5 0x2d002d000f000a, extendPacket5 0x5280528004c80618⟩,
      ⟨extendPacket5 0xc000c0004c006c, extendPacket5 0x40004000060006, extendPacket5 0x2d002d0000000000⟩,
      ⟨extendPacket5 0x310031004c006c, extendPacket5 0x41004100060006, extendPacket5 0x5500550000000000⟩], [
      ⟨0, 1, extendPacket5 0x1cfa0000⟩,
      ⟨0, 2, extendPacket5 0x2802280219aa0000⟩,
      ⟨0, 4, extendPacket5 0x2802280200000000⟩,
      ⟨0, 6, extendPacket5 0x2d262d2600000000⟩,
      ⟨1, 2, extendPacket5 0x12730528⟩,
      ⟨1, 3, extendPacket5 0xba10ba11e7815bd⟩,
      ⟨2, 3, extendPacket5 0x10f110f110891b28⟩,
      ⟨2, 4, extendPacket5 0x282028200000078⟩,
      ⟨2, 5, extendPacket5 0x43d643d6095b0947⟩,
      ⟨3, 5, extendPacket5 0x5481548100000000⟩,
      ⟨3, 6, extendPacket5 0x1c821c8200000000⟩,
      ⟨5, 6, extendPacket5 0x4404440400000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x120012006c0043, extendPacket5 0x22002200160009, extendPacket5 0x4422442206183003⟩,
      ⟨extendPacket5 0x2b002b0016002f, extendPacket5 0x270027001a000f, extendPacket5 0x4422442206183003⟩], [
      ⟨0, 1, extendPacket5 0x282028200002121⟩,
      ⟨0, 2, extendPacket5 0x1b241b2400002121⟩,
      ⟨0, 3, extendPacket5 0x1c821c8200000000⟩,
      ⟨0, 5, extendPacket5 0x4120412000000000⟩,
      ⟨1, 2, extendPacket5 0x923092305281217⟩,
      ⟨1, 3, extendPacket5 0xba10ba115d90282⟩,
      ⟨2, 3, extendPacket5 0x172317231b280923⟩,
      ⟨2, 4, extendPacket5 0x780078⟩,
      ⟨2, 5, extendPacket5 0x41204120095b0947⟩,
      ⟨3, 4, extendPacket5 0x780000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_855
