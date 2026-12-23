import Levine.ChartWalshData.SignedPivot3_888Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot3_888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 3 888 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 7 4 0

def packet0 : Section.Packet :=
  ⟨4, masks 7 4 [0x31003100310031003100310011002500030003001100320031002500610061, 0x14001400140014001400140012006900690039002600140032003900440062], 5, ![
    ⟨extendPacket0 0x7600760076007600760076002400120064006c006200750004001a00120064, extendPacket0 0x94a094a094a094a094a094a7b3866726f3810b871263a79787819f266726f38⟩,
    ⟨extendPacket0 0x4800480048004800480048004800310043004b004800480048003900080008, extendPacket0 0x6b806b806b806b806b806b806b805601273358b36b806b806b8029817f807f80⟩,
    ⟨extendPacket0 0x55005500550055005500550013001000100058005100560023005800100010, extendPacket0 0x3939393939393939393939393327001400146b9441410a0a30736b9400140014⟩,
    ⟨extendPacket0 0x34003400340034003400340020006400600068002400340030006c00310043, extendPacket0 0x7b2c7b2c7b2c7b2c7b2c7b2c03406f38174068c07b387b2c035410b856012733⟩,
    ⟨extendPacket0 0x40004000400040004000400040004800480040004000400040004000640060, extendPacket0 0x14001400140014001400140014006b806b80140014001400140014006f381740⟩], [
    ⟨16, [
      ⟨extendPacket0 0x7600760076007600760076001300020043004b000e00090004004f00470008, extendPacket0 0x1000100010001000100010004000500020002000b000b0001000b00190002, extendPacket0 0x942094209420942094209423003006600330033018602854848004b004b7800⟩,
      ⟨extendPacket0 0x480048004800480048004800040047000400040008000800270017004f0004, extendPacket0 0x2000200020002000200020009000b00090009001200120005000f001b0011, extendPacket0 0x4b004b004b004b004b004b003030004b00780078078007804803004b004b7800⟩,
      ⟨extendPacket0 0x1d001d001d001d001d001d004c00450047004f000600010017004f00470008, extendPacket0 0x600060006000600060006000b000e000b000b00190019000d000b00190002, extendPacket0 0x4209420942094209420942090078002d004b004b06060505004b000000000000⟩,
      ⟨extendPacket0 0x1700170017001700170017001700020043004b000e00090004004f00470008, extendPacket0 0xd000d000d000d000d000d000d000500020002000b000b0001000b00190002, extendPacket0 0x4b004b004b004b004b004b004b000000000000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket0 0x280d280d280d280d280d280d001802e308bf08bf16ae15812110209412566940⟩,
      ⟨0, 2, extendPacket0 0x214f214f214f214f214f214f3c0b02d70000000000000000604c20e200000000⟩,
      ⟨0, 3, extendPacket0 0x42004200420042004200423c2101fe08a108a11581168201c9000032800000⟩,
      ⟨0, 4, extendPacket0 0x70804540000142614050000000000007980⟩,
      ⟨1, 2, extendPacket0 0x410341034103410341034103096802950000000000000000281c009100000000⟩,
      ⟨1, 3, extendPacket0 0x941019601d700d302a201840000000022010000⟩,
      ⟨1, 4, extendPacket0 0x708095c00001581168200000000001e1109⟩,
      ⟨2, 3, extendPacket0 0x28b028b028b028b028b028b01e3001e00000000000000000003002a00000000⟩,
      ⟨3, 4, extendPacket0 0xd080000142014050000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_888


namespace Levine.ChartWalshPrice.SignedPivot3_888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 3 888 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 888 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_888


namespace Levine.ChartWalshPrice.SignedPivot3_888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 3 888 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_888


namespace Levine.ChartWalshPrice.SignedPivot3_888

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid0 : Section.Scores.paid block0 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_888
