import Levine.ChartWalshData.SignedPivot5_3145Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_3145

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 5 3145 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3145


namespace Levine.ChartWalshPrice.SignedPivot5_3145

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 5 3145 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 9 3 0

def packet0 : Section.Packet :=
  ⟨3, masks 9 3 [0x151015101e3006100e1016301930153, 0x76007600f401d201520115012501e5, 0x1b801b80179005c005c01b8017801b8], 6, ![
    ⟨extendPacket0 0xa200a20091007c007c00d100e10179, extendPacket0 0x62026202516106880688504150113b81⟩,
    ⟨extendPacket0 0xe100e10060006a006a00e001f2006a, extendPacket0 0x50115011016418821882054473121882⟩,
    ⟨extendPacket0 0xd000d001c20139013900a200d00148, extendPacket0 0x514051473423aa13aa1620205146e84⟩,
    ⟨extendPacket0 0x74007400b401180118007400480198, extendPacket0 0x790879087c086fb06fb079087ea06b90⟩,
    ⟨extendPacket0 0x88008800c8018001c8008800b40114, extendPacket0 0x7ba07ba07a8014046aa47ba07c086848⟩,
    ⟨extendPacket0 0x1600160019001680168015001a001e8, extendPacket0 0x1140114014106ec06ec0111014406ae0⟩], [
    ⟨16, [
      ⟨extendPacket0 0x450045004500160016004500310031, extendPacket0 0xe000e000b00030003000b00050005, extendPacket0 0x2409240924090a0a1e00280555005005⟩,
      ⟨extendPacket0 0x88008800390021004b003600480041, extendPacket0 0x1000100013000c000e000e0008002d, extendPacket0 0x2a802a80028555004c8006064c805005⟩,
      ⟨extendPacket0 0x2a002a008d004b00f1008800850031, extendPacket0 0x110011001b000e0014001000150005, extendPacket0 0x8a208a210894c8050052a8009090000⟩,
      ⟨extendPacket0 0x1b001b00c301fc008d001b001d0031, extendPacket0 0x170017002500110015001700190005, extendPacket0 0x48304833003120c0285048310890000⟩,
      ⟨extendPacket0 0xfc00fc0032008e0016004500310031, extendPacket0 0x1800180026001b0003000b00050005, extendPacket0 0x2a802a8060601860000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x203f203f00470e8d1281040400000000⟩,
      ⟨0, 2, extendPacket0 0x243b243b224f04b60e67206f402b4912⟩,
      ⟨0, 3, extendPacket0 0x69456945249205a60487480358df1003⟩,
      ⟨0, 4, extendPacket0 0x616d616d006216d902b7408b141048b4⟩,
      ⟨0, 5, extendPacket0 0x2500000000000000001003⟩,
      ⟨1, 2, extendPacket0 0x305618541854224d12490000⟩,
      ⟨1, 3, extendPacket0 0x402b402b000059cf48e90d1000000000⟩,
      ⟨1, 4, extendPacket0 0x408b408b0025100710e9059801110000⟩,
      ⟨1, 5, extendPacket0 0x2500000000000000000000⟩,
      ⟨2, 3, extendPacket0 0x56805683c81054c00ea62230659412d⟩,
      ⟨2, 4, extendPacket0 0x5c805c80a4d000000ea6283082808e0⟩,
      ⟨2, 5, extendPacket0 0x220800000000000000004054⟩,
      ⟨3, 4, extendPacket0 0x3ee03ee109b054c4061091408880000⟩,
      ⟨3, 5, extendPacket0 0x148300000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x4300430025002d0021003100cd0036, extendPacket0 0x3000300090025000c0003001d0016, extendPacket0 0x12121212282840a11111050550051806⟩,
      ⟨extendPacket0 0x31003100c8003b0037004201700046, extendPacket0 0x6000600100026000f00060024003e, extendPacket0 0x500550052a8040a10909060611441806⟩,
      ⟨extendPacket0 0x370037001c002d00c6000701910036, extendPacket0 0xb000b001a0025001b000d00250016, extendPacket0 0x4209420902a800001818030341410000⟩,
      ⟨extendPacket0 0x600060025002d0021003100cd0036, extendPacket0 0xd000d00090025000c0003001d0016, extendPacket0 0x1e001e000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x5057505700620ad11854143d00000bac⟩,
      ⟨0, 2, extendPacket0 0x403e403e20e808530c0f02670106199a⟩,
      ⟨0, 3, extendPacket0 0x2220222088840610110004550575800⟩,
      ⟨0, 4, extendPacket0 0x6200000458000050574054⟩,
      ⟨0, 5, extendPacket0 0x50571854⟩,
      ⟨1, 2, extendPacket0 0x15001510f902591861075f00001281⟩,
      ⟨1, 3, extendPacket0 0x402b402b109b406101101140000001a6⟩,
      ⟨1, 4, extendPacket0 0x282000018610000000008e0⟩,
      ⟨1, 5, extendPacket0 0xdf⟩,
      ⟨2, 3, extendPacket0 0x107c107c2a80000004580222001701a6⟩,
      ⟨2, 4, extendPacket0 0x2845000000000000001708e0⟩,
      ⟨2, 5, extendPacket0 0x1700df⟩,
      ⟨3, 4, extendPacket0 0x88800000458000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3145


namespace Levine.ChartWalshPrice.SignedPivot5_3145

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 5 3145 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 3145 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3145


namespace Levine.ChartWalshPrice.SignedPivot5_3145

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 5 3145 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3145
