import Levine.ChartWalshData.SignedPivot4_1934Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_1934

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 1934 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1934


namespace Levine.ChartWalshPrice.SignedPivot4_1934

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 1934 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x74007400f20026, 0x7a007a00d400bb], 6, ![
    ⟨extendPacket0 0x31003100510051, extendPacket0 0x5401540141414141⟩,
    ⟨extendPacket0 0x3a003a000800f2, extendPacket0 0x18b218b27f805922⟩,
    ⟨extendPacket0 0x50005000720090, extendPacket0 0x1414141473222a04⟩,
    ⟨extendPacket0 0xac00ac009000a4, extendPacket0 0x2ca82ca82a045328⟩,
    ⟨extendPacket0 0x60006000a40040, extendPacket0 0x1540154053281410⟩,
    ⟨extendPacket0 0x80008000c00088, extendPacket0 0x2a002a003e105580⟩], [
    ⟨16, [
      ⟨extendPacket0 0xa000a007a0011, extendPacket0 0x16001600060011, extendPacket0 0x1806180608a24411⟩,
      ⟨extendPacket0 0xba00ba001f00b2, extendPacket0 0x220022001f0012, extendPacket0 0x2222222204834422⟩,
      ⟨extendPacket0 0xe100e100b200e3, extendPacket0 0x25002500240013, extendPacket0 0x280528050c120033⟩,
      ⟨extendPacket0 0x2c002c00e30011, extendPacket0 0x28002800250011, extendPacket0 0x2a802a800330000⟩,
      ⟨extendPacket0 0x1d001d007a0011, extendPacket0 0x29002900060011, extendPacket0 0x1089108900000000⟩], [
      ⟨0, 1, extendPacket0 0xa800a800785503b⟩,
      ⟨0, 2, extendPacket0 0x1047104700000000⟩,
      ⟨0, 3, extendPacket0 0x324f324f018b0000⟩,
      ⟨0, 4, extendPacket0 0x1a1140a⟩,
      ⟨0, 5, extendPacket0 0x3150000⟩,
      ⟨1, 2, extendPacket0 0x467046700000000⟩,
      ⟨1, 3, extendPacket0 0xa200a2004900000⟩,
      ⟨1, 4, extendPacket0 0x1e161e1625a70490⟩,
      ⟨1, 5, extendPacket0 0x327332730c040000⟩,
      ⟨2, 3, extendPacket0 0x22222222018b0000⟩,
      ⟨2, 4, extendPacket0 0x16001620960000⟩,
      ⟨2, 5, extendPacket0 0x16001601a10000⟩,
      ⟨3, 5, extendPacket0 0xa200a2000000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xe000e000080007, extendPacket0 0x3000300002000b, extendPacket0 0x330033001e000348⟩,
      ⟨extendPacket0 0xeb00eb00e200e4, extendPacket0 0x330033000c0018, extendPacket0 0x1122112218060330⟩,
      ⟨extendPacket0 0xb000b000ea00b5, extendPacket0 0x340034000e0019, extendPacket0 0x2244224406060078⟩,
      ⟨extendPacket0 0xbb00bb00080007, extendPacket0 0x3700370002000b, extendPacket0 0x66006600000000⟩], [
      ⟨0, 1, extendPacket0 0x141c141c0000197c⟩,
      ⟨0, 2, extendPacket0 0x16001600000a0a⟩,
      ⟨0, 4, extendPacket0 0x140014000001150⟩,
      ⟨1, 2, extendPacket0 0xe470e47140a0000⟩,
      ⟨1, 3, extendPacket0 0x1d15020c⟩,
      ⟨1, 4, extendPacket0 0x14001400000082c⟩,
      ⟨2, 3, extendPacket0 0x222222220b810000⟩,
      ⟨2, 4, extendPacket0 0xa0a⟩,
      ⟨2, 5, extendPacket0 0xa0a0a0a00000000⟩,
      ⟨3, 4, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0xb000b00510056, extendPacket0 0x300030001000a, extendPacket0 0x4411441141410a0a⟩,
      ⟨extendPacket0 0x51005100bb00ea, extendPacket0 0x110011000f0026, extendPacket0 0x4141414142420606⟩,
      ⟨extendPacket0 0x10001001700bc, extendPacket0 0x150015001d002c, extendPacket0 0x550055003030c0c⟩], [
      ⟨0, 1, extendPacket0 0x4001400142540000⟩,
      ⟨0, 2, extendPacket0 0x140a140a43f50000⟩,
      ⟨0, 3, extendPacket0 0x41410000⟩,
      ⟨0, 4, extendPacket0 0x540b540b01a10000⟩,
      ⟨1, 2, extendPacket0 0x10511051002a0806⟩,
      ⟨1, 3, extendPacket0 0x109a⟩,
      ⟨1, 4, extendPacket0 0x141c141c22221420⟩,
      ⟨1, 5, extendPacket0 0x2a⟩,
      ⟨2, 3, extendPacket0 0x20c⟩,
      ⟨2, 4, extendPacket0 0x140014020960000⟩,
      ⟨2, 5, extendPacket0 0xa0a⟩,
      ⟨3, 4, extendPacket0 0x1420⟩,
      ⟨3, 5, extendPacket0 0x2a⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x50005000b30051, extendPacket0 0x40004000d0001, extendPacket0 0x1414141418064141⟩,
      ⟨extendPacket0 0xea00ea00ba00bb, extendPacket0 0x26002600260027, extendPacket0 0x606060612124444⟩,
      ⟨extendPacket0 0x160016000900ed, extendPacket0 0x2a002a002b002d, extendPacket0 0x121212120a140505⟩], [
      ⟨0, 1, extendPacket0 0x120440e0⟩,
      ⟨0, 2, extendPacket0 0x29e4141⟩,
      ⟨0, 3, extendPacket0 0x1a1⟩,
      ⟨0, 5, extendPacket0 0x140a140a029e4141⟩,
      ⟨1, 2, extendPacket0 0x1e161e160a0a020c⟩,
      ⟨1, 3, extendPacket0 0x3853385312041a90⟩,
      ⟨1, 4, extendPacket0 0x1420⟩,
      ⟨1, 5, extendPacket0 0x28282828180e0000⟩,
      ⟨2, 3, extendPacket0 0x29e0806⟩,
      ⟨2, 5, extendPacket0 0xa1c0a1c029e0000⟩,
      ⟨3, 4, extendPacket0 0x1420⟩,
      ⟨3, 5, extendPacket0 0xa200a20029e0000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1934


namespace Levine.ChartWalshPrice.SignedPivot4_1934

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 1934 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 1934 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1934


namespace Levine.ChartWalshPrice.SignedPivot4_1934

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block0 : Section.Block 4 1934 := ⟨ledger0, packet0, ⟨packet0_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1934
