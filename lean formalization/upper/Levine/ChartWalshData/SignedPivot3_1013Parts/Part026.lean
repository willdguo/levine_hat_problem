import Levine.ChartWalshData.SignedPivot3_1013Parts.Part025

namespace Levine.ChartWalshPrice.SignedPivot3_1013

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket3 := widen 7 2 0

def packet3 : Section.Packet :=
  ⟨2, masks 7 2 [0x19001900420051], 6, ![
    ⟨extendPacket3 0x62006200110022, extendPacket3 0x6902690255416306⟩,
    ⟨extendPacket3 0x7c007c00240074, extendPacket3 0x88808887d187708⟩,
    ⟨extendPacket3 0x11001100080008, extendPacket3 0x554155417f807f80⟩,
    ⟨extendPacket3 0x40004000100011, extendPacket3 0xa040a0400145541⟩,
    ⟨extendPacket3 0x20002000200020, extendPacket3 0x560056005600560⟩,
    ⟨extendPacket3 0x58005800620050, extendPacket3 0x7590759069020a10⟩], [
    ⟨16, [
      ⟨extendPacket3 0x1e001e00090011, extendPacket3 0x30003000d0008, extendPacket3 0x208a208a22445500⟩,
      ⟨extendPacket3 0x110011007b0076, extendPacket3 0x4000400250013, extendPacket3 0x1441144142421122⟩,
      ⟨extendPacket3 0x7300730072007e, extendPacket3 0x5000500280017, extendPacket3 0x3003300360064422⟩,
      ⟨extendPacket3 0x2000200770011, extendPacket3 0x19001900330008, extendPacket3 0x660066000330000⟩,
      ⟨extendPacket3 0x1c001c007f0011, extendPacket3 0x1a001a00370008, extendPacket3 0x2a802a800330000⟩], [
      ⟨0, 1, extendPacket3 0x292f292f20965500⟩,
      ⟨0, 2, extendPacket3 0x3003300341414422⟩,
      ⟨0, 3, extendPacket3 0xb390b3940f645e8⟩,
      ⟨0, 4, extendPacket3 0x61006100004141⟩,
      ⟨0, 5, extendPacket3 0x4a904a901ca0000⟩,
      ⟨1, 2, extendPacket3 0x152015221210502⟩,
      ⟨1, 3, extendPacket3 0xa0a0a0a00001770⟩,
      ⟨1, 4, extendPacket3 0xf900f900001441⟩,
      ⟨1, 5, extendPacket3 0x25940000⟩,
      ⟨2, 3, extendPacket3 0x450045003370350⟩,
      ⟨2, 4, extendPacket3 0x450045000610061⟩,
      ⟨2, 5, extendPacket3 0x6290000⟩,
      ⟨3, 5, extendPacket3 0x1ab01ab01b70000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x46004600110019, extendPacket3 0x2300230001000c, extendPacket3 0x140a140a41412a80⟩,
      ⟨extendPacket3 0x49004900080013, extendPacket3 0x24002400040019, extendPacket3 0x20c120c178002222⟩,
      ⟨extendPacket3 0x1800180004001b, extendPacket3 0x2800280012001d, extendPacket3 0x34803480186008a2⟩,
      ⟨extendPacket3 0x6000600150019, extendPacket3 0x2b002b0013000c, extendPacket3 0x1e001e21210000⟩,
      ⟨extendPacket3 0x9000900110019, extendPacket3 0x2c002c0001000c, extendPacket3 0x55005500000000⟩], [
      ⟨0, 1, extendPacket3 0x9a509a530030000⟩,
      ⟨0, 2, extendPacket3 0x3c3c3c3c50022f82⟩,
      ⟨0, 3, extendPacket3 0x292f292f00000798⟩,
      ⟨0, 4, extendPacket3 0x612210⟩,
      ⟨0, 5, extendPacket3 0x98009800000000⟩,
      ⟨1, 2, extendPacket3 0x1420142028000000⟩,
      ⟨1, 3, extendPacket3 0x80e080e00000000⟩,
      ⟨1, 4, extendPacket3 0x39430000⟩,
      ⟨1, 5, extendPacket3 0x133013300000000⟩,
      ⟨2, 3, extendPacket3 0x1c4f1c4f00000350⟩,
      ⟨2, 4, extendPacket3 0x8f1⟩,
      ⟨2, 5, extendPacket3 0x98009800000000⟩,
      ⟨3, 5, extendPacket3 0x1ab01ab00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x7a007a00190074, extendPacket3 0x29002900050002, extendPacket3 0x121212122a806600⟩,
      ⟨extendPacket3 0x75007500180002, extendPacket3 0x2e002e000c0011, extendPacket3 0x2211221107806600⟩,
      ⟨extendPacket3 0x17001700140074, extendPacket3 0x2f002f001a0002, extendPacket3 0x4b004b28280000⟩,
      ⟨extendPacket3 0x78007800050074, extendPacket3 0x300030001b0002, extendPacket3 0x3030303005280000⟩,
      ⟨extendPacket3 0x4000400190074, extendPacket3 0x32003200050002, extendPacket3 0x78007800000000⟩], [
      ⟨0, 1, extendPacket3 0x292f292f2cc86330⟩,
      ⟨0, 2, extendPacket3 0x3d0f3d0f07820000⟩,
      ⟨0, 3, extendPacket3 0x2a182a18000004c8⟩,
      ⟨0, 4, extendPacket3 0x695d695d14206351⟩,
      ⟨0, 5, extendPacket3 0x431043100000000⟩,
      ⟨1, 2, extendPacket3 0x1ca01ca28000000⟩,
      ⟨1, 3, extendPacket3 0xa0a0a0a28000000⟩,
      ⟨1, 4, extendPacket3 0x86f086f39430502⟩,
      ⟨2, 3, extendPacket3 0x1a7a1a7a02800000⟩,
      ⟨2, 4, extendPacket3 0x5150515000000000⟩,
      ⟨2, 5, extendPacket3 0x98009800000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0xf000f00010008, extendPacket3 0x7000700090004, extendPacket3 0x2409240941411980⟩,
      ⟨extendPacket3 0x7e007e000c000a, extendPacket3 0x1b001b00160015, extendPacket3 0x606060601e01980⟩,
      ⟨extendPacket3 0x130013001d0008, extendPacket3 0x1d001d00170004, extendPacket3 0x2222222240a10000⟩,
      ⟨extendPacket3 0xd000d00010008, extendPacket3 0x1e001e00090004, extendPacket3 0x2d002d00000000⟩], [
      ⟨0, 1, extendPacket3 0x292f292f48011420⟩,
      ⟨0, 2, extendPacket3 0x133013349cb0890⟩,
      ⟨0, 3, extendPacket3 0x281c281c41410798⟩,
      ⟨0, 4, extendPacket3 0x693c693c50630000⟩,
      ⟨1, 2, extendPacket3 0x152015200000000⟩,
      ⟨1, 3, extendPacket3 0xa0a0a0a00000350⟩,
      ⟨1, 4, extendPacket3 0x86f086f11431143⟩,
      ⟨2, 3, extendPacket3 0x635063500000000⟩,
      ⟨2, 4, extendPacket3 0x4511451100000890⟩]⟩,
    ⟨16, [
      ⟨extendPacket3 0x1a001a001c0006, extendPacket3 0x310031001e0023, extendPacket3 0x8a208a202a8001e⟩,
      ⟨extendPacket3 0xb000b000d000e, extendPacket3 0x350035001f0027, extendPacket3 0x8a208a202a8001e⟩], [
      ⟨0, 1, extendPacket3 0x1ca0331⟩,
      ⟨0, 2, extendPacket3 0x152015202800337⟩,
      ⟨0, 4, extendPacket3 0x4141414111220000⟩,
      ⟨1, 2, extendPacket3 0x89608960000093b⟩,
      ⟨1, 4, extendPacket3 0x11430000⟩,
      ⟨1, 5, extendPacket3 0xba1⟩,
      ⟨2, 4, extendPacket3 0x4120412000000000⟩,
      ⟨2, 5, extendPacket3 0x331⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_1013
