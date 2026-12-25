import Levine.ChartWalshData.SignedPivot4_600Parts.Part022

namespace Levine.ChartWalshPrice.SignedPivot4_600

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 8 2 0

def packet2 : Section.Packet :=
  ⟨2, masks 8 2 [0x2a006c00210044], 7, ![
    ⟨extendPacket2 0xb900b900920031, extendPacket2 0x481048148625501⟩,
    ⟨extendPacket2 0xac00f200440092, extendPacket2 0x29a8492279684862⟩,
    ⟨extendPacket2 0xf2002400880088, extendPacket2 0x4922782851805180⟩,
    ⟨extendPacket2 0x10001000100010, extendPacket2 0x4000400040004⟩,
    ⟨extendPacket2 0x4000c800310020, extendPacket2 0x110509055010050⟩,
    ⟨extendPacket2 0xe8006000400044, extendPacket2 0x50c0014001107968⟩,
    ⟨extendPacket2 0x80008000800080, extendPacket2 0x2e002e002e002e00⟩], [
    ⟨16, [
      ⟨extendPacket2 0x5e006100210031, extendPacket2 0x6001900180001, extendPacket2 0x208a441155005500⟩,
      ⟨extendPacket2 0x1e00110065001a, extendPacket2 0x160031001a0006, extendPacket2 0x409250500c211122⟩,
      ⟨extendPacket2 0x450001001e002b, extendPacket2 0x1b003900270007, extendPacket2 0x2d0055410a4422⟩,
      ⟨extendPacket2 0xe004a00140031, extendPacket2 0x1e003a002a0001, extendPacket2 0x1e180618180000⟩,
      ⟨extendPacket2 0xb60025006b0031, extendPacket2 0x26003d00350001, extendPacket2 0x30480c0c00330000⟩,
      ⟨extendPacket2 0x41006e00210031, extendPacket2 0x29003e00180001, extendPacket2 0x5005001e00000000⟩,
      ⟨extendPacket2 0xa006100210031, extendPacket2 0x2c001900180001, extendPacket2 0x66000000000000⟩], [
      ⟨0, 1, extendPacket2 0xc90a20002a16a2⟩,
      ⟨0, 2, extendPacket2 0x406806ba4b181100⟩,
      ⟨0, 3, extendPacket2 0x40a10000⟩,
      ⟨0, 4, extendPacket2 0xc910180b930000⟩,
      ⟨0, 5, extendPacket2 0x108906014b180000⟩,
      ⟨1, 2, extendPacket2 0x2a0a0a002a4b08⟩,
      ⟨1, 3, extendPacket2 0x130415801990000⟩,
      ⟨1, 4, extendPacket2 0x101856030000⟩,
      ⟨1, 5, extendPacket2 0x72e9403001b30000⟩,
      ⟨2, 3, extendPacket2 0x4068000000000000⟩,
      ⟨2, 4, extendPacket2 0x4068009106010000⟩,
      ⟨2, 5, extendPacket2 0x5002103211100000⟩,
      ⟨2, 6, extendPacket2 0xc0b0c0b⟩,
      ⟨3, 4, extendPacket2 0x11a101801990000⟩,
      ⟨3, 5, extendPacket2 0x1040014201990000⟩,
      ⟨4, 5, extendPacket2 0x101801990000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x50045000a0011, extendPacket2 0xb001d000d0011, extendPacket2 0xc21282811225050⟩,
      ⟨extendPacket2 0xb2002b003100b2, extendPacket2 0x14002300100012, extendPacket2 0x4830480355004830⟩,
      ⟨extendPacket2 0xb0044002b0044, extendPacket2 0x15002400150020, extendPacket2 0x33502844221860⟩,
      ⟨extendPacket2 0x5100b6000a0011, extendPacket2 0x210026000d0011, extendPacket2 0x1441304800000000⟩,
      ⟨extendPacket2 0x44000f000a0011, extendPacket2 0x220027000d0011, extendPacket2 0x5028004b00000000⟩,
      ⟨extendPacket2 0xf0045000a0011, extendPacket2 0x27001d000d0011, extendPacket2 0x4b000000000000⟩], [
      ⟨0, 1, extendPacket2 0xdd8415811100000⟩,
      ⟨0, 2, extendPacket2 0x22b34b180000⟩,
      ⟨0, 3, extendPacket2 0x6010000002a0000⟩,
      ⟨0, 4, extendPacket2 0x1d3000007b25058⟩,
      ⟨0, 5, extendPacket2 0x1688014200005002⟩,
      ⟨1, 2, extendPacket2 0xa0a280211100000⟩,
      ⟨1, 3, extendPacket2 0xa200a2011100000⟩,
      ⟨1, 4, extendPacket2 0xac35a0811104af1⟩,
      ⟨1, 5, extendPacket2 0x50e10a2000004af1⟩,
      ⟨2, 3, extendPacket2 0x220800000000⟩,
      ⟨2, 4, extendPacket2 0x404262a900000000⟩,
      ⟨2, 5, extendPacket2 0x4042220800000000⟩,
      ⟨2, 6, extendPacket2 0xc0b0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x4e001d00440065, extendPacket2 0xe004500020029, extendPacket2 0x208a02a818602409⟩,
      ⟨extendPacket2 0x110029001a004e, extendPacket2 0x3100490005002e, extendPacket2 0x144102851860208a⟩,
      ⟨extendPacket2 0x400620044004f, extendPacket2 0x32004a00020037, extendPacket2 0x3048060600000483⟩,
      ⟨extendPacket2 0x4f000d00440065, extendPacket2 0x37004d00020029, extendPacket2 0x483002d00000000⟩,
      ⟨extendPacket2 0x4e004600440065, extendPacket2 0xe004e00020029, extendPacket2 0x60600000000⟩], [
      ⟨0, 1, extendPacket2 0xe300005bf14703⟩,
      ⟨0, 2, extendPacket2 0xe306014b78408b⟩,
      ⟨0, 3, extendPacket2 0x69000004703⟩,
      ⟨0, 4, extendPacket2 0x4703⟩,
      ⟨0, 5, extendPacket2 0x1040000000002208⟩,
      ⟨1, 2, extendPacket2 0x6889500250024b08⟩,
      ⟨1, 3, extendPacket2 0x22eb00000000408b⟩,
      ⟨1, 4, extendPacket2 0x22eb50280000408b⟩,
      ⟨1, 5, extendPacket2 0x72e9000000002208⟩,
      ⟨1, 6, extendPacket2 0xc21000000000000⟩,
      ⟨2, 3, extendPacket2 0x2a002a00000189⟩,
      ⟨2, 4, extendPacket2 0x2a40a100000189⟩,
      ⟨2, 5, extendPacket2 0x2a000000002208⟩,
      ⟨2, 6, extendPacket2 0xc21000000000c0b⟩,
      ⟨3, 6, extendPacket2 0x60100000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x150024005e000a, extendPacket2 0x300040007000e, extendPacket2 0xc217800208a08a2⟩,
      ⟨extendPacket2 0x4b001e006f000b, extendPacket2 0x5001600170017, extendPacket2 0x4836180208a08a2⟩,
      ⟨extendPacket2 0x1a002a005e000a, extendPacket2 0x24001a0007000e, extendPacket2 0x8a2198000000000⟩], [
      ⟨0, 1, extendPacket2 0xac3000000004b22⟩,
      ⟨0, 2, extendPacket2 0xe300004b18468a⟩,
      ⟨0, 3, extendPacket2 0x4102⟩,
      ⟨0, 4, extendPacket2 0x41124102⟩,
      ⟨1, 2, extendPacket2 0x40a1294041124b08⟩,
      ⟨1, 3, extendPacket2 0xb4800004aab⟩,
      ⟨1, 4, extendPacket2 0x5a08631a4aab⟩,
      ⟨1, 5, extendPacket2 0x4a81000000000000⟩,
      ⟨1, 6, extendPacket2 0xc21000000000000⟩,
      ⟨2, 3, extendPacket2 0x189⟩,
      ⟨2, 4, extendPacket2 0x328107980189⟩,
      ⟨2, 5, extendPacket2 0x2a000000000000⟩,
      ⟨2, 6, extendPacket2 0xc2100000c0b0c0b⟩,
      ⟨3, 4, extendPacket2 0x108900000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1400710004002a, extendPacket2 0x3a00110022001e, extendPacket2 0x28284411186008a2⟩,
      ⟨extendPacket2 0x39000e004a001b, extendPacket2 0x41001e002d001f, extendPacket2 0x2a804092186008a2⟩,
      ⟨extendPacket2 0x2c001f0004002a, extendPacket2 0x42002f0022001e, extendPacket2 0x2a8048300000000⟩], [
      ⟨0, 1, extendPacket2 0x24c0461b5bf14b22⟩,
      ⟨0, 2, extendPacket2 0x6014b78468a⟩,
      ⟨0, 3, extendPacket2 0x6010a400000⟩,
      ⟨0, 4, extendPacket2 0x9100000000⟩,
      ⟨0, 5, extendPacket2 0x60100000000⟩,
      ⟨0, 6, extendPacket2 0xa0a000000000000⟩,
      ⟨1, 2, extendPacket2 0x50024b08⟩,
      ⟨1, 3, extendPacket2 0x2828403010a30000⟩,
      ⟨1, 4, extendPacket2 0x28284a3a00000000⟩,
      ⟨1, 5, extendPacket2 0x2828002a00000000⟩,
      ⟨1, 6, extendPacket2 0x2e29000000000000⟩,
      ⟨2, 3, extendPacket2 0x103200000000⟩,
      ⟨2, 4, extendPacket2 0x403000000000⟩,
      ⟨2, 5, extendPacket2 0x103200000000⟩,
      ⟨2, 6, extendPacket2 0xc0b⟩,
      ⟨3, 4, extendPacket2 0x101800000000⟩,
      ⟨4, 5, extendPacket2 0x108900000000⟩,
      ⟨4, 6, extendPacket2 0xc0b00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1b004b004e005e, extendPacket2 0x1d0003000f0026, extendPacket2 0x4830483208a208a⟩,
      ⟨extendPacket2 0x1f006f002f006f, extendPacket2 0x2f000700370027, extendPacket2 0x4830483208a208a⟩], [
      ⟨0, 1, extendPacket2 0x601000000004102⟩,
      ⟨0, 2, extendPacket2 0x6014b18468a⟩,
      ⟨0, 3, extendPacket2 0x2a0000⟩,
      ⟨0, 4, extendPacket2 0x601000041120000⟩,
      ⟨0, 5, extendPacket2 0x6010000002a2208⟩,
      ⟨1, 2, extendPacket2 0x4042500241124b08⟩,
      ⟨1, 3, extendPacket2 0x23bb0000⟩,
      ⟨1, 4, extendPacket2 0xe35028631a0000⟩,
      ⟨1, 5, extendPacket2 0x40a1000032ab0000⟩,
      ⟨2, 3, extendPacket2 0x1990000⟩,
      ⟨2, 4, extendPacket2 0x2a40a107980000⟩,
      ⟨2, 5, extendPacket2 0x2a000010890000⟩,
      ⟨2, 6, extendPacket2 0xc0b0c0b⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_600
