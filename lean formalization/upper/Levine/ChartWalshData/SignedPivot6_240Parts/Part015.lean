import Levine.ChartWalshData.SignedPivot6_240Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot6_240

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 6 240 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 10 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 10 2 [0x39303e2033203b1, 0x1e9019801480092], 8, ![
    ⟨extendPacket0 0x2ec007900790264, extendPacket0 0x20882a812a815a08⟩,
    ⟨extendPacket0 0x7902ec02ec0008, extendPacket0 0x2a81208820887f80⟩,
    ⟨extendPacket0 0x2d2019803d200f1, extendPacket0 0x41026b8450025001⟩,
    ⟨extendPacket0 0x1a802d201180252, extendPacket0 0x6b9041026e844402⟩,
    ⟨extendPacket0 0x1c800a800c80040, extendPacket0 0x6bc07a907ac00040⟩,
    ⟨extendPacket0 0x9800c800800090, extendPacket0 0x7a847ac005000504⟩,
    ⟨extendPacket0 0x180018001280120, extendPacket0 0x140014006e901110⟩,
    ⟨extendPacket0 0x288028803080300, extendPacket0 0x58a058a04ca03320⟩], [
    ⟨16, [
      ⟨extendPacket0 0x196020300790008, extendPacket0 0xd001900010002, extendPacket0 0xa0a11112a801e00⟩,
      ⟨extendPacket0 0x324010e01f60036, extendPacket0 0x11001e00160009, extendPacket0 0x4b00001e0a0a1e00⟩,
      ⟨extendPacket0 0x1b10150018f0008, extendPacket0 0x12002400170002, extendPacket0 0x41411144208a0000⟩,
      ⟨extendPacket0 0x18f008f00790008, extendPacket0 0x17002b00010002, extendPacket0 0x4b004b00000000⟩], [
      ⟨0, 1, extendPacket0 0xadd00fd28285a12⟩,
      ⟨0, 2, extendPacket0 0x412400006af60000⟩,
      ⟨0, 3, extendPacket0 0x2a8010645425e94⟩,
      ⟨0, 4, extendPacket0 0xfd00fd2a800000⟩,
      ⟨0, 5, extendPacket0 0xfd00000000⟩,
      ⟨0, 7, extendPacket0 0x28d516d825940000⟩,
      ⟨1, 2, extendPacket0 0xb8f00fd00000000⟩,
      ⟨1, 3, extendPacket0 0xa2000000761440d⟩,
      ⟨1, 4, extendPacket0 0xa2000fd00000000⟩,
      ⟨1, 5, extendPacket0 0x545200fd00000000⟩,
      ⟨1, 7, extendPacket0 0x3484000025940000⟩,
      ⟨2, 3, extendPacket0 0x1af010600000000⟩,
      ⟨2, 4, extendPacket0 0x15200fd00000000⟩,
      ⟨2, 5, extendPacket0 0xfd00000000⟩,
      ⟨2, 7, extendPacket0 0x16d800000000⟩,
      ⟨3, 4, extendPacket0 0x1af158b00000000⟩,
      ⟨3, 5, extendPacket0 0x1fb00000000⟩,
      ⟨4, 5, extendPacket0 0x148d00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x7900790026003e, extendPacket0 0x20001000e000b, extendPacket0 0x2a802a80140a6180⟩,
      ⟨extendPacket0 0x3e003e005f0048, extendPacket0 0x5000a000f0012, extendPacket0 0x208a208a140a6180⟩,
      ⟨extendPacket0 0x4700470026003e, extendPacket0 0x7000b000e000b, extendPacket0 0xa0a0a0a00000000⟩], [
      ⟨0, 1, extendPacket0 0x2208220802a82592⟩,
      ⟨0, 2, extendPacket0 0x20a0417010420000⟩,
      ⟨0, 3, extendPacket0 0x2b86000046a5⟩,
      ⟨0, 4, extendPacket0 0x540600004223⟩,
      ⟨0, 7, extendPacket0 0x28d534d025940000⟩,
      ⟨1, 2, extendPacket0 0x4a56000000000000⟩,
      ⟨1, 3, extendPacket0 0x76123bc⟩,
      ⟨1, 4, extendPacket0 0x23bc⟩,
      ⟨1, 5, extendPacket0 0x5452000000000000⟩,
      ⟨1, 7, extendPacket0 0x348428d525940000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_240
