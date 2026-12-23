import Levine.ChartWalshData.SignedPivot5_4318Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_4318

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 4318 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 9 2 [0x72007201b1005b], 8, ![
    ⟨extendPacket0 0x31003101820031, extendPacket0 0x540154011c025401⟩,
    ⟨extendPacket0 0xb400b40094019c, extendPacket0 0x6948694868087d88⟩,
    ⟨extendPacket0 0x10801080008008a, extendPacket0 0x158015807f800982⟩,
    ⟨extendPacket0 0x1a201a2013101c8, extendPacket0 0x1d421d423e010184⟩,
    ⟨extendPacket0 0xe000e001c00020, extendPacket0 0x154415447e040140⟩,
    ⟨extendPacket0 0x60006001600168, extendPacket0 0x52005206f2010a0⟩,
    ⟨extendPacket0 0xd000d000d000d0, extendPacket0 0x1410141014101410⟩,
    ⟨extendPacket0 0x100010001200100, extendPacket0 0x6a006a006b406a00⟩], [
    ⟨16, [
      ⟨extendPacket0 0x1e001e00d6019c, extendPacket0 0xe000e00130002, extendPacket0 0x618061800a0a4c80⟩,
      ⟨extendPacket0 0x2f002f00650011, extendPacket0 0xf000f001a0011, extendPacket0 0x3003300328054141⟩,
      ⟨extendPacket0 0xe000e001f40162, extendPacket0 0x1000100022001c, extendPacket0 0x1144114405280942⟩,
      ⟨extendPacket0 0x15901590191001b, extendPacket0 0x2500250038002d, extendPacket0 0x40a140a124240483⟩,
      ⟨extendPacket0 0x19601960013019c, extendPacket0 0x3a003a00390002, extendPacket0 0x66006603030000⟩], [
      ⟨0, 1, extendPacket0 0x75c175c1245a4610⟩,
      ⟨0, 2, extendPacket0 0x529e529e210d04b7⟩,
      ⟨0, 3, extendPacket0 0x1097109704b71039⟩,
      ⟨0, 4, extendPacket0 0x52d052d00c584347⟩,
      ⟨0, 5, extendPacket0 0x43a743a710970419⟩,
      ⟨1, 2, extendPacket0 0x43a743a703050aa4⟩,
      ⟨1, 3, extendPacket0 0x4710471048030e13⟩,
      ⟨1, 4, extendPacket0 0x4247424708ef0aa4⟩,
      ⟨1, 5, extendPacket0 0x1e001e020ed0000⟩,
      ⟨2, 3, extendPacket0 0x1ae01ae410c0000⟩,
      ⟨2, 4, extendPacket0 0x14e⟩,
      ⟨2, 5, extendPacket0 0x1ae01ae0000014e⟩,
      ⟨3, 4, extendPacket0 0x4e004e000001e0⟩,
      ⟨3, 5, extendPacket0 0x1ae01ae02e511d9⟩,
      ⟨4, 5, extendPacket0 0x1ae01ae11770000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x1930193000801e2, extendPacket0 0x9000900040024, extendPacket0 0x942094278001122⟩,
      ⟨extendPacket0 0x1c201c20027002a, extendPacket0 0x280028000b002c, extendPacket0 0x18601860480308a2⟩,
      ⟨extendPacket0 0x50005002f0148, extendPacket0 0x330033000f0030, extendPacket0 0x9240924300301e0⟩,
      ⟨extendPacket0 0x2a002a000801c2, extendPacket0 0x3c003c00040034, extendPacket0 0x1806180600001860⟩], [
      ⟨0, 1, extendPacket0 0x58940000⟩,
      ⟨0, 2, extendPacket0 0x53305330245a0000⟩,
      ⟨0, 3, extendPacket0 0x4e004e14200000⟩,
      ⟨0, 4, extendPacket0 0x529e529e00001420⟩,
      ⟨0, 5, extendPacket0 0x1ae01ae00000000⟩,
      ⟨1, 2, extendPacket0 0x4803480348030000⟩,
      ⟨1, 3, extendPacket0 0xa440a4428020000⟩,
      ⟨1, 4, extendPacket0 0x4247424700000e13⟩,
      ⟨1, 5, extendPacket0 0xba40ba400000000⟩,
      ⟨2, 3, extendPacket0 0x4e004e445b0a0a⟩,
      ⟨2, 4, extendPacket0 0x4e004e000001e0⟩,
      ⟨2, 5, extendPacket0 0x1e0⟩,
      ⟨3, 4, extendPacket0 0x4e004e00000000⟩,
      ⟨3, 5, extendPacket0 0x1ae01ae000001e0⟩,
      ⟨4, 5, extendPacket0 0x1e001e000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_4318
