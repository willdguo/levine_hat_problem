import Levine.ChartWalshData.SignedPivot4_470Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 470 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0xa300b100a300e3, 0x9d001200d50054], 6, ![
    ⟨extendPacket0 0xd900a400d10051, extendPacket0 0x1b81484864015401⟩,
    ⟨extendPacket0 0xa4000800080008, extendPacket0 0x48487f807f807f80⟩,
    ⟨extendPacket0 0x1800c100500070, extendPacket0 0x7f84640501540164⟩,
    ⟨extendPacket0 0x7a0072007200f2, extendPacket0 0x1882670267025702⟩,
    ⟨extendPacket0 0x40004000a400c4, extendPacket0 0x150015048484928⟩,
    ⟨extendPacket0 0xe800e000e000a0, extendPacket0 0x4ee0316031603030⟩], [
    ⟨16, [
      ⟨extendPacket0 0xa3001700080008, extendPacket0 0x9000d00020002, extendPacket0 0x30303031e005500⟩,
      ⟨extendPacket0 0x1f001f00220021, extendPacket0 0xf000f000c0005, extendPacket0 0x483048306065500⟩,
      ⟨extendPacket0 0x990025002a0008, extendPacket0 0x110015000e0002, extendPacket0 0x2d0050518060000⟩,
      ⟨extendPacket0 0x81002d00080008, extendPacket0 0x15001700020002, extendPacket0 0x550028500000000⟩], [
      ⟨0, 1, extendPacket0 0x40f3447000001410⟩,
      ⟨0, 2, extendPacket0 0x41394c80000051aa⟩,
      ⟨0, 3, extendPacket0 0x330000000000000⟩,
      ⟨0, 4, extendPacket0 0x348000000004434⟩,
      ⟨1, 2, extendPacket0 0x48348061d0d0531⟩,
      ⟨1, 3, extendPacket0 0xa707b317070000⟩,
      ⟨1, 4, extendPacket0 0x7cb00004434⟩,
      ⟨2, 3, extendPacket0 0x483000003480000⟩,
      ⟨2, 4, extendPacket0 0x4fb000000000000⟩,
      ⟨3, 4, extendPacket0 0x8e40000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x18000800810082, extendPacket0 0x400020005000c, extendPacket0 0x1980078000550066⟩,
      ⟨extendPacket0 0x700810089008a, extendPacket0 0xb00140007000e, extendPacket0 0x909050500550066⟩,
      ⟨extendPacket0 0x3d008900810082, extendPacket0 0x1300160005000c, extendPacket0 0x1089028500000000⟩], [
      ⟨0, 1, extendPacket0 0x11124470412d0000⟩,
      ⟨0, 2, extendPacket0 0x199a4c8001ca0000⟩,
      ⟨0, 3, extendPacket0 0x115000000000000⟩,
      ⟨0, 4, extendPacket0 0x188f000044640000⟩,
      ⟨1, 2, extendPacket0 0x4fb500140374⟩,
      ⟨1, 3, extendPacket0 0x888000000000906⟩,
      ⟨1, 4, extendPacket0 0x82f07cb44640000⟩,
      ⟨2, 3, extendPacket0 0x330⟩,
      ⟨3, 4, extendPacket0 0x8b4⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_470
