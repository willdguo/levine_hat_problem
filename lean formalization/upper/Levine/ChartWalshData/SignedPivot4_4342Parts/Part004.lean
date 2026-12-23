import Levine.ChartWalshData.SignedPivot4_4342Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_4342

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 4342 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 4342 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4342


namespace Levine.ChartWalshPrice.SignedPivot4_4342

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 4342 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4342


namespace Levine.ChartWalshPrice.SignedPivot4_4342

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

end Levine.ChartWalshPrice.SignedPivot4_4342


namespace Levine.ChartWalshPrice.SignedPivot4_4342

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 8 2 [0xb400b400b300a7, 0xe800e800fc00fb], 6, ![
    ⟨extendPacket1 0xd100d100f100d1, extendPacket1 0x3101310130413101⟩,
    ⟨extendPacket1 0xa200a200740082, extendPacket1 0x72207227d680662⟩,
    ⟨extendPacket1 0xa000a0006200a0, extendPacket1 0x6144614463626144⟩,
    ⟨extendPacket1 0xb400b400a00094, extendPacket1 0x1928192861441868⟩,
    ⟨extendPacket1 0x70007000900050, extendPacket1 0x510051060100450⟩,
    ⟨extendPacket1 0xe800e800e800e8, extendPacket1 0x1a801a801a801a80⟩], [
    ⟨16, [
      ⟨extendPacket1 0x65006500150071, extendPacket1 0x9000900130005, extendPacket1 0x282828282d005005⟩,
      ⟨extendPacket1 0x16001600030022, extendPacket1 0xa000a00150006, extendPacket1 0x140a140a03036006⟩,
      ⟨extendPacket1 0x14001400190003, extendPacket1 0xc000c00210013, extendPacket1 0x186018602a803003⟩,
      ⟨extendPacket1 0x150015000f0071, extendPacket1 0x19001900270005, extendPacket1 0x2409240904830000⟩,
      ⟨extendPacket1 0x17001700150071, extendPacket1 0x1f001f00130005, extendPacket1 0x4b004b00000000⟩], [
      ⟨0, 1, extendPacket1 0x202f202f6001015b⟩,
      ⟨0, 2, extendPacket1 0x15b015b0000605f⟩,
      ⟨0, 3, extendPacket1 0x888088800000000⟩,
      ⟨0, 4, extendPacket1 0x2508250860013189⟩,
      ⟨0, 5, extendPacket1 0x201f0000⟩,
      ⟨1, 2, extendPacket1 0x2453245305064567⟩,
      ⟨1, 3, extendPacket1 0x15841584000014c5⟩,
      ⟨1, 4, extendPacket1 0x52705270c80002a⟩,
      ⟨1, 5, extendPacket1 0xc800000⟩,
      ⟨2, 3, extendPacket1 0x182b182b000010a3⟩,
      ⟨2, 4, extendPacket1 0x549054902820549⟩,
      ⟨2, 5, extendPacket1 0x2820000⟩,
      ⟨3, 4, extendPacket1 0x527052700000466⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x2000200160015, extendPacket1 0x6000600060019, extendPacket1 0x6600660a0a0c21⟩,
      ⟨extendPacket1 0x300030025001b, extendPacket1 0x130013000b0027, extendPacket1 0x3300330c0c0c21⟩,
      ⟨extendPacket1 0x1000100260015, extendPacket1 0x150015001e0019, extendPacket1 0x55005506060000⟩], [
      ⟨0, 1, extendPacket1 0x10a310a30caa1089⟩,
      ⟨0, 2, extendPacket1 0x10cd10cd10ec1089⟩,
      ⟨0, 3, extendPacket1 0x10c60105⟩,
      ⟨0, 4, extendPacket1 0x105⟩,
      ⟨0, 5, extendPacket1 0x105⟩,
      ⟨1, 2, extendPacket1 0x45604561c090000⟩,
      ⟨1, 3, extendPacket1 0x15841584182b1ee5⟩,
      ⟨1, 4, extendPacket1 0x11f011f0447044c⟩,
      ⟨1, 5, extendPacket1 0x44c⟩,
      ⟨2, 3, extendPacket1 0x10a310a302e71970⟩,
      ⟨2, 4, extendPacket1 0x456045602820549⟩,
      ⟨2, 5, extendPacket1 0x15b⟩,
      ⟨3, 4, extendPacket1 0x5270527004f08a2⟩,
      ⟨3, 5, extendPacket1 0xa20⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4342
