import Levine.ChartWalshData.SignedPivot3_1491Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 7 1 [0x470034], 6, ![
    ⟨extendPacket2 0x510031, extendPacket2 0x7d215011⟩,
    ⟨extendPacket2 0x720072, extendPacket2 0x4b024b02⟩,
    ⟨extendPacket2 0x80008, extendPacket2 0x7f807f80⟩,
    ⟨extendPacket2 0x300030, extendPacket2 0x5440544⟩,
    ⟨extendPacket2 0x200064, extendPacket2 0x5105548⟩,
    ⟨extendPacket2 0x640040, extendPacket2 0x55482820⟩], [
    ⟨16, [
      ⟨extendPacket2 0x720001, extendPacket2 0x20009, extendPacket2 0x4b001111⟩,
      ⟨extendPacket2 0x80003, extendPacket2 0x40023, extendPacket2 0x78001111⟩,
      ⟨extendPacket2 0xd0001, extendPacket2 0x2d0009, extendPacket2 0x120c0000⟩,
      ⟨extendPacket2 0xe0001, extendPacket2 0x3e0009, extendPacket2 0x210c0000⟩], [
      ⟨0, 1, extendPacket2 0x6b940011⟩,
      ⟨0, 2, extendPacket2 0x48080000⟩,
      ⟨0, 3, extendPacket2 0x39145013⟩,
      ⟨0, 4, extendPacket2 0x28020000⟩,
      ⟨0, 5, extendPacket2 0x30085013⟩,
      ⟨1, 2, extendPacket2 0x31d1405⟩,
      ⟨1, 3, extendPacket2 0xe9c4589⟩,
      ⟨1, 4, extendPacket2 0xd810000⟩,
      ⟨1, 5, extendPacket2 0x31d4105⟩,
      ⟨3, 4, extendPacket2 0x4c0000⟩,
      ⟨4, 5, extendPacket2 0x4c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x30009, extendPacket2 0x13000d, extendPacket2 0x330891⟩,
      ⟨extendPacket2 0xb000b, extendPacket2 0x170027, extendPacket2 0x330891⟩], [
      ⟨0, 1, extendPacket2 0x11⟩,
      ⟨0, 2, extendPacket2 0x210000⟩,
      ⟨0, 3, extendPacket2 0x11⟩,
      ⟨0, 5, extendPacket2 0x11⟩,
      ⟨1, 2, extendPacket2 0x50220a0⟩,
      ⟨1, 3, extendPacket2 0xa20⟩,
      ⟨1, 4, extendPacket2 0x7800000⟩,
      ⟨1, 5, extendPacket2 0x298c⟩,
      ⟨2, 3, extendPacket2 0x282⟩,
      ⟨2, 4, extendPacket2 0x31d0000⟩,
      ⟨2, 5, extendPacket2 0x18e⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x50002, extendPacket2 0x29002a, extendPacket2 0xc0c0066⟩,
      ⟨extendPacket2 0x6000a, extendPacket2 0x3a002e, extendPacket2 0xc0c0066⟩], [
      ⟨0, 1, extendPacket2 0x91c0000⟩,
      ⟨0, 3, extendPacket2 0x4c0000⟩,
      ⟨0, 4, extendPacket2 0x5020000⟩,
      ⟨0, 5, extendPacket2 0x4c0000⟩,
      ⟨1, 2, extendPacket2 0x2802⟩,
      ⟨1, 3, extendPacket2 0x4c0000⟩,
      ⟨1, 4, extendPacket2 0xd810000⟩,
      ⟨1, 5, extendPacket2 0x4c298c⟩,
      ⟨2, 3, extendPacket2 0x4c⟩,
      ⟨2, 5, extendPacket2 0x92c⟩,
      ⟨3, 4, extendPacket2 0x4c0000⟩,
      ⟨4, 5, extendPacket2 0x4c0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x440072, extendPacket2 0x300002, extendPacket2 0x50504b00⟩,
      ⟨extendPacket2 0x51007a, extendPacket2 0x10006, extendPacket2 0x2d003480⟩,
      ⟨extendPacket2 0x690042, extendPacket2 0xd000a, extendPacket2 0x1e04444⟩,
      ⟨extendPacket2 0x1b0073, extendPacket2 0xf000b, extendPacket2 0x4c801212⟩,
      ⟨extendPacket2 0x71004a, extendPacket2 0x11000e, extendPacket2 0x30300186⟩,
      ⟨extendPacket2 0x44005d, extendPacket2 0x300015, extendPacket2 0x2850⟩], [
      ⟨0, 1, extendPacket2 0x4f884aba⟩,
      ⟨0, 2, extendPacket2 0x4e363038⟩,
      ⟨0, 3, extendPacket2 0x4cf81098⟩,
      ⟨0, 4, extendPacket2 0x61b440d6⟩,
      ⟨0, 5, extendPacket2 0x50020000⟩,
      ⟨1, 2, extendPacket2 0x49d2802⟩,
      ⟨1, 3, extendPacket2 0x7804209⟩,
      ⟨1, 4, extendPacket2 0x4865⟩,
      ⟨2, 3, extendPacket2 0x351048c⟩,
      ⟨2, 4, extendPacket2 0x2162⟩,
      ⟨3, 4, extendPacket2 0x1c2⟩,
      ⟨3, 5, extendPacket2 0x1d30000⟩,
      ⟨4, 5, extendPacket2 0x1d30000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x7a0008, extendPacket2 0x60004, extendPacket2 0x34800780⟩,
      ⟨extendPacket2 0x420043, extendPacket2 0xa0003, extendPacket2 0x6060303⟩,
      ⟨extendPacket2 0x13004b, extendPacket2 0xb0007, extendPacket2 0x33000483⟩,
      ⟨extendPacket2 0x4a0008, extendPacket2 0xe0004, extendPacket2 0x1860000⟩], [
      ⟨0, 1, extendPacket2 0x7805280⟩,
      ⟨0, 2, extendPacket2 0x350a4589⟩,
      ⟨0, 3, extendPacket2 0x350a0000⟩,
      ⟨1, 2, extendPacket2 0x5025782⟩,
      ⟨2, 3, extendPacket2 0x19f0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x380039, extendPacket2 0xc0005, extendPacket2 0x2a802a80⟩,
      ⟨extendPacket2 0x520016, extendPacket2 0x120012, extendPacket2 0xc120a0a⟩,
      ⟨extendPacket2 0x79001e, extendPacket2 0x150016, extendPacket2 0x780208a⟩,
      ⟨extendPacket2 0x5a0039, extendPacket2 0x160005, extendPacket2 0x21120000⟩], [
      ⟨0, 1, extendPacket2 0x2d000a20⟩,
      ⟨0, 2, extendPacket2 0xe9c20a0⟩,
      ⟨0, 3, extendPacket2 0x28020000⟩,
      ⟨0, 4, extendPacket2 0x28020000⟩,
      ⟨1, 2, extendPacket2 0x5022f82⟩,
      ⟨1, 3, extendPacket2 0x780⟩,
      ⟨1, 4, extendPacket2 0x7800a20⟩,
      ⟨2, 3, extendPacket2 0x2820340⟩,
      ⟨2, 4, extendPacket2 0x19f20ec⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x230027, extendPacket2 0x30013, extendPacket2 0x3003004b⟩,
      ⟨extendPacket2 0x2b002f, extendPacket2 0x70017, extendPacket2 0x4803004b⟩,
      ⟨extendPacket2 0x610027, extendPacket2 0x90013, extendPacket2 0x78000000⟩], [
      ⟨0, 1, extendPacket2 0x7f80518c⟩,
      ⟨0, 2, extendPacket2 0x4b154105⟩,
      ⟨0, 3, extendPacket2 0x78000000⟩,
      ⟨1, 2, extendPacket2 0x5025002⟩,
      ⟨2, 4, extendPacket2 0x4c⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1491


namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 1491 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1491 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1491


namespace Levine.ChartWalshPrice.SignedPivot3_1491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 1491 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1491


namespace Levine.ChartWalshPrice.SignedPivot3_1491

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

end Levine.ChartWalshPrice.SignedPivot3_1491
