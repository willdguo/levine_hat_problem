import Levine.ChartWalshData.SignedPivot3_551Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_551

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket5 := widen 7 1 0

def packet5 : Section.Packet :=
  ⟨1, masks 7 1 [0x2f002b], 6, ![
    ⟨extendPacket5 0x710071, extendPacket5 0x42014201⟩,
    ⟨extendPacket5 0x22003c, extendPacket5 0x672206a8⟩,
    ⟨extendPacket5 0x340022, extendPacket5 0x79286722⟩,
    ⟨extendPacket5 0x400040, extendPacket5 0x16041604⟩,
    ⟨extendPacket5 0x500050, extendPacket5 0x16101610⟩,
    ⟨extendPacket5 0x680068, extendPacket5 0x68c068c0⟩], [
    ⟨16, [
      ⟨extendPacket5 0x310031, extendPacket5 0x90009, extendPacket5 0x50055005⟩,
      ⟨extendPacket5 0x21007c, extendPacket5 0x11000a, extendPacket5 0x441110a4⟩,
      ⟨extendPacket5 0x3001d, extendPacket5 0x130013, extendPacket5 0x30031089⟩,
      ⟨extendPacket5 0x150014, extendPacket5 0x15002a, extendPacket5 0x24095028⟩,
      ⟨extendPacket5 0x60031, extendPacket5 0x1e0009, extendPacket5 0x1e0000⟩], [
      ⟨0, 1, extendPacket5 0x404b445d⟩,
      ⟨0, 2, extendPacket5 0x404b0000⟩,
      ⟨0, 3, extendPacket5 0x445d021f⟩,
      ⟨0, 4, extendPacket5 0x445d0601⟩,
      ⟨0, 5, extendPacket5 0x4294⟩,
      ⟨1, 2, extendPacket5 0x740b0000⟩,
      ⟨1, 3, extendPacket5 0x21710dc⟩,
      ⟨1, 4, extendPacket5 0x23d00c8⟩,
      ⟨1, 5, extendPacket5 0x2a⟩,
      ⟨2, 3, extendPacket5 0x101c0000⟩,
      ⟨2, 4, extendPacket5 0x10360000⟩,
      ⟨3, 4, extendPacket5 0x217120b⟩,
      ⟨3, 5, extendPacket5 0x120b⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x1c001e, extendPacket5 0x2c0006, extendPacket5 0x2a8208a⟩,
      ⟨extendPacket5 0x1a0019, extendPacket5 0x320021, extendPacket5 0x8a220c1⟩,
      ⟨extendPacket5 0x90007, extendPacket5 0x390027, extendPacket5 0xa41004b⟩,
      ⟨extendPacket5 0x1f001e, extendPacket5 0x3f0006, extendPacket5 0x4b0000⟩], [
      ⟨0, 1, extendPacket5 0x21702fd⟩,
      ⟨0, 2, extendPacket5 0xa5f2277⟩,
      ⟨1, 2, extendPacket5 0x187e2295⟩,
      ⟨1, 3, extendPacket5 0x2a0000⟩,
      ⟨1, 4, extendPacket5 0x12210000⟩,
      ⟨1, 5, extendPacket5 0xc000c8⟩,
      ⟨2, 4, extendPacket5 0x8480000⟩,
      ⟨2, 5, extendPacket5 0xc02042⟩,
      ⟨3, 5, extendPacket5 0x8880000⟩,
      ⟨4, 5, extendPacket5 0x8880000⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x16000e, extendPacket5 0x6001e, extendPacket5 0xa0a001e⟩,
      ⟨extendPacket5 0x13000a, extendPacket5 0xb002c, extendPacket5 0x22220066⟩,
      ⟨extendPacket5 0x50004, extendPacket5 0xd0032, extendPacket5 0x28280078⟩], [
      ⟨0, 1, extendPacket5 0x42760000⟩,
      ⟨0, 2, extendPacket5 0x4a3e0000⟩,
      ⟨1, 2, extendPacket5 0x787f22bf⟩,
      ⟨1, 3, extendPacket5 0x120b02fd⟩,
      ⟨1, 4, extendPacket5 0xe2⟩,
      ⟨1, 5, extendPacket5 0x2068⟩,
      ⟨2, 3, extendPacket5 0x8480000⟩,
      ⟨2, 4, extendPacket5 0x21f⟩,
      ⟨2, 5, extendPacket5 0xe2⟩,
      ⟨3, 4, extendPacket5 0x21f⟩,
      ⟨3, 5, extendPacket5 0x2d7⟩,
      ⟨4, 5, extendPacket5 0x2d7⟩]⟩,
    ⟨16, [
      ⟨extendPacket5 0x19003c, extendPacket5 0x210002, extendPacket5 0x20c102a8⟩,
      ⟨extendPacket5 0xf000d, extendPacket5 0x27000b, extendPacket5 0x300302a8⟩,
      ⟨extendPacket5 0xa003c, extendPacket5 0x2a0002, extendPacket5 0x10c20000⟩], [
      ⟨0, 1, extendPacket5 0x404b04fc⟩,
      ⟨0, 2, extendPacket5 0x50570000⟩,
      ⟨0, 3, extendPacket5 0x4642⟩,
      ⟨0, 5, extendPacket5 0xc00000⟩,
      ⟨1, 2, extendPacket5 0x62160000⟩,
      ⟨1, 3, extendPacket5 0x2a00c8⟩,
      ⟨1, 5, extendPacket5 0xc00000⟩,
      ⟨2, 3, extendPacket5 0x12214069⟩,
      ⟨3, 5, extendPacket5 0xc00000⟩]⟩,
    ⟨8, [
      ⟨extendPacket5 0xc0013, extendPacket5 0x34000d, extendPacket5 0x5282222⟩,
      ⟨extendPacket5 0x220022, extendPacket5 0x20004, extendPacket5 0x66002222⟩,
      ⟨extendPacket5 0x530013, extendPacket5 0x3000d, extendPacket5 0x21210000⟩,
      ⟨extendPacket5 0x270013, extendPacket5 0xf000d, extendPacket5 0x42090000⟩], [
      ⟨0, 1, extendPacket5 0x631c0434⟩,
      ⟨0, 2, extendPacket5 0x23d2042⟩,
      ⟨0, 3, extendPacket5 0x404b4642⟩,
      ⟨1, 2, extendPacket5 0x457d0000⟩,
      ⟨1, 3, extendPacket5 0x12210000⟩,
      ⟨1, 4, extendPacket5 0x15000000⟩,
      ⟨1, 5, extendPacket5 0x51c0000⟩,
      ⟨2, 3, extendPacket5 0x2a602b⟩,
      ⟨2, 4, extendPacket5 0x2a0000⟩,
      ⟨2, 5, extendPacket5 0x2a0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_551


namespace Levine.ChartWalshPrice.SignedPivot3_551

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet5_ok : packet5.valid 3 551 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 551 ledger0.rates packet5 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_551


namespace Levine.ChartWalshPrice.SignedPivot3_551

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block5 : Section.Block 3 551 := ⟨ledger0, packet5, ⟨packet5_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_551


namespace Levine.ChartWalshPrice.SignedPivot3_551

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid5 : Section.Scores.paid block5 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_551
