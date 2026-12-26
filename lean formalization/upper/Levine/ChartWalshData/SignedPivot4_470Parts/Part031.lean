import Levine.ChartWalshData.SignedPivot4_470Parts.Part030

namespace Levine.ChartWalshPrice.SignedPivot4_470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket4 := widen 8 2 0

def packet4 : Section.Packet :=
  ⟨2, masks 8 2 [0xd500d5005800a3], 7, ![
    ⟨extendPacket4 0x72007200d100d1, extendPacket4 0x6702670264016401⟩,
    ⟨extendPacket4 0xd100d1007200a4, extendPacket4 0x6401640167024848⟩,
    ⟨extendPacket4 0x8000800a40008, extendPacket4 0x7f807f8048487f80⟩,
    ⟨extendPacket4 0x90009000980010, extendPacket4 0x300430044f840004⟩,
    ⟨extendPacket4 0xc000c000c80072, extendPacket4 0x315031504ed06702⟩,
    ⟨extendPacket4 0xa400a400e80040, extendPacket4 0x484848484ee00150⟩,
    ⟨extendPacket4 0xe000e0008000e0, extendPacket4 0x3160316030003160⟩], [
    ⟨16, [
      ⟨extendPacket4 0xa300a3000700a3, extendPacket4 0x3000300070011, extendPacket4 0x303030309090303⟩,
      ⟨extendPacket4 0x9800980098000f, extendPacket4 0xc000c00080017, extendPacket4 0x4b004b0007800483⟩,
      ⟨extendPacket4 0x2a002a00190081, extendPacket4 0x1d001d00110029, extendPacket4 0x10c210c208910550⟩,
      ⟨extendPacket4 0xa400a4006c0089, extendPacket4 0x2000200014002d, extendPacket4 0x48484848061802d0⟩,
      ⟨extendPacket4 0xf000f000700a3, extendPacket4 0x27002700070011, extendPacket4 0x1089108900000000⟩], [
      ⟨0, 1, extendPacket4 0x26b626b641394803⟩,
      ⟨0, 2, extendPacket4 0x773b773b0c0b4803⟩,
      ⟨0, 3, extendPacket4 0x468a468a4c800000⟩,
      ⟨0, 4, extendPacket4 0x124e124e04370000⟩,
      ⟨0, 5, extendPacket4 0x4408440800000000⟩,
      ⟨1, 2, extendPacket4 0x48304834a4d45c2⟩,
      ⟨1, 3, extendPacket4 0x3480348003300000⟩,
      ⟨1, 4, extendPacket4 0x1ca01ca034801b2⟩,
      ⟨1, 5, extendPacket4 0x4fb04fb00000000⟩,
      ⟨2, 3, extendPacket4 0x388b388b414107b3⟩,
      ⟨2, 4, extendPacket4 0x1ac61ac6083c07b3⟩,
      ⟨2, 5, extendPacket4 0x198e198e000007b3⟩,
      ⟨3, 4, extendPacket4 0x1ca01ca01ca0000⟩,
      ⟨4, 5, extendPacket4 0x942094200000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x8000800a400a4, extendPacket4 0x4000400040002, extendPacket4 0x1980198048484848⟩,
      ⟨extendPacket4 0x110011003b0017, extendPacket4 0x120012000b001b, extendPacket4 0x111111114c800a41⟩,
      ⟨extendPacket4 0x190019001e001f, extendPacket4 0x1600160016001f, extendPacket4 0x891089101981089⟩,
      ⟨extendPacket4 0x800080081002d, extendPacket4 0x400040019002f, extendPacket4 0x5505280⟩], [
      ⟨0, 1, extendPacket4 0x2434243444080078⟩,
      ⟨0, 2, extendPacket4 0x53105314c340c0b⟩,
      ⟨0, 3, extendPacket4 0x3480348045ba0000⟩,
      ⟨0, 4, extendPacket4 0x1384138400784408⟩,
      ⟨0, 5, extendPacket4 0x4408⟩,
      ⟨1, 2, extendPacket4 0xdb90db90d0d4139⟩,
      ⟨1, 3, extendPacket4 0x348034800531487b⟩,
      ⟨1, 4, extendPacket4 0x53149c9⟩,
      ⟨2, 3, extendPacket4 0x8f00000⟩,
      ⟨2, 4, extendPacket4 0x1abe1abe007816a1⟩,
      ⟨2, 5, extendPacket4 0x16a1⟩,
      ⟨3, 4, extendPacket4 0x1b20000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x41004100a30008, extendPacket4 0xa000a00030004, extendPacket4 0x5005500503034c80⟩,
      ⟨extendPacket4 0x330033003c0091, extendPacket4 0xb000b000c0021, extendPacket4 0x3003300307804411⟩,
      ⟨extendPacket4 0x22002200220099, extendPacket4 0x190019001a0025, extendPacket4 0x6006600624420891⟩,
      ⟨extendPacket4 0x41004100390008, extendPacket4 0xa000a00210004, extendPacket4 0x20c10000⟩], [
      ⟨0, 1, extendPacket4 0x408b408b33334c80⟩,
      ⟨0, 2, extendPacket4 0x2105210500000483⟩,
      ⟨0, 3, extendPacket4 0x1585158534800000⟩,
      ⟨0, 4, extendPacket4 0x618e618e70440000⟩,
      ⟨0, 5, extendPacket4 0x740b0000⟩,
      ⟨1, 2, extendPacket4 0xe454470⟩,
      ⟨1, 3, extendPacket4 0x243424340f3b0000⟩,
      ⟨1, 4, extendPacket4 0x44f0000⟩,
      ⟨1, 5, extendPacket4 0x5494803⟩,
      ⟨2, 3, extendPacket4 0x3003300301b20000⟩,
      ⟨2, 4, extendPacket4 0x1106110640470000⟩,
      ⟨2, 5, extendPacket4 0x404704fb⟩,
      ⟨3, 4, extendPacket4 0x1106110600000000⟩,
      ⟨3, 5, extendPacket4 0x1ca0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket4 0x810081009f0018, extendPacket4 0x1a001a000f000c, extendPacket4 0x55005504831980⟩,
      ⟨extendPacket4 0x89008900250007, extendPacket4 0x1e001e001d0013, extendPacket4 0x55005524090909⟩,
      ⟨extendPacket4 0x810081003e003d, extendPacket4 0x1a001a00260027, extendPacket4 0x208a1089⟩], [
      ⟨0, 1, extendPacket4 0x2434243430030000⟩,
      ⟨0, 2, extendPacket4 0x2434243400781cab⟩,
      ⟨0, 3, extendPacket4 0x531053134804408⟩,
      ⟨0, 4, extendPacket4 0x740b0531⟩,
      ⟨0, 5, extendPacket4 0x7044408b⟩,
      ⟨1, 2, extendPacket4 0x14371437083c199a⟩,
      ⟨1, 3, extendPacket4 0x348034800c0b4803⟩,
      ⟨1, 4, extendPacket4 0x888⟩,
      ⟨1, 5, extendPacket4 0x106408b⟩,
      ⟨2, 3, extendPacket4 0x2105210500781591⟩,
      ⟨2, 4, extendPacket4 0x780078408b0531⟩,
      ⟨2, 5, extendPacket4 0x408b10a0⟩,
      ⟨3, 5, extendPacket4 0x1ca0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_470
