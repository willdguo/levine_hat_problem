import Levine.ChartWalshData.SignedPivot3_1310Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket8 := widen 7 1 0

def packet8 : Section.Packet :=
  ⟨1, masks 7 1 [0x3d003f], 6, ![
    ⟨extendPacket8 0x2a0011, extendPacket8 0x18c25501⟩,
    ⟨extendPacket8 0x110022, extendPacket8 0x55016742⟩,
    ⟨extendPacket8 0x3c003c, extendPacket8 0x6880688⟩,
    ⟨extendPacket8 0x400040, extendPacket8 0x50045004⟩,
    ⟨extendPacket8 0x580058, extendPacket8 0x2fd02fd0⟩,
    ⟨extendPacket8 0x680068, extendPacket8 0x2ea02ea0⟩], [
    ⟨16, [
      ⟨extendPacket8 0x2a0011, extendPacket8 0x10001, extendPacket8 0x10c25500⟩,
      ⟨extendPacket8 0x11000f, extendPacket8 0x20007, extendPacket8 0x55003003⟩,
      ⟨extendPacket8 0x510051, extendPacket8 0xa0009, extendPacket8 0x5050505⟩,
      ⟨extendPacket8 0x2007a, extendPacket8 0x290012, extendPacket8 0x44444092⟩,
      ⟨extendPacket8 0xb0009, extendPacket8 0x330019, extendPacket8 0x4832094⟩], [
      ⟨0, 1, extendPacket8 0x15c7546b⟩,
      ⟨0, 2, extendPacket8 0x6011595⟩,
      ⟨0, 3, extendPacket8 0x40ed043b⟩,
      ⟨0, 4, extendPacket8 0x1ab5050⟩,
      ⟨0, 5, extendPacket8 0x12d70000⟩,
      ⟨1, 2, extendPacket8 0x25a2⟩,
      ⟨1, 3, extendPacket8 0x452d2349⟩,
      ⟨1, 4, extendPacket8 0x46b2032⟩,
      ⟨1, 5, extendPacket8 0x40050000⟩,
      ⟨2, 3, extendPacket8 0x4830282⟩,
      ⟨3, 4, extendPacket8 0x1057⟩,
      ⟨3, 5, extendPacket8 0x10070000⟩]⟩,
    ⟨16, [
      ⟨extendPacket8 0x70006, extendPacket8 0x7001e, extendPacket8 0x4b001e⟩,
      ⟨extendPacket8 0x9000a, extendPacket8 0x1a002a, extendPacket8 0x550066⟩,
      ⟨extendPacket8 0xe000c, extendPacket8 0x1d0034, extendPacket8 0x1e0078⟩], [
      ⟨0, 1, extendPacket8 0x15c70740⟩,
      ⟨0, 2, extendPacket8 0x4d11604⟩,
      ⟨0, 3, extendPacket8 0x10ef0000⟩,
      ⟨0, 4, extendPacket8 0x11fe1144⟩,
      ⟨0, 5, extendPacket8 0x1116⟩,
      ⟨1, 2, extendPacket8 0x10bd06eb⟩,
      ⟨1, 3, extendPacket8 0x10070000⟩,
      ⟨1, 4, extendPacket8 0x1055037b⟩,
      ⟨1, 5, extendPacket8 0x1ab⟩,
      ⟨2, 3, extendPacket8 0x10bd10bd⟩,
      ⟨2, 4, extendPacket8 0xba0282⟩,
      ⟨2, 5, extendPacket8 0xb8⟩,
      ⟨3, 4, extendPacket8 0x1057⟩,
      ⟨3, 5, extendPacket8 0x10bd⟩,
      ⟨4, 5, extendPacket8 0xb8⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x540064, extendPacket8 0x240014, extendPacket8 0x28282850⟩,
      ⟨extendPacket8 0x630075, extendPacket8 0x130015, extendPacket8 0x22117800⟩,
      ⟨extendPacket8 0x23002b, extendPacket8 0x1b001b, extendPacket8 0x30034092⟩,
      ⟨extendPacket8 0x240079, extendPacket8 0x1c0021, extendPacket8 0x18181980⟩,
      ⟨extendPacket8 0x42004a, extendPacket8 0x210022, extendPacket8 0x22220942⟩], [
      ⟨0, 1, extendPacket8 0x11fe3636⟩,
      ⟨0, 2, extendPacket8 0x10555710⟩,
      ⟨0, 3, extendPacket8 0x8320000⟩,
      ⟨0, 4, extendPacket8 0x29131116⟩,
      ⟨0, 5, extendPacket8 0x8321116⟩,
      ⟨1, 2, extendPacket8 0x2820590⟩,
      ⟨1, 3, extendPacket8 0x439526a⟩,
      ⟨1, 4, extendPacket8 0x520bf3⟩,
      ⟨1, 5, extendPacket8 0x3c3⟩,
      ⟨2, 3, extendPacket8 0x4390282⟩,
      ⟨2, 4, extendPacket8 0x225a02d0⟩,
      ⟨2, 5, extendPacket8 0x2380282⟩,
      ⟨3, 4, extendPacket8 0x20300052⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x320054, extendPacket8 0x190024, extendPacket8 0x60062828⟩,
      ⟨extendPacket8 0x350005, extendPacket8 0x1e002d, extendPacket8 0x28050c21⟩,
      ⟨extendPacket8 0x680022, extendPacket8 0x200002, extendPacket8 0x2a806600⟩,
      ⟨extendPacket8 0x79002d, extendPacket8 0x220005, extendPacket8 0x61804209⟩,
      ⟨extendPacket8 0x130054, extendPacket8 0x2b0024, extendPacket8 0x3030000⟩], [
      ⟨0, 1, extendPacket8 0x9234654⟩,
      ⟨0, 2, extendPacket8 0x860443c⟩,
      ⟨0, 3, extendPacket8 0x488d043b⟩,
      ⟨0, 4, extendPacket8 0x28020862⟩,
      ⟨0, 5, extendPacket8 0xa0a043b⟩,
      ⟨1, 2, extendPacket8 0x12852060⟩,
      ⟨1, 3, extendPacket8 0x41140268⟩,
      ⟨1, 4, extendPacket8 0x40050000⟩,
      ⟨1, 5, extendPacket8 0x40052208⟩,
      ⟨2, 3, extendPacket8 0x12850282⟩,
      ⟨2, 4, extendPacket8 0x20620862⟩,
      ⟨2, 5, extendPacket8 0xa0a⟩,
      ⟨3, 4, extendPacket8 0x862⟩,
      ⟨3, 5, extendPacket8 0xb8⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x50003, extendPacket8 0x2e0033, extendPacket8 0xc0c3300⟩,
      ⟨extendPacket8 0xc001e, extendPacket8 0x340006, extendPacket8 0x7806180⟩,
      ⟨extendPacket8 0x16007c, extendPacket8 0x5000c, extendPacket8 0xa0a5280⟩,
      ⟨extendPacket8 0x7b0003, extendPacket8 0xb0033, extendPacket8 0x1860000⟩], [
      ⟨0, 1, extendPacket8 0x49267258⟩,
      ⟨0, 2, extendPacket8 0xa0a1116⟩,
      ⟨0, 3, extendPacket8 0x48375002⟩,
      ⟨0, 4, extendPacket8 0x1144⟩,
      ⟨0, 5, extendPacket8 0x8881116⟩,
      ⟨1, 2, extendPacket8 0x11ac22b0⟩,
      ⟨1, 3, extendPacket8 0x5280000⟩,
      ⟨1, 4, extendPacket8 0x5282208⟩,
      ⟨1, 5, extendPacket8 0x11162208⟩,
      ⟨2, 3, extendPacket8 0x10bd0282⟩,
      ⟨2, 4, extendPacket8 0x2820000⟩,
      ⟨2, 5, extendPacket8 0xa0a0000⟩,
      ⟨3, 5, extendPacket8 0x10070000⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x2d0033, extendPacket8 0x60003, extendPacket8 0x42093003⟩,
      ⟨extendPacket8 0x7c0018, extendPacket8 0xc0018, extendPacket8 0x408c3300⟩,
      ⟨extendPacket8 0x6d0017, extendPacket8 0xe001f, extendPacket8 0x2850303⟩], [
      ⟨0, 1, extendPacket8 0x631c⟩,
      ⟨0, 2, extendPacket8 0x113⟩,
      ⟨0, 3, extendPacket8 0x5111⟩,
      ⟨0, 4, extendPacket8 0x1005⟩,
      ⟨1, 2, extendPacket8 0xba0282⟩,
      ⟨1, 3, extendPacket8 0x40057123⟩,
      ⟨1, 4, extendPacket8 0x208a⟩,
      ⟨2, 3, extendPacket8 0x2380000⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x470062, extendPacket8 0xf000a, extendPacket8 0x3032244⟩,
      ⟨extendPacket8 0x720073, extendPacket8 0x11000b, extendPacket8 0x21122244⟩,
      ⟨extendPacket8 0x490062, extendPacket8 0x12000a, extendPacket8 0x22110000⟩], [
      ⟨0, 1, extendPacket8 0x1437258⟩,
      ⟨0, 2, extendPacket8 0x2820000⟩,
      ⟨0, 3, extendPacket8 0xba4114⟩,
      ⟨0, 4, extendPacket8 0x219b0000⟩,
      ⟨1, 2, extendPacket8 0x1110000⟩,
      ⟨1, 3, extendPacket8 0x1115111⟩,
      ⟨1, 4, extendPacket8 0x21730000⟩,
      ⟨2, 3, extendPacket8 0x2820000⟩,
      ⟨2, 4, extendPacket8 0x2820000⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x4e004f, extendPacket8 0x15000f, extendPacket8 0x19820c1⟩,
      ⟨extendPacket8 0x750049, extendPacket8 0x160011, extendPacket8 0x181820c1⟩,
      ⟨extendPacket8 0x18004f, extendPacket8 0x18000f, extendPacket8 0x19800000⟩], [
      ⟨0, 1, extendPacket8 0x58d80141⟩,
      ⟨0, 2, extendPacket8 0x8880113⟩,
      ⟨0, 3, extendPacket8 0x58300113⟩,
      ⟨0, 4, extendPacket8 0x1110141⟩,
      ⟨1, 2, extendPacket8 0x11ac23f1⟩,
      ⟨1, 3, extendPacket8 0x5282349⟩,
      ⟨1, 4, extendPacket8 0x522349⟩,
      ⟨2, 3, extendPacket8 0x4830282⟩,
      ⟨2, 4, extendPacket8 0x282⟩]⟩,
    ⟨8, [
      ⟨extendPacket8 0x3b006b, extendPacket8 0x30013, extendPacket8 0x48030c12⟩,
      ⟨extendPacket8 0x1f0046, extendPacket8 0x1f0016, extendPacket8 0x4830c12⟩,
      ⟨extendPacket8 0x28006b, extendPacket8 0x280013, extendPacket8 0x4c800000⟩], [
      ⟨0, 1, extendPacket8 0x19cc023a⟩,
      ⟨0, 2, extendPacket8 0x4830712⟩,
      ⟨0, 3, extendPacket8 0x588a0000⟩,
      ⟨0, 4, extendPacket8 0x1ab0830⟩,
      ⟨0, 5, extendPacket8 0x8880000⟩,
      ⟨1, 2, extendPacket8 0x4830113⟩,
      ⟨1, 3, extendPacket8 0x543b0000⟩,
      ⟨1, 4, extendPacket8 0x46b0000⟩,
      ⟨1, 5, extendPacket8 0x44860000⟩,
      ⟨2, 3, extendPacket8 0x4830000⟩,
      ⟨2, 4, extendPacket8 0x830⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet8_ok : packet8.valid 3 1310 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 1310 ledger0.rates packet8 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block8 : Section.Block 3 1310 := ⟨ledger0, packet8, ⟨packet8_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310


namespace Levine.ChartWalshPrice.SignedPivot3_1310

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem paid8 : Section.Scores.paid block8 = true :=
  by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1310
