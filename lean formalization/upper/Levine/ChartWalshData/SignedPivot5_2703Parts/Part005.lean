import Levine.ChartWalshData.SignedPivot5_2703Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_2703

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet1_ok : packet1.valid 5 2703 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 5 2703 ledger0.rates packet1 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2703


namespace Levine.ChartWalshPrice.SignedPivot5_2703

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block1 : Section.Block 5 2703 := ⟨ledger0, packet1, ⟨packet1_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2703


namespace Levine.ChartWalshPrice.SignedPivot5_2703

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid1 : Section.Scores.paid block1 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2703


namespace Levine.ChartWalshPrice.SignedPivot5_2703

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 9 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 9 2 [0x12d012d00bd017c], 8, ![
    ⟨extendPacket2 0x1f201f2007200b1, extendPacket2 0x1822182260227c01⟩,
    ⟨extendPacket2 0xb100b100b101f2, extendPacket2 0x7c017c017c011822⟩,
    ⟨extendPacket2 0x24002400240024, extendPacket2 0x7828782878287828⟩,
    ⟨extendPacket2 0x10001001900190, extendPacket2 0x4000478047804⟩,
    ⟨extendPacket2 0x400040004001c0, extendPacket2 0x610061006107e10⟩,
    ⟨extendPacket2 0x1e001e001e00060, extendPacket2 0x7e407e407e400640⟩,
    ⟨extendPacket2 0x80008000880080, extendPacket2 0x2900290056802900⟩,
    ⟨extendPacket2 0x108010801000108, extendPacket2 0x2e802e8051002e80⟩], [
    ⟨16, [
      ⟨extendPacket2 0x24002400240024, extendPacket2 0x4000400040004, extendPacket2 0x5028502878007800⟩,
      ⟨extendPacket2 0x12001201e20062, extendPacket2 0x2100210009000a, extendPacket2 0x6060606018066006⟩,
      ⟨extendPacket2 0x1a001a001c60046, extendPacket2 0x300030000d000e, extendPacket2 0x2850285060061806⟩,
      ⟨extendPacket2 0x135013500240024, extendPacket2 0x36003600040004, extendPacket2 0x1818181800000000⟩], [
      ⟨0, 1, extendPacket2 0x7800780019807800⟩,
      ⟨0, 2, extendPacket2 0x9e109e128026180⟩,
      ⟨0, 3, extendPacket2 0x49a87800⟩,
      ⟨0, 4, extendPacket2 0x1061106100000000⟩,
      ⟨0, 5, extendPacket2 0x1b501b5000000000⟩,
      ⟨0, 7, extendPacket2 0x1b501b5000000000⟩,
      ⟨1, 2, extendPacket2 0x4498449831822802⟩,
      ⟨1, 3, extendPacket2 0x31822828⟩,
      ⟨1, 4, extendPacket2 0x2ad22ad200000000⟩,
      ⟨1, 5, extendPacket2 0x4982498200000000⟩,
      ⟨1, 7, extendPacket2 0x1b501b5000000000⟩,
      ⟨2, 3, extendPacket2 0x86709b5⟩,
      ⟨2, 4, extendPacket2 0x4fb04fb00000000⟩,
      ⟨2, 5, extendPacket2 0x2a002a00000000⟩,
      ⟨4, 5, extendPacket2 0x9cb09cb00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1a201a2001601e4, extendPacket2 0x19001900150014, extendPacket2 0x1212121206180618⟩,
      ⟨extendPacket2 0x137013701a201a2, extendPacket2 0x1f001f0019001a, extendPacket2 0x1818181806060606⟩,
      ⟨extendPacket2 0x26002601370137, extendPacket2 0x2d002d001f001f, extendPacket2 0xa0a0a0a001e001e⟩], [
      ⟨0, 1, extendPacket2 0x31a831a86d36002a⟩,
      ⟨0, 2, extendPacket2 0x318231822802002a⟩,
      ⟨0, 3, extendPacket2 0xd4e⟩,
      ⟨0, 4, extendPacket2 0x2a002a060102d0⟩,
      ⟨0, 5, extendPacket2 0x2a002a00000000⟩,
      ⟨0, 6, extendPacket2 0x63500000⟩,
      ⟨0, 7, extendPacket2 0x1b50⟩,
      ⟨1, 2, extendPacket2 0x2a002a2828099f⟩,
      ⟨1, 3, extendPacket2 0xc9c0000⟩,
      ⟨1, 4, extendPacket2 0xd1a0d1a02d004d1⟩,
      ⟨1, 5, extendPacket2 0xd1a0d1a00000000⟩,
      ⟨1, 6, extendPacket2 0x63500000⟩,
      ⟨1, 7, extendPacket2 0x1b50⟩,
      ⟨2, 3, extendPacket2 0x84d099f⟩,
      ⟨2, 4, extendPacket2 0x2fa02fa06010601⟩,
      ⟨2, 5, extendPacket2 0x2a002a00000000⟩,
      ⟨3, 4, extendPacket2 0x2d002d0⟩,
      ⟨4, 5, extendPacket2 0x601060100000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2703
