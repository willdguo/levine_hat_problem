import Levine.ChartWalshData.SignedPivot4_2932Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2932

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2932


namespace Levine.ChartWalshPrice.SignedPivot4_2932

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 2932 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2932


namespace Levine.ChartWalshPrice.SignedPivot4_2932

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 2932 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x6200ee00e10063], 7, ![
    ⟨extendPacket0 0x91001100720051, extendPacket0 0x4041554165125641⟩,
    ⟨extendPacket0 0xe400f200a400e4, extendPacket0 0x6e1870126d186e18⟩,
    ⟨extendPacket0 0x88002400c80088, extendPacket0 0x6a80781869806a80⟩,
    ⟨extendPacket0 0x10001000100010, extendPacket0 0x14001400140014⟩,
    ⟨extendPacket0 0x3200a000910032, extendPacket0 0x6612156040416612⟩,
    ⟨extendPacket0 0xe0004800a000e0, extendPacket0 0x16607c8015601660⟩,
    ⟨extendPacket0 0x8000c000c00080, extendPacket0 0x1500160016001500⟩], [
    ⟨16, [
      ⟨extendPacket0 0x19001100ba0088, extendPacket0 0x5000100050004, extendPacket0 0x20c141410c122a80⟩,
      ⟨extendPacket0 0x810001001e0041, extendPacket0 0x9000900070009, extendPacket0 0x550055208a1414⟩,
      ⟨extendPacket0 0x47002500c6002d, extendPacket0 0x13000d000b000f, extendPacket0 0x48030505001e0285⟩,
      ⟨extendPacket0 0xba0043002b00ba, extendPacket0 0x14001300150014, extendPacket0 0xc12003304830c12⟩,
      ⟨extendPacket0 0x2b00420025000f, extendPacket0 0x15001a001a0017, extendPacket0 0x483442228053003⟩,
      ⟨extendPacket0 0x22001100ba0088, extendPacket0 0x18000100050004, extendPacket0 0x6006000000000000⟩], [
      ⟨0, 1, extendPacket0 0x6da3549f40953300⟩,
      ⟨0, 2, extendPacket0 0x15352e36138a⟩,
      ⟨0, 3, extendPacket0 0x7f41aa601f16a1⟩,
      ⟨0, 4, extendPacket0 0x6a1679f16bf⟩,
      ⟨1, 2, extendPacket0 0x2d3612b508880780⟩,
      ⟨1, 3, extendPacket0 0x600112ab088802b5⟩,
      ⟨1, 4, extendPacket0 0x2802409548032ab7⟩,
      ⟨2, 3, extendPacket0 0x12b5000002b5⟩,
      ⟨2, 4, extendPacket0 0x888000001cb0000⟩,
      ⟨2, 5, extendPacket0 0x54b0000064b0000⟩,
      ⟨3, 4, extendPacket0 0x1e006140950000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x880024000e001f, extendPacket0 0x40004000f001f, extendPacket0 0x2a806018208a3048⟩,
      ⟨extendPacket0 0x900c600470004, extendPacket0 0xd000e00130022, extendPacket0 0x891001e48483048⟩,
      ⟨extendPacket0 0xc600480004001f, extendPacket0 0x1a00200022001f, extendPacket0 0x1e4c8060600000⟩,
      ⟨extendPacket0 0x4e00ba001a001f, extendPacket0 0x1e00220025001f, extendPacket0 0x60060c1208a20000⟩,
      ⟨extendPacket0 0x1d0049000e001f, extendPacket0 0x270029000f001f, extendPacket0 0x4209209400000000⟩], [
      ⟨0, 1, extendPacket0 0xa5d20944803208a⟩,
      ⟨0, 2, extendPacket0 0x40ea5ab66f091140⟩,
      ⟨0, 3, extendPacket0 0x408b1414208a1140⟩,
      ⟨0, 4, extendPacket0 0x40f41140⟩,
      ⟨0, 5, extendPacket0 0x408b5aa8213e1140⟩,
      ⟨1, 2, extendPacket0 0x470b323f0888223f⟩,
      ⟨1, 3, extendPacket0 0x2aa8323f01aa208a⟩,
      ⟨1, 4, extendPacket0 0x6a3d0000487c2aa9⟩,
      ⟨1, 5, extendPacket0 0x2cb3c1608f7208a⟩,
      ⟨2, 3, extendPacket0 0x2b4001e01aa0000⟩,
      ⟨2, 4, extendPacket0 0xa22000041400a3d⟩,
      ⟨2, 5, extendPacket0 0x54b000007e10000⟩,
      ⟨3, 5, extendPacket0 0x6bf00000000⟩,
      ⟨4, 5, extendPacket0 0x41400000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x4001a00140014, extendPacket0 0x220032002a002a, extendPacket0 0x502808a218602828⟩,
      ⟨extendPacket0 0xd000b000a0045, extendPacket0 0x2f0033002d002b, extendPacket0 0x502808a218602828⟩], [
      ⟨0, 1, extendPacket0 0x2aa12ca41212ac8⟩,
      ⟨0, 2, extendPacket0 0x424000000f080000⟩,
      ⟨0, 4, extendPacket0 0x522040f40000⟩,
      ⟨0, 5, extendPacket0 0x1120088812204220⟩,
      ⟨1, 2, extendPacket0 0x52a000009220000⟩,
      ⟨1, 3, extendPacket0 0x408b000000000000⟩,
      ⟨1, 4, extendPacket0 0x524140f40000⟩,
      ⟨1, 5, extendPacket0 0x12204241⟩,
      ⟨2, 5, extendPacket0 0x146b0000146b0000⟩,
      ⟨3, 5, extendPacket0 0x1120000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2932


namespace Levine.ChartWalshPrice.SignedPivot4_2932

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 2932 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 2932 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2932
