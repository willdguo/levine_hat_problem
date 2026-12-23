import Levine.ChartWalshData.SignedPivot4_5777Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_5777

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 5777 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 5777 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5777


namespace Levine.ChartWalshPrice.SignedPivot4_5777

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 5777 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5777


namespace Levine.ChartWalshPrice.SignedPivot4_5777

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

end Levine.ChartWalshPrice.SignedPivot4_5777


namespace Levine.ChartWalshPrice.SignedPivot4_5777

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0xa200ea00a100a6], 7, ![
    ⟨extendPacket1 0xb10061005200b1, extendPacket1 0x4c61504162024c61⟩,
    ⟨extendPacket1 0x44003c00440082, extendPacket1 0x7c2806887c287e22⟩,
    ⟨extendPacket1 0xa8005200a800a8, extendPacket1 0x6680620266806680⟩,
    ⟨extendPacket1 0x50002800500050, extendPacket1 0x4647ec404640464⟩,
    ⟨extendPacket1 0x8200e800610094, extendPacket1 0x7e2262d050416008⟩,
    ⟨extendPacket1 0x4000d000400040, extendPacket1 0x4501c2004500450⟩,
    ⟨extendPacket1 0xa000a000a000a0, extendPacket1 0x1900190019001900⟩], [
    ⟨16, [
      ⟨extendPacket1 0x11001400160019, extendPacket1 0x41000a00030005, extendPacket1 0x550030481e002a80⟩,
      ⟨extendPacket1 0x8007500aa0016, extendPacket1 0x44000b000d0012, extendPacket1 0x780280500661e00⟩,
      ⟨extendPacket1 0x4c00aa0004000f, extendPacket1 0x46002c00220017, extendPacket1 0x2a8006618603480⟩,
      ⟨extendPacket1 0x41000400060019, extendPacket1 0x490032002b0005, extendPacket1 0x5005181806060000⟩,
      ⟨extendPacket1 0x5000b00160019, extendPacket1 0x4b003500030005, extendPacket1 0x2d003300000000⟩], [
      ⟨0, 1, extendPacket1 0x31af00557e327800⟩,
      ⟨0, 2, extendPacket1 0x2d1e204324160f16⟩,
      ⟨0, 3, extendPacket1 0x4980189d22080000⟩,
      ⟨0, 4, extendPacket1 0x11b960546902⟩,
      ⟨0, 5, extendPacket1 0x516702820000⟩,
      ⟨0, 6, extendPacket1 0x110a000000000000⟩,
      ⟨1, 2, extendPacket1 0x2ad000022241380⟩,
      ⟨1, 3, extendPacket1 0x182e021e20a60000⟩,
      ⟨1, 4, extendPacket1 0x21e60546001⟩,
      ⟨1, 5, extendPacket1 0x21e18010000⟩,
      ⟨2, 3, extendPacket1 0x21e00550000⟩,
      ⟨2, 4, extendPacket1 0x21e00000282⟩,
      ⟨2, 5, extendPacket1 0x420900000000⟩,
      ⟨2, 6, extendPacket1 0x90b000000000000⟩,
      ⟨3, 4, extendPacket1 0xd0800000000⟩,
      ⟨3, 5, extendPacket1 0x92404e50000⟩,
      ⟨4, 5, extendPacket1 0x42c00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x14000f00140009, extendPacket1 0xa0007000a002d, extendPacket1 0x4848048378000a14⟩,
      ⟨extendPacket1 0x4001b00120006, extendPacket1 0x22000d0021003a, extendPacket1 0x1818048366000a14⟩,
      ⟨extendPacket1 0x1d000f00080009, extendPacket1 0x2700070044002d, extendPacket1 0x528000001e000000⟩,
      ⟨extendPacket1 0x9000f00140009, extendPacket1 0x2d0007000a002d, extendPacket1 0x2d0000000000000⟩], [
      ⟨0, 1, extendPacket1 0x3530429504b00924⟩,
      ⟨0, 2, extendPacket1 0x602e425c22080f64⟩,
      ⟨0, 3, extendPacket1 0x49fa408b60780924⟩,
      ⟨0, 4, extendPacket1 0x60540956⟩,
      ⟨0, 5, extendPacket1 0x4d300000420904b0⟩,
      ⟨0, 6, extendPacket1 0x22080000⟩,
      ⟨1, 2, extendPacket1 0x13a740173c170615⟩,
      ⟨1, 3, extendPacket1 0x7a04b018010924⟩,
      ⟨1, 4, extendPacket1 0x605402a5⟩,
      ⟨1, 5, extendPacket1 0x49f0000244304b0⟩,
      ⟨1, 6, extendPacket1 0x3c170000⟩,
      ⟨2, 3, extendPacket1 0x282404200000027⟩,
      ⟨2, 5, extendPacket1 0x55000000000055⟩,
      ⟨3, 4, extendPacket1 0x27⟩,
      ⟨3, 5, extendPacket1 0x7a000000000000⟩,
      ⟨4, 5, extendPacket1 0x55⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xf500c000a8001f, extendPacket1 0x300180004003f, extendPacket1 0x304814146600004b⟩,
      ⟨extendPacket1 0x19000100020007, extendPacket1 0x5005900090053, extendPacket1 0x20c114146600004b⟩,
      ⟨extendPacket1 0xd00c000a8001f, extendPacket1 0xf00180004003f, extendPacket1 0x1089000000000000⟩], [
      ⟨0, 1, extendPacket1 0x20a504b064b162a4⟩,
      ⟨0, 2, extendPacket1 0x2440000042090667⟩,
      ⟨0, 3, extendPacket1 0xdbb092442700971⟩,
      ⟨0, 4, extendPacket1 0x9c60546026⟩,
      ⟨0, 5, extendPacket1 0x4e5⟩,
      ⟨0, 6, extendPacket1 0x581600000055⟩,
      ⟨1, 2, extendPacket1 0x31af00002416243a⟩,
      ⟨1, 3, extendPacket1 0x187b0000244329fb⟩,
      ⟨1, 4, extendPacket1 0x605462a4⟩,
      ⟨1, 5, extendPacket1 0x246f⟩,
      ⟨1, 6, extendPacket1 0x6320000208a⟩,
      ⟨2, 3, extendPacket1 0x4b0000000000000⟩,
      ⟨2, 4, extendPacket1 0x2208⟩,
      ⟨2, 6, extendPacket1 0x420900000000⟩,
      ⟨3, 4, extendPacket1 0x208a⟩,
      ⟨3, 6, extendPacket1 0x5500000000⟩,
      ⟨4, 5, extendPacket1 0x208a⟩,
      ⟨4, 6, extendPacket1 0x550000208a⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5777
