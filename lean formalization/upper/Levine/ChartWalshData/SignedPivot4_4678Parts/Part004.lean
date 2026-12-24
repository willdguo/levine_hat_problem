import Levine.ChartWalshData.SignedPivot4_4678Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4678 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4678 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678


namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4678 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678


namespace Levine.ChartWalshPrice.SignedPivot4_4678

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

end Levine.ChartWalshPrice.SignedPivot4_4678


namespace Levine.ChartWalshPrice.SignedPivot4_4678

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0x240024002400240076003100310031, 0x7900790079007900480078006c0076], 6, ![
    ⟨extendPacket1 0xca00ca00ca00ca003100ca00ca00c2, extendPacket1 0x29822982298229825401298229825602⟩,
    ⟨extendPacket1 0x1100110011001100ca00fc00fc0008, extendPacket1 0x5541554155415541298236c836c87f80⟩,
    ⟨extendPacket1 0x480048004800480068001900110061, extendPacket1 0x6b846b846b846b846ac42ac155414011⟩,
    ⟨extendPacket1 0xfc00fc00fc00fc00fc004800480030, extendPacket1 0x36c836c836c836c836c86b846b840154⟩,
    ⟨extendPacket1 0x5000500050005000580078007000f4, extendPacket1 0x14101410141014106b906ad015504948⟩,
    ⟨extendPacket1 0x800080008000800080008000800080, extendPacket1 0x24602460246024602460246024602460⟩], [
    ⟨16, [
      ⟨extendPacket1 0x110011001100110022002900270008, extendPacket1 0x20002000200020026001c00070002, extendPacket1 0x14411441144114416006028542091e00⟩,
      ⟨extendPacket1 0x270027002700270013001f000e0006, extendPacket1 0xb000b000b000b0027001f001b0019, extendPacket1 0xa0a0a0a0a0a0a0a3003004b408c1e00⟩,
      ⟨extendPacket1 0x180018001800180014007c00290008, extendPacket1 0x14001400140014002c0022001c0002, extendPacket1 0x1e001e001e001e00502802a802850000⟩,
      ⟨extendPacket1 0x90009000900090025000200270008, extendPacket1 0x16001600160016002d002900070002, extendPacket1 0x55005500550055002d006600000000⟩,
      ⟨extendPacket1 0x2e002e002e002e0022002900270008, extendPacket1 0x1d001d001d001d0026001c00070002, extendPacket1 0x1e001e001e001e0000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x4c3a4c3a4c3a4c3a30370a0a01e05f2d⟩,
      ⟨0, 2, extendPacket1 0x4a0f4a0f4a0f4a0f006c009f0079421c⟩,
      ⟨0, 3, extendPacket1 0x9010901090109011009021d020c15b9⟩,
      ⟨0, 4, extendPacket1 0xdb60db60db60db6000000e600001420⟩,
      ⟨0, 5, extendPacket1 0x6c00e600000000⟩,
      ⟨1, 2, extendPacket1 0x1645164516451645401502fb0199421c⟩,
      ⟨1, 3, extendPacket1 0x53e053e053e053e000002fb020c0a73⟩,
      ⟨1, 4, extendPacket1 0x117711771177117700000aec020c0a66⟩,
      ⟨1, 5, extendPacket1 0x2fb00000000⟩,
      ⟨2, 3, extendPacket1 0x20c020c020c020c401500e640050000⟩,
      ⟨2, 4, extendPacket1 0x2820282028202820000000040050000⟩,
      ⟨3, 4, extendPacket1 0x439043904390439000000e600000000⟩,
      ⟨3, 5, extendPacket1 0xe600000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x20002000200020007001900110023, extendPacket1 0x25002500250025000b000400040025, extendPacket1 0x2424242424242424004b2a8014410033⟩,
      ⟨extendPacket1 0x250025002500250001002f001f002b, extendPacket1 0x2e002e002e002e00150007001f0027, extendPacket1 0x24242424242424240055348014410033⟩,
      ⟨extendPacket1 0x20002000200020006000600110023, extendPacket1 0x25002500250025001e001b00040025, extendPacket1 0x1e1e0000000000⟩], [
      ⟨0, 1, extendPacket1 0x657c657c657c657c408b2a3514204107⟩,
      ⟨0, 2, extendPacket1 0x418c418c418c418c40e708880079421c⟩,
      ⟨0, 3, extendPacket1 0x20a020a020a020a04079088800000199⟩,
      ⟨0, 4, extendPacket1 0x4015088800000000⟩,
      ⟨0, 5, extendPacket1 0x1e001e001e001e00000000000000000⟩,
      ⟨1, 2, extendPacket1 0x16e016e016e016e410716a201174209⟩,
      ⟨1, 3, extendPacket1 0x45004500450045008e416a214200079⟩,
      ⟨1, 4, extendPacket1 0x9e16a215c00000⟩,
      ⟨1, 5, extendPacket1 0x16e016e016e016e000000000000006c⟩,
      ⟨2, 3, extendPacket1 0xe700e700e700e7486f000000790000⟩,
      ⟨2, 4, extendPacket1 0x416b000040050000⟩,
      ⟨3, 4, extendPacket1 0x9e0000408b0000⟩,
      ⟨3, 5, extendPacket1 0xe700e700e700e70000000000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4678
