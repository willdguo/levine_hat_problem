import Levine.ChartWalshData.SignedPivot4_2593Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_2593

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2593 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2593


namespace Levine.ChartWalshPrice.SignedPivot4_2593

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2593 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 8 3 [0x630063006300630034009600220022, 0x29002900290029002900ea003800b4], 6, ![
    ⟨extendPacket0 0xec00ec00ec00ec00c200f900190091, extendPacket0 0x2b982b982b982b984a4206a12ac17c61⟩,
    ⟨extendPacket0 0x21002100210021007100aa00dc0008, extendPacket0 0x5511551155115511500130822bc87f80⟩,
    ⟨extendPacket0 0x100010001000100040004800400040, extendPacket0 0x1400140014001405047a8405040504⟩,
    ⟨extendPacket0 0xaa00aa00aa00aa0038003c00aa00a2, extendPacket0 0x30823082308230827fd007a830824f02⟩,
    ⟨extendPacket0 0x6800680068006800d4006000580054, extendPacket0 0x7ac07ac07ac07ac0544805407a907d68⟩,
    ⟨extendPacket0 0x80008000800080008000d0008000d0, extendPacket0 0x292029202920292029202c3029202c30⟩], [
    ⟨16, [
      ⟨extendPacket0 0xc200c200c200c20031001b00190008, extendPacket0 0x180018001800180006000700010002, extendPacket0 0x4242424242424242050508a22a804b00⟩,
      ⟨extendPacket0 0x2e002e002e002e0038003300360033, extendPacket0 0x1900190019001900080013000e0009, extendPacket0 0x4092409240924092078011221e000303⟩,
      ⟨extendPacket0 0x6c006c006c006c00090028002f003b, extendPacket0 0x21002100210021000e0014000f000b, extendPacket0 0x2a802a802a802a80285198034804803⟩,
      ⟨extendPacket0 0x40004000400040031001b00190008, extendPacket0 0x310031003100310006000700010002, extendPacket0 0x780078007800780000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x5002500250025002521010b02a80061d⟩,
      ⟨0, 2, extendPacket0 0x76000002fa80000⟩,
      ⟨0, 3, extendPacket0 0xd700d700d700d7516c00001ae05d88⟩,
      ⟨0, 4, extendPacket0 0x13e813e813e813e80654059e00000000⟩,
      ⟨0, 5, extendPacket0 0x25502550255025500000cc2218c0000⟩,
      ⟨1, 2, extendPacket0 0x528181200000000⟩,
      ⟨1, 3, extendPacket0 0x408b01710165171a⟩,
      ⟨1, 4, extendPacket0 0x8f00000000⟩,
      ⟨2, 3, extendPacket0 0x1a4017100000000⟩,
      ⟨2, 4, extendPacket0 0x572089b00000000⟩,
      ⟨3, 4, extendPacket0 0x2480248024802480760000000000000⟩,
      ⟨3, 5, extendPacket0 0x1c7218c0000⟩,
      ⟨4, 5, extendPacket0 0x1e301e301e301e30000052800000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2593


namespace Levine.ChartWalshPrice.SignedPivot4_2593

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2593 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2593 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2593


namespace Levine.ChartWalshPrice.SignedPivot4_2593

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 2593 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2593
