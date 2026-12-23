import Levine.ChartWalshData.SignedPivot4_5652Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_5652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 4 5652 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5652 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5652


namespace Levine.ChartWalshPrice.SignedPivot4_5652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 4 5652 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5652


namespace Levine.ChartWalshPrice.SignedPivot4_5652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid2 : Section.Scores.paid block2 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5652


namespace Levine.ChartWalshPrice.SignedPivot4_5652

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 8 3 0

def packet3 : Section.Packet :=
  ⟨3, masks 8 3 [0xc600c60022001400a9002c006e003f], 7, ![
    ⟨extendPacket3 0xd100d1005100a100a2005100910051, extendPacket3 0x484148415c01421171225c0141015c01⟩,
    ⟨extendPacket3 0x6200620084006200b400aa00a20062, extendPacket3 0x6c226c226c386c226f280ea271226c22⟩,
    ⟨extendPacket3 0xc800c800c800c80091007400b400bc, extendPacket3 0x6280628062806280410172286f2810a8⟩,
    ⟨extendPacket3 0xe000e0001000e000e0002800e00028, extendPacket3 0x1e041e0400141e041e047c841e047c84⟩,
    ⟨extendPacket3 0xf000f00062007400f0003800f000f0, extendPacket3 0x1e101e106c2272281e107c901e101e10⟩,
    ⟨extendPacket3 0x740074008000800040008000800080, extendPacket3 0x72287228144014400940144014401440⟩,
    ⟨extendPacket3 0xc000c000c000c000c800c000c800c0, extendPacket3 0x1d001d001d001d0062801d0062801d00⟩], [
    ⟨16, [
      ⟨extendPacket3 0xf000f0002300e00016001d0081004a, extendPacket3 0x10001000190008000300150019000a, extendPacket3 0x1e001e0030031e001e001221411410a4⟩,
      ⟨extendPacket3 0x900090090004a0033002a0006001d, extendPacket3 0x1d001d0028000e00050022001e0015, extendPacket3 0x2a802a80141410a4300310c2001e5028⟩,
      ⟨extendPacket3 0xf000f000900160025000f0011002e, extendPacket3 0x270027002d00120006002700210016, extendPacket3 0x48304832ad50a0a0c21048341414092⟩,
      ⟨extendPacket3 0x2700270027001d0002000200070006, extendPacket3 0x2b002b003b00150029002a0027001e, extendPacket3 0x48034803004b108922220660004b001e⟩,
      ⟨extendPacket3 0xe800e8001500210016001d0081004a, extendPacket3 0x4c004c00430021000300150019000a, extendPacket3 0x61806180090914410000000000000000⟩,
      ⟨extendPacket3 0x180018000800020016001d0081004a, extendPacket3 0x5c005c0044002a000300150019000a, extendPacket3 0x19801980078000660000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x20a020a0692047400d211357010b5170⟩,
      ⟨0, 2, extendPacket3 0x91709176ec1408b31d71420010b140a⟩,
      ⟨0, 3, extendPacket3 0xb8b0b8b09174740208a0000431c140a⟩,
      ⟨0, 4, extendPacket3 0x1420028d000011cb431c140a⟩,
      ⟨0, 5, extendPacket3 0x49b649b6140a45cd208a1d1d41800000⟩,
      ⟨0, 6, extendPacket3 0x4c8a4c8a090b00000000000000000000⟩,
      ⟨1, 2, extendPacket3 0x6eb66eb6600140a10d2102b61501057d⟩,
      ⟨1, 3, extendPacket3 0x78a078a054b5f0a12a0022002b6002a⟩,
      ⟨1, 4, extendPacket3 0x2b012b01208a0b8b0000022002b60000⟩,
      ⟨1, 5, extendPacket3 0x270027002cca45e702b60ba104760000⟩,
      ⟨1, 6, extendPacket3 0x54b00000000000000000000⟩,
      ⟨2, 3, extendPacket3 0x13801380029c028d00000000107c008c⟩,
      ⟨2, 4, extendPacket3 0x28d00000000107c00a6⟩,
      ⟨2, 5, extendPacket3 0x20a020a007cb000000000000107c0000⟩,
      ⟨2, 6, extendPacket3 0x2216221607cb00000000000000000000⟩,
      ⟨3, 4, extendPacket3 0x13c10000000000000557⟩,
      ⟨3, 5, extendPacket3 0x114c000005c100000000⟩,
      ⟨3, 6, extendPacket3 0x140a140a000000000000000000000000⟩,
      ⟨4, 5, extendPacket3 0x54b00000000000000000000⟩,
      ⟨4, 6, extendPacket3 0x78a078a000000000000000000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x190019001d002300e0008f00230033, extendPacket3 0x500050007000b00080007001b0003, extendPacket3 0xa410a4140a100331e00208a00333003⟩,
      ⟨extendPacket3 0xe000e00033002a0006002700220028, extendPacket3 0x8000800110026001b002f00220008, extendPacket3 0x1e001e00300308a20618004b44223480⟩,
      ⟨extendPacket3 0x280028002e0009002300120090001b, extendPacket3 0xc000c0016002d001d00320038000b, extendPacket3 0x4c804c80409208913030244214140483⟩,
      ⟨extendPacket3 0x110011000400230014001f00010033, extendPacket3 0x4100410022000b002a003f00390003, extendPacket3 0x41414141303000002828048350050000⟩,
      ⟨extendPacket3 0x80008001d002300e0008f00230033, extendPacket3 0x4400440007000b00080007001b0003, extendPacket3 0x19801980000000000000000000000000⟩], [
      ⟨0, 1, extendPacket3 0x499c499c60016ef73dbd14b650f7340c⟩,
      ⟨0, 2, extendPacket3 0x410041408b629d309c203600000000⟩,
      ⟨0, 3, extendPacket3 0x4b004b000000474000000000431c11d1⟩,
      ⟨0, 4, extendPacket3 0x54ab0000320005c1431c0000⟩,
      ⟨0, 5, extendPacket3 0x140a0011299d0c40010b0000⟩,
      ⟨0, 6, extendPacket3 0x49dd49dd000000000000000000000000⟩,
      ⟨1, 2, extendPacket3 0x4b004b00603745e702b6009606c00000⟩,
      ⟨1, 3, extendPacket3 0x1f811f8100004b2a000011e1010b208a⟩,
      ⟨1, 4, extendPacket3 0x557000016bc11e103970000⟩,
      ⟨1, 5, extendPacket3 0x34b6002a093d1d8b010b0000⟩,
      ⟨1, 6, extendPacket3 0x34803480000000000000000000000000⟩,
      ⟨2, 3, extendPacket3 0x13801380000007cb0000002a14200000⟩,
      ⟨2, 4, extendPacket3 0x208a0000029c20a014200000⟩,
      ⟨2, 5, extendPacket3 0x254b02b60000⟩,
      ⟨2, 6, extendPacket3 0x259c259c000000000000000000000000⟩,
      ⟨3, 5, extendPacket3 0x5c100000000⟩,
      ⟨3, 6, extendPacket3 0x140a140a000000000000000000000000⟩,
      ⟨4, 5, extendPacket3 0x5c1029c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x2e002e000d000b002700250024000f, extendPacket3 0x360036000f0007002f0005003c0027, extendPacket3 0x6018601802a84c804803282878003048⟩,
      ⟨extendPacket3 0xf800f8001900280012002800280014, extendPacket3 0x5400540025000c003100080048002c, extendPacket3 0x618061802a804c804422780078003048⟩,
      ⟨extendPacket3 0x2900290014000b0028000d0024000f, extendPacket3 0x550055002a00070048000d003c0027, extendPacket3 0x8910891282800004c80502800000000⟩,
      ⟨extendPacket3 0x70007000d000b001b00250024000f, extendPacket3 0x630063000f0007004d0005003c0027, extendPacket3 0x90909090000000040a1000000000000⟩], [
      ⟨0, 1, extendPacket3 0x6001600149aa298c4e5714204180202c⟩,
      ⟨0, 2, extendPacket3 0x299d299d690a628c002a7d364180002a⟩,
      ⟨0, 3, extendPacket3 0xc404740408b0c400000140a⟩,
      ⟨0, 4, extendPacket3 0x917091700000000408b000041800000⟩,
      ⟨0, 5, extendPacket3 0x408b408b000000000000000041800c40⟩,
      ⟨0, 6, extendPacket3 0x499c499c0000000003fd000000000000⟩,
      ⟨1, 2, extendPacket3 0x223c223c62ab45cd03d705c12741008c⟩,
      ⟨1, 3, extendPacket3 0x1380138025c10c4014201420000020a0⟩,
      ⟨1, 4, extendPacket3 0x259c259c000000001420000033610000⟩,
      ⟨1, 5, extendPacket3 0xc010c01002a00000d21000035a11860⟩,
      ⟨1, 6, extendPacket3 0x3dbd3dbd000000000c400000707d0000⟩,
      ⟨2, 3, extendPacket3 0x28007cb0000208a0000002a⟩,
      ⟨2, 4, extendPacket3 0x27002700000000000000000018600000⟩,
      ⟨2, 5, extendPacket3 0x223c223c0280000009170000083600a6⟩,
      ⟨2, 6, extendPacket3 0x51605160000000003d7000008360000⟩,
      ⟨3, 5, extendPacket3 0x5db⟩,
      ⟨4, 5, extendPacket3 0x29c029c000000000000000000000000⟩,
      ⟨4, 6, extendPacket3 0x5160516000000000000000000000000⟩,
      ⟨5, 6, extendPacket3 0x53c053c000000000000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5652
