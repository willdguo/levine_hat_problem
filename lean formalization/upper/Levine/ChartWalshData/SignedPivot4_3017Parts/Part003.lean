import Levine.ChartWalshData.SignedPivot4_3017Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3017

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3017


namespace Levine.ChartWalshPrice.SignedPivot4_3017

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3017 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3017


namespace Levine.ChartWalshPrice.SignedPivot4_3017

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3017 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0xf600f600f700d4], 7, ![
    ⟨extendPacket0 0x310031001100a5, extendPacket0 0x5521552155410849⟩,
    ⟨extendPacket0 0x420042004200d6, extendPacket0 0x656265626562380a⟩,
    ⟨extendPacket0 0xc800c800c800c8, extendPacket0 0x5980598059805980⟩,
    ⟨extendPacket0 0xa000a000a00034, extendPacket0 0x256425642564780c⟩,
    ⟨extendPacket0 0xb400b400b40020, extendPacket0 0x5d085d085d080060⟩,
    ⟨extendPacket0 0x90009000900090, extendPacket0 0x2510251025102510⟩,
    ⟨extendPacket0 0xc000c000c000c0, extendPacket0 0x2600260026002600⟩], [
    ⟨16, [
      ⟨extendPacket0 0x42004200110073, extendPacket0 0x2000200010003, extendPacket0 0x6060606041413003⟩,
      ⟨extendPacket0 0x730073004200c8, extendPacket0 0x3000300020004, extendPacket0 0x3003300360601980⟩,
      ⟨extendPacket0 0xf900f900c8001e, extendPacket0 0x5000500040006, extendPacket0 0xc210c2119806180⟩,
      ⟨extendPacket0 0x1b001b002f0047, extendPacket0 0xf000f0017000b, extendPacket0 0x483048310894803⟩,
      ⟨extendPacket0 0x4d004d00140073, extendPacket0 0x15001500180003, extendPacket0 0x1089108928280000⟩,
      ⟨extendPacket0 0x14001400110073, extendPacket0 0x18001800010003, extendPacket0 0x4848484800000000⟩], [
      ⟨0, 1, extendPacket0 0x64c464c450453a18⟩,
      ⟨0, 2, extendPacket0 0x18011801019f5002⟩,
      ⟨0, 3, extendPacket0 0x7e107e100001089⟩,
      ⟨0, 4, extendPacket0 0x519d519d10890000⟩,
      ⟨1, 2, extendPacket0 0x10ae10ae01b97384⟩,
      ⟨1, 3, extendPacket0 0x40ea40ea2230408b⟩,
      ⟨1, 4, extendPacket0 0x61006123890000⟩,
      ⟨2, 3, extendPacket0 0x888088809314803⟩,
      ⟨2, 4, extendPacket0 0x888088808880000⟩,
      ⟨3, 4, extendPacket0 0x1b801b801b90000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xc800c8005300fc, extendPacket0 0x400040003000c, extendPacket0 0x198019803003210c⟩,
      ⟨extendPacket0 0x2a002a002a002a, extendPacket0 0xe000e000e000e, extendPacket0 0x186018619800186⟩,
      ⟨extendPacket0 0xf000f00050053, extendPacket0 0x17001700190013, extendPacket0 0x10c210c209093003⟩,
      ⟨extendPacket0 0x2b002b0047004d, extendPacket0 0x270027001b0015, extendPacket0 0x8910891004b1089⟩,
      ⟨extendPacket0 0x10001004900fc, extendPacket0 0x2900290025000c, extendPacket0 0x55005520c10000⟩], [
      ⟨0, 1, extendPacket0 0x19f019f01d83a17⟩,
      ⟨0, 2, extendPacket0 0x917091716d11089⟩,
      ⟨0, 3, extendPacket0 0x19f019f51da0888⟩,
      ⟨0, 4, extendPacket0 0x1116111609500888⟩,
      ⟨0, 5, extendPacket0 0x470000⟩,
      ⟨1, 2, extendPacket0 0x19d819d82ab83b87⟩,
      ⟨1, 3, extendPacket0 0x460046408b2216⟩,
      ⟨1, 4, extendPacket0 0x460046019f2216⟩,
      ⟨1, 5, extendPacket0 0x1d901d923890000⟩,
      ⟨2, 3, extendPacket0 0x19f019f01b90888⟩,
      ⟨2, 4, extendPacket0 0x780078009170887⟩,
      ⟨2, 5, extendPacket0 0xe970e9707800000⟩,
      ⟨3, 5, extendPacket0 0x19f019f00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x250025001a0014, extendPacket0 0x19001900260018, extendPacket0 0x909090919805028⟩,
      ⟨extendPacket0 0x1a001a000b000a, extendPacket0 0x2600260027001e, extendPacket0 0x94209424c8008a2⟩,
      ⟨extendPacket0 0x43004300210046, extendPacket0 0x2b002b00290022, extendPacket0 0x3300335500140a⟩,
      ⟨extendPacket0 0x4c004c001a002b, extendPacket0 0x3c003c00260027, extendPacket0 0x78007800004c80⟩], [
      ⟨0, 1, extendPacket0 0x23cf23cf469410e8⟩,
      ⟨0, 2, extendPacket0 0xf080f085ed251fc⟩,
      ⟨0, 3, extendPacket0 0x40ea40ea57820888⟩,
      ⟨0, 4, extendPacket0 0x19f019f00000888⟩,
      ⟨0, 5, extendPacket0 0x2231223100000f08⟩,
      ⟨1, 2, extendPacket0 0x917091711512216⟩,
      ⟨1, 3, extendPacket0 0x40ea40ea00005002⟩,
      ⟨1, 4, extendPacket0 0x610061000010e7⟩,
      ⟨1, 5, extendPacket0 0x1b801b800001086⟩,
      ⟨2, 3, extendPacket0 0x93009300000408b⟩,
      ⟨2, 4, extendPacket0 0xf080f08000040e5⟩,
      ⟨2, 5, extendPacket0 0x917091700006482⟩,
      ⟨4, 5, extendPacket0 0x19f019f00000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3017


namespace Levine.ChartWalshPrice.SignedPivot4_3017

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3017 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3017 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3017
