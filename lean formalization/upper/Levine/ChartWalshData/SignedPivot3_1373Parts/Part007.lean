import Levine.ChartWalshData.SignedPivot3_1373Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 7 2 [0x4e004e004a0042], 6, ![
    ⟨extendPacket3 0x11001100110011, extendPacket3 0x5501550155015501⟩,
    ⟨extendPacket3 0x520052004c0034, extendPacket3 0x2202220243c87918⟩,
    ⟨extendPacket3 0x44004400520008, extendPacket3 0x3c483c4822027f80⟩,
    ⟨extendPacket3 0x68006800680010, extendPacket3 0x3a843a843a840054⟩,
    ⟨extendPacket3 0x30003000300030, extendPacket3 0x160016001600160⟩,
    ⟨extendPacket3 0x78007800780052, extendPacket3 0x3ad03ad03ad02202⟩], [
    ⟨16, [
      ⟨extendPacket3 0x10001000f0001, extendPacket3 0x29002900070009, extendPacket3 0x505050504830055⟩,
      ⟨extendPacket3 0x6000600050009, extendPacket3 0x2e002e001b000d, extendPacket3 0x1e001e05050055⟩,
      ⟨extendPacket3 0xb000b000a0001, extendPacket3 0x330033001c0009, extendPacket3 0x483048301860000⟩,
      ⟨extendPacket3 0xc000c000f0001, extendPacket3 0x34003400070009, extendPacket3 0x198019800000000⟩], [
      ⟨0, 1, extendPacket3 0x61f061f13220da0⟩,
      ⟨0, 2, extendPacket3 0x11441144061f0921⟩,
      ⟨0, 3, extendPacket3 0x17b717b7049d0000⟩,
      ⟨0, 4, extendPacket3 0x159015904010000⟩,
      ⟨1, 2, extendPacket3 0x287a287a03370534⟩,
      ⟨1, 3, extendPacket3 0x2896289612970000⟩,
      ⟨1, 4, extendPacket3 0x216021602820000⟩,
      ⟨1, 5, extendPacket3 0x78007800000000⟩,
      ⟨2, 3, extendPacket3 0x30ef30ef021e0064⟩,
      ⟨2, 4, extendPacket3 0x4090409021e0000⟩,
      ⟨3, 4, extendPacket3 0x282028200000000⟩,
      ⟨3, 5, extendPacket3 0x78007800000000⟩,
      ⟨4, 5, extendPacket3 0x94009400000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x7000700010005, extendPacket3 0x700070029001b, extendPacket3 0x30303030505002d⟩,
      ⟨extendPacket3 0xa000a000e000d, extendPacket3 0x1a001a002e001f, extendPacket3 0x18601860186002d⟩,
      ⟨extendPacket3 0xd000d000b0005, extendPacket3 0x1d001d0035001b, extendPacket3 0x285028504830000⟩], [
      ⟨0, 1, extendPacket3 0x61f061f13220da0⟩,
      ⟨0, 2, extendPacket3 0x11441144061f0921⟩,
      ⟨0, 3, extendPacket3 0x17b717b7049d0000⟩,
      ⟨0, 4, extendPacket3 0x159015904010000⟩,
      ⟨1, 2, extendPacket3 0xe030e0303370528⟩,
      ⟨1, 3, extendPacket3 0xa9e0a9e12970000⟩,
      ⟨1, 4, extendPacket3 0x216021602820000⟩,
      ⟨2, 3, extendPacket3 0x16961696021e0064⟩,
      ⟨2, 4, extendPacket3 0x21e0064⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x7e007e00110011, extendPacket3 0xe000e00010001, extendPacket3 0x208a208a55005500⟩,
      ⟨extendPacket3 0x210021007c0008, extendPacket3 0x11001100120004, extendPacket3 0x1441144102a86180⟩,
      ⟨extendPacket3 0x73007300040025, extendPacket3 0x13001300320003, extendPacket3 0x6600660050282409⟩,
      ⟨extendPacket3 0x650065004c002d, extendPacket3 0x15001500020007, extendPacket3 0x2828282803481089⟩,
      ⟨extendPacket3 0x370037005d0011, extendPacket3 0x17001700030001, extendPacket3 0x4803480304c80000⟩,
      ⟨extendPacket3 0x58005800110011, extendPacket3 0x18001800010001, extendPacket3 0x10a410a400000000⟩,
      ⟨extendPacket3 0x49004900110011, extendPacket3 0x19001900010001, extendPacket3 0x2244224400000000⟩], [
      ⟨0, 1, extendPacket3 0x61f061f44ec3482⟩,
      ⟨0, 2, extendPacket3 0x715b715b000051a9⟩,
      ⟨0, 3, extendPacket3 0x216021600000000⟩,
      ⟨0, 4, extendPacket3 0x78007811440000⟩,
      ⟨0, 5, extendPacket3 0x50640000⟩,
      ⟨1, 2, extendPacket3 0x81c081c0000208a⟩,
      ⟨1, 3, extendPacket3 0x282028218010000⟩,
      ⟨1, 4, extendPacket3 0x216021643460000⟩,
      ⟨1, 5, extendPacket3 0x86c0000⟩,
      ⟨2, 3, extendPacket3 0x1089108900000000⟩,
      ⟨2, 4, extendPacket3 0x213f213f00000000⟩,
      ⟨3, 4, extendPacket3 0x2fa02fa00000000⟩,
      ⟨4, 5, extendPacket3 0xe40000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x110011003a003c, extendPacket3 0x10001000c0006, extendPacket3 0x5500550018060618⟩,
      ⟨extendPacket3 0x4400440024000c, extendPacket3 0x40004000a0016, extendPacket3 0x30483048780002d0⟩,
      ⟨extendPacket3 0x5500550035002c, extendPacket3 0x50005000b000e, extendPacket3 0x48484848280504c8⟩,
      ⟨extendPacket3 0x680068002b003c, extendPacket3 0x80008000d0006, extendPacket3 0x2a802a8048030000⟩,
      ⟨extendPacket3 0x790079003a003c, extendPacket3 0x90009000c0006, extendPacket3 0x780078000000000⟩], [
      ⟨0, 1, extendPacket3 0x40950000⟩,
      ⟨0, 2, extendPacket3 0x5878587871230000⟩,
      ⟨0, 3, extendPacket3 0x7aa07aa009c0528⟩,
      ⟨1, 2, extendPacket3 0x1b50000⟩,
      ⟨1, 3, extendPacket3 0x101501a9⟩,
      ⟨2, 3, extendPacket3 0x28022802009c01a9⟩,
      ⟨2, 4, extendPacket3 0x282⟩,
      ⟨3, 4, extendPacket3 0x1d1⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x3a003a00680019, extendPacket3 0xa000a00080005, extendPacket3 0x180618062a802a80⟩,
      ⟨extendPacket3 0x16001600760035, extendPacket3 0x60006000e000b, extendPacket3 0x1e001e000a0a2805⟩,
      ⟨extendPacket3 0x2b002b006d003d, extendPacket3 0xb000b0013000f, extendPacket3 0x483048302a80285⟩,
      ⟨extendPacket3 0x3d003d00620019, extendPacket3 0xd000d00140005, extendPacket3 0x285028522220000⟩], [
      ⟨0, 1, extendPacket3 0x2417241713be0da0⟩,
      ⟨0, 2, extendPacket3 0x2417241700000921⟩,
      ⟨0, 3, extendPacket3 0x216021600000000⟩,
      ⟨0, 4, extendPacket3 0x41200000⟩,
      ⟨1, 2, extendPacket3 0x26012601206e2fb4⟩,
      ⟨1, 3, extendPacket3 0x229c229c388b2802⟩,
      ⟨1, 4, extendPacket3 0x41bc0000⟩,
      ⟨2, 3, extendPacket3 0x3e943e942802029e⟩,
      ⟨2, 4, extendPacket3 0x206e0000⟩]⟩,
    ⟨8, [
      ⟨extendPacket3 0x430043001e0004, extendPacket3 0x3000300060012, extendPacket3 0x3300330061804848⟩,
      ⟨extendPacket3 0x62006200790024, extendPacket3 0x1200120009000a, extendPacket3 0x2222222261804848⟩,
      ⟨extendPacket3 0x740074001e0004, extendPacket3 0x14001400060012, extendPacket3 0x528052800000000⟩,
      ⟨extendPacket3 0x260026001e0004, extendPacket3 0x16001600060012, extendPacket3 0x140a140a00000000⟩], [
      ⟨0, 1, extendPacket3 0x528052843a20000⟩,
      ⟨0, 2, extendPacket3 0x2066206663280000⟩,
      ⟨0, 3, extendPacket3 0x1602160241204120⟩,
      ⟨0, 4, extendPacket3 0x1144114400005000⟩,
      ⟨1, 2, extendPacket3 0x26e026e22940000⟩,
      ⟨1, 3, extendPacket3 0x2820888⟩,
      ⟨1, 4, extendPacket3 0x227022700000181d⟩,
      ⟨2, 3, extendPacket3 0x1602160222080000⟩,
      ⟨2, 4, extendPacket3 0x121012100000000⟩,
      ⟨3, 4, extendPacket3 0x1d1⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet3_ok : packet3.valid 3 1373 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1373 ledger0.rates packet3 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block3 : Section.Block 3 1373 := ⟨ledger0, packet3, ⟨packet3_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373


namespace Levine.ChartWalshPrice.SignedPivot3_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid3 : Section.Scores.paid block3 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1373
