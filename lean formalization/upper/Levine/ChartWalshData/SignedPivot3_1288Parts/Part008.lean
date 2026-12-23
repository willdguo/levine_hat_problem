import Levine.ChartWalshData.SignedPivot3_1288Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 7 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 7 2 [0x6c006c0046006e], 6, ![
    ⟨extendPacket4 0x71007100110071, extendPacket4 0x7c017c0155017c01⟩,
    ⟨extendPacket4 0x2a002a00420042, extendPacket4 0x18c218c24e424e42⟩,
    ⟨extendPacket4 0x54005400080054, extendPacket4 0x500850087f805008⟩,
    ⟨extendPacket4 0x28002800200028, extendPacket4 0x7ea47ea401247ea4⟩,
    ⟨extendPacket4 0x38003800300038, extendPacket4 0x7ef07ef001707ef0⟩,
    ⟨extendPacket4 0x60006000540060, extendPacket4 0x2900290050082900⟩], [
    ⟨16, [
      ⟨extendPacket4 0x2a002a0011000d, extendPacket4 0x200020001000d, extendPacket4 0x10c210c2550040a1⟩,
      ⟨extendPacket4 0x2500250008000b, extendPacket4 0x5000500040013, extendPacket4 0x240924091e0040a1⟩,
      ⟨extendPacket4 0xf000f0007000d, extendPacket4 0x700070023000d, extendPacket4 0x4b004b4b000000⟩,
      ⟨extendPacket4 0x5900590011000d, extendPacket4 0x900090001000d, extendPacket4 0x285028500000000⟩,
      ⟨extendPacket4 0x200020011000d, extendPacket4 0xa000a0001000d, extendPacket4 0x6006600600000000⟩,
      ⟨extendPacket4 0x1100110011000d, extendPacket4 0x2100210001000d, extendPacket4 0x5500550000000000⟩,
      ⟨extendPacket4 0x300030011000d, extendPacket4 0x3300330001000d, extendPacket4 0x303030300000000⟩], [
      ⟨0, 1, extendPacket4 0x315831581b1c101d⟩,
      ⟨0, 2, extendPacket4 0x25002500140a0417⟩,
      ⟨0, 3, extendPacket4 0x68bd68bd0000402b⟩,
      ⟨0, 4, extendPacket4 0x92309230000402b⟩,
      ⟨0, 5, extendPacket4 0x5417541705160000⟩,
      ⟨1, 2, extendPacket4 0x404f404f0a005415⟩,
      ⟨1, 3, extendPacket4 0xb370b37000000a0⟩,
      ⟨1, 4, extendPacket4 0xa200a200000000⟩,
      ⟨1, 5, extendPacket4 0x91709175e810000⟩,
      ⟨2, 3, extendPacket4 0xa0⟩,
      ⟨3, 4, extendPacket4 0x2820282000000a0⟩,
      ⟨3, 5, extendPacket4 0x220022000000000⟩,
      ⟨4, 5, extendPacket4 0x923092300000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0xd000d00010006, extendPacket4 0xd000d0019001e, extendPacket4 0x2a802a800550a0a⟩,
      ⟨extendPacket4 0xc000c00090007, extendPacket4 0x340034001d0027, extendPacket4 0x2a802a800550a0a⟩], [
      ⟨0, 1, extendPacket4 0x5094509407947a16⟩,
      ⟨0, 2, extendPacket4 0x1908190806014408⟩,
      ⟨0, 3, extendPacket4 0x1b281b280000190a⟩,
      ⟨0, 4, extendPacket4 0x190819080000190a⟩,
      ⟨0, 5, extendPacket4 0x140a⟩,
      ⟨1, 2, extendPacket4 0x5915591505445415⟩,
      ⟨1, 3, extendPacket4 0x981098100000222⟩,
      ⟨1, 4, extendPacket4 0x981098100000222⟩,
      ⟨1, 5, extendPacket4 0x1089108900002e03⟩,
      ⟨2, 3, extendPacket4 0x102b102b00341029⟩,
      ⟨2, 4, extendPacket4 0x102b102b00341029⟩,
      ⟨2, 5, extendPacket4 0x101f101f0000101d⟩,
      ⟨3, 4, extendPacket4 0x220022000000000⟩,
      ⟨3, 5, extendPacket4 0x220022000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x100010006000a, extendPacket4 0x390039003a002a, extendPacket4 0x41144114001e01e0⟩,
      ⟨extendPacket4 0xe000e000e000c, extendPacket4 0x3e003e003e0034, extendPacket4 0x41144114001e01e0⟩], [
      ⟨0, 1, extendPacket4 0x1908190855143108⟩,
      ⟨0, 2, extendPacket4 0x50025002140a0d00⟩,
      ⟨0, 3, extendPacket4 0x34003400000d00⟩,
      ⟨0, 4, extendPacket4 0x34003400000d00⟩,
      ⟨0, 5, extendPacket4 0x1908190855140000⟩,
      ⟨1, 2, extendPacket4 0x5915591505160445⟩,
      ⟨1, 3, extendPacket4 0x340034000014f8⟩,
      ⟨1, 4, extendPacket4 0x34003400000445⟩,
      ⟨1, 5, extendPacket4 0x1908190854812115⟩,
      ⟨2, 3, extendPacket4 0x340034003400a0⟩,
      ⟨2, 4, extendPacket4 0x34003400340000⟩,
      ⟨2, 5, extendPacket4 0x9170917111c0917⟩,
      ⟨3, 4, extendPacket4 0xa0⟩,
      ⟨3, 5, extendPacket4 0x923⟩,
      ⟨4, 5, extendPacket4 0x923⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x5b005b005b0025, extendPacket4 0x3000300070005, extendPacket4 0x483048304832409⟩,
      ⟨extendPacket4 0x7e007e00310001, extendPacket4 0x6000600090039, extendPacket4 0x4848484850051441⟩,
      ⟨extendPacket4 0x28002800730033, extendPacket4 0x80008000b0003, extendPacket4 0x4c804c8018063003⟩,
      ⟨extendPacket4 0x27002700280067, extendPacket4 0xf000f000c0007, extendPacket4 0x4b004b4c80004b⟩], [
      ⟨0, 1, extendPacket4 0x145814581d1d3108⟩,
      ⟨0, 2, extendPacket4 0x401d401d408b2502⟩,
      ⟨0, 3, extendPacket4 0x5481548104831029⟩,
      ⟨0, 4, extendPacket4 0x1029⟩,
      ⟨0, 5, extendPacket4 0x101d⟩,
      ⟨1, 2, extendPacket4 0x598359830882104f⟩,
      ⟨1, 3, extendPacket4 0x9d309d303171458⟩,
      ⟨1, 4, extendPacket4 0x445⟩,
      ⟨1, 5, extendPacket4 0x445⟩,
      ⟨2, 3, extendPacket4 0x1089108902820000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x73007300420059, extendPacket4 0xb000b00020009, extendPacket4 0x1806180642420285⟩,
      ⟨extendPacket4 0x7c007c00620042, extendPacket4 0xc000c000a0002, extendPacket4 0xc0c0c0c06604242⟩,
      ⟨extendPacket4 0x6300630021006a, extendPacket4 0x1300130011000a, extendPacket4 0x1212121244110066⟩,
      ⟨extendPacket4 0x6c006c006b001b, extendPacket4 0x1400140017000b, extendPacket4 0x6180618003340a1⟩], [
      ⟨0, 1, extendPacket4 0xd940d94425b0601⟩,
      ⟨0, 2, extendPacket4 0x6010000⟩,
      ⟨0, 3, extendPacket4 0xfb40fb40522443c⟩,
      ⟨0, 4, extendPacket4 0xd360d36414c0000⟩,
      ⟨1, 2, extendPacket4 0x981098105160000⟩,
      ⟨1, 3, extendPacket4 0xf160f16037106c7⟩,
      ⟨1, 4, extendPacket4 0x917091704b70000⟩,
      ⟨2, 3, extendPacket4 0x129d129d00000000⟩,
      ⟨2, 4, extendPacket4 0x101f101f00340000⟩,
      ⟨3, 4, extendPacket4 0x1a10000⟩]⟩,
    ⟨8, [
      ⟨extendPacket4 0x71007100190071, extendPacket4 0x1000100050001, extendPacket4 0x780078002a807800⟩,
      ⟨extendPacket4 0x560056000f0016, extendPacket4 0xe000e00270006, extendPacket4 0x2222222220c11e00⟩,
      ⟨extendPacket4 0x1d001d00530028, extendPacket4 0x15001500030008, extendPacket4 0x122112210a416600⟩,
      ⟨extendPacket4 0x37003700190071, extendPacket4 0x17001700050001, extendPacket4 0x4803480300000000⟩], [
      ⟨0, 1, extendPacket4 0x681f681f07944908⟩,
      ⟨0, 2, extendPacket4 0x7800780006015d02⟩,
      ⟨0, 3, extendPacket4 0x2a222a220000610a⟩,
      ⟨0, 4, extendPacket4 0x5002500200000000⟩,
      ⟨0, 5, extendPacket4 0x4830000⟩,
      ⟨1, 2, extendPacket4 0x2fc45214⟩,
      ⟨1, 3, extendPacket4 0xb030b0300000601⟩,
      ⟨1, 4, extendPacket4 0x923092300000000⟩,
      ⟨1, 5, extendPacket4 0x4d10000⟩,
      ⟨2, 5, extendPacket4 0x20800000⟩,
      ⟨3, 4, extendPacket4 0x220022000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288


namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet4_ok : packet4.valid 3 1288 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1288 ledger0.rates packet4 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288


namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block4 : Section.Block 3 1288 := ⟨ledger0, packet4, ⟨packet4_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288


namespace Levine.ChartWalshPrice.SignedPivot3_1288

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid4 : Section.Scores.paid block4 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1288
