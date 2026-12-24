import Levine.ChartWalshData.SignedPivot4_3752Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_3752

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3752 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3752 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3752


namespace Levine.ChartWalshPrice.SignedPivot4_3752

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 3752 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3752


namespace Levine.ChartWalshPrice.SignedPivot4_3752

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

end Levine.ChartWalshPrice.SignedPivot4_3752


namespace Levine.ChartWalshPrice.SignedPivot4_3752

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 8 3 0

def packet1 : Section.Packet :=
  ⟨3, masks 8 3 [0x51009100d40011009700b600560057, 0x8e008e009a00ee00d9003800180019], 6, ![
    ⟨extendPacket1 0x2a002a00b100e200e200d900d900e2, extendPacket1 0x198219824421720272023ec13ec17202⟩,
    ⟨extendPacket1 0xf400f400e2006c0011002a00e20011, extendPacket1 0x6c086c08720202985541198272025541⟩,
    ⟨extendPacket1 0x110011002000d10048004000800080, extendPacket1 0x55415541006441417a84050411041104⟩,
    ⟨extendPacket1 0x88004000f40048003c0098003c003c, extendPacket1 0x6e8405046c087a8407886e9007880788⟩,
    ⟨extendPacket1 0x500060009000a0006800f400580058, extendPacket1 0x5100560111011607ae06c087a907a90⟩,
    ⟨extendPacket1 0xa8009800c800c0009000a800a000a0, extendPacket1 0x6ee06e906b80140011106ee011601160⟩], [
    ⟨16, [
      ⟨extendPacket1 0x2a0011009100c600cf0041000700cf, extendPacket1 0x100040005000b000b0009000b000b, extendPacket1 0x198055004444001e208a5050414120c1⟩,
      ⟨extendPacket1 0x110051001600cc00c20001008100c9, extendPacket1 0x4000c000a00120015000d00110016, extendPacket1 0x41415005140a019822221111441120c1⟩,
      ⟨extendPacket1 0xcf000a0001000a001c0007000100cf, extendPacket1 0x7001900150019001c00130015000b, extendPacket1 0x208a01865005018602a8414105500000⟩,
      ⟨extendPacket1 0x41001b001700c600cf0041000700cf, extendPacket1 0x14001d001f000b000b0009000b000b, extendPacket1 0x50500483004b00000000000000000000⟩,
      ⟨extendPacket1 0x60011009100c600cf0041000700cf, extendPacket1 0x1b00040005000b000b0009000b000b, extendPacket1 0x1e0000000000000000000000000000⟩,
      ⟨extendPacket1 0xc90011009100c600cf0041000700cf, extendPacket1 0x1c00040005000b000b0009000b000b, extendPacket1 0x28050000000000000000000000000000⟩], [
      ⟨0, 1, extendPacket1 0x25a40000743f56bb3326066d00610061⟩,
      ⟨0, 2, extendPacket1 0x143e04af000043283293100315ea2208⟩,
      ⟨0, 3, extendPacket1 0x82e1124642d4209213f546713612290⟩,
      ⟨0, 4, extendPacket1 0x11318194482020e202644d7124d2208⟩,
      ⟨1, 2, extendPacket1 0x82e0146107343a41300058800000061⟩,
      ⟨1, 3, extendPacket1 0x202c4503581116bc00ac530c43250061⟩,
      ⟨1, 4, extendPacket1 0x693c0c461182029a000001b542090061⟩,
      ⟨1, 5, extendPacket1 0x91800000000000000000000⟩,
      ⟨2, 3, extendPacket1 0x1b50146046841aa039b00b311820282⟩,
      ⟨2, 4, extendPacket1 0x117110030044000000000000111b0000⟩,
      ⟨3, 4, extendPacket1 0x11301460409008c00ac440500000282⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3752
