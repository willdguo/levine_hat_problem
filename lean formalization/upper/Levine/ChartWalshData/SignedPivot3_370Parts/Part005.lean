import Levine.ChartWalshData.SignedPivot3_370Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket2 := widen 7 1 0

def packet2 : Section.Packet :=
  ⟨1, masks 7 1 [0x770051], 6, ![
    ⟨extendPacket2 0x110022, extendPacket2 0x55416602⟩,
    ⟨extendPacket2 0x220074, extendPacket2 0x66027d28⟩,
    ⟨extendPacket2 0x80008, extendPacket2 0x7f807f80⟩,
    ⟨extendPacket2 0x600011, extendPacket2 0x5445541⟩,
    ⟨extendPacket2 0x300020, extendPacket2 0x700064⟩,
    ⟨extendPacket2 0x740070, extendPacket2 0x7d280550⟩], [
    ⟨16, [
      ⟨extendPacket2 0x2a0022, extendPacket2 0x60001, extendPacket2 0x19806600⟩,
      ⟨extendPacket2 0x710011, extendPacket2 0x90008, extendPacket2 0x50054141⟩,
      ⟨extendPacket2 0x140045, extendPacket2 0x28001a, extendPacket2 0x48482805⟩,
      ⟨extendPacket2 0x50070, extendPacket2 0x290020, extendPacket2 0x5050550⟩,
      ⟨extendPacket2 0x4c0006, extendPacket2 0x340033, extendPacket2 0x2d00a14⟩,
      ⟨extendPacket2 0x60022, extendPacket2 0x3a0001, extendPacket2 0x6180000⟩], [
      ⟨0, 1, extendPacket2 0x11042b35⟩,
      ⟨0, 2, extendPacket2 0x14060000⟩,
      ⟨0, 3, extendPacket2 0x50026198⟩,
      ⟨0, 4, extendPacket2 0x5022224⟩,
      ⟨0, 5, extendPacket2 0x41530619⟩,
      ⟨1, 2, extendPacket2 0xe850000⟩,
      ⟨1, 3, extendPacket2 0x42090911⟩,
      ⟨1, 4, extendPacket2 0x380000⟩,
      ⟨1, 5, extendPacket2 0x380911⟩,
      ⟨2, 3, extendPacket2 0x9500000⟩,
      ⟨2, 4, extendPacket2 0x1b50000⟩,
      ⟨2, 5, extendPacket2 0x8b00000⟩,
      ⟨3, 4, extendPacket2 0x1d80055⟩,
      ⟨3, 5, extendPacket2 0x550000⟩,
      ⟨4, 5, extendPacket2 0x18d0055⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x110008, extendPacket2 0x10004, extendPacket2 0x55000780⟩,
      ⟨extendPacket2 0x220013, extendPacket2 0x20019, extendPacket2 0x66000303⟩,
      ⟨extendPacket2 0x8001b, extendPacket2 0x4001d, extendPacket2 0x19800483⟩,
      ⟨extendPacket2 0x120008, extendPacket2 0x120004, extendPacket2 0x22220000⟩,
      ⟨extendPacket2 0x1a0008, extendPacket2 0x160004, extendPacket2 0x8a20000⟩], [
      ⟨0, 1, extendPacket2 0x43840000⟩,
      ⟨0, 2, extendPacket2 0x175c0282⟩,
      ⟨0, 3, extendPacket2 0x780⟩,
      ⟨0, 4, extendPacket2 0x619⟩,
      ⟨1, 2, extendPacket2 0xd8a0000⟩,
      ⟨1, 4, extendPacket2 0x22080000⟩,
      ⟨2, 3, extendPacket2 0x199⟩,
      ⟨2, 4, extendPacket2 0x8e50199⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x1c0019, extendPacket2 0x2c000c, extendPacket2 0x1e020c1⟩,
      ⟨extendPacket2 0xd000e, extendPacket2 0x2d0037, extendPacket2 0x2d208a⟩,
      ⟨extendPacket2 0x170017, extendPacket2 0x3b003b, extendPacket2 0x4b004b⟩,
      ⟨extendPacket2 0xe0019, extendPacket2 0x3e000c, extendPacket2 0x1860000⟩], [
      ⟨0, 1, extendPacket2 0x30f2411⟩,
      ⟨0, 2, extendPacket2 0x60d049b⟩,
      ⟨0, 3, extendPacket2 0x4404049b⟩,
      ⟨0, 4, extendPacket2 0x6d2411⟩,
      ⟨0, 5, extendPacket2 0x2444⟩,
      ⟨1, 2, extendPacket2 0x48f049b⟩,
      ⟨1, 3, extendPacket2 0x4404243d⟩,
      ⟨1, 4, extendPacket2 0x6d0502⟩,
      ⟨1, 5, extendPacket2 0x381447⟩,
      ⟨2, 3, extendPacket2 0x199⟩,
      ⟨2, 4, extendPacket2 0x1e00199⟩,
      ⟨2, 5, extendPacket2 0x3801cc⟩,
      ⟨3, 4, extendPacket2 0x18d0079⟩,
      ⟨3, 5, extendPacket2 0x1145⟩,
      ⟨4, 5, extendPacket2 0x18d0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket2 0x30002, extendPacket2 0x130011, extendPacket2 0x330066⟩,
      ⟨extendPacket2 0xb000a, extendPacket2 0x170015, extendPacket2 0x330066⟩], [
      ⟨0, 1, extendPacket2 0x7800000⟩,
      ⟨0, 2, extendPacket2 0x60d0502⟩,
      ⟨0, 3, extendPacket2 0x780⟩,
      ⟨1, 2, extendPacket2 0x5020502⟩,
      ⟨1, 3, extendPacket2 0x502⟩,
      ⟨2, 3, extendPacket2 0x34e⟩,
      ⟨2, 4, extendPacket2 0x38002c⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x19002a, extendPacket2 0x50005, extendPacket2 0x20c11980⟩,
      ⟨extendPacket2 0x33007c, extendPacket2 0x30006, extendPacket2 0x300302a8⟩,
      ⟨extendPacket2 0x420015, extendPacket2 0xa002a, extendPacket2 0x42422121⟩,
      ⟨extendPacket2 0x21004f, extendPacket2 0x11000f, extendPacket2 0x55003003⟩,
      ⟨extendPacket2 0x380067, extendPacket2 0x14001b, extendPacket2 0x7800a0a⟩], [
      ⟨0, 1, extendPacket2 0x560f0619⟩,
      ⟨0, 2, extendPacket2 0x7d52693⟩,
      ⟨0, 3, extendPacket2 0x4da25dd⟩,
      ⟨0, 4, extendPacket2 0x55000282⟩,
      ⟨0, 5, extendPacket2 0x2444⟩,
      ⟨1, 2, extendPacket2 0x22080ebd⟩,
      ⟨1, 3, extendPacket2 0x46d33c3c⟩,
      ⟨1, 4, extendPacket2 0x60d0888⟩,
      ⟨1, 5, extendPacket2 0x15a7⟩,
      ⟨2, 3, extendPacket2 0x31b⟩,
      ⟨2, 4, extendPacket2 0x18d0000⟩,
      ⟨3, 5, extendPacket2 0x1089⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x680004, extendPacket2 0xc0022, extendPacket2 0x2a804848⟩,
      ⟨extendPacket2 0x63001f, extendPacket2 0x1b003f, extendPacket2 0x2222004b⟩,
      ⟨extendPacket2 0x6b0047, extendPacket2 0x1f000b, extendPacket2 0x8a24803⟩], [
      ⟨0, 1, extendPacket2 0x25880f08⟩,
      ⟨0, 2, extendPacket2 0xed00502⟩,
      ⟨0, 3, extendPacket2 0x6054⟩,
      ⟨0, 4, extendPacket2 0x49b⟩,
      ⟨0, 5, extendPacket2 0x408b⟩,
      ⟨1, 2, extendPacket2 0x2f820619⟩,
      ⟨1, 3, extendPacket2 0x282e⟩,
      ⟨1, 4, extendPacket2 0x2208049b⟩,
      ⟨1, 5, extendPacket2 0x1801⟩,
      ⟨2, 3, extendPacket2 0x55⟩,
      ⟨2, 4, extendPacket2 0x8e50000⟩,
      ⟨3, 4, extendPacket2 0x79⟩,
      ⟨3, 5, extendPacket2 0x1089⟩]⟩,
    ⟨8, [
      ⟨extendPacket2 0x1f000c, extendPacket2 0x3f0026, extendPacket2 0x4830780⟩,
      ⟨extendPacket2 0x3b0033, extendPacket2 0x70009, extendPacket2 0x4830303⟩,
      ⟨extendPacket2 0x1f003b, extendPacket2 0x3f000d, extendPacket2 0x483⟩], [
      ⟨0, 1, extendPacket2 0x6580000⟩,
      ⟨0, 2, extendPacket2 0xa0a0282⟩,
      ⟨0, 3, extendPacket2 0x458901cc⟩,
      ⟨0, 4, extendPacket2 0x18d0000⟩,
      ⟨0, 5, extendPacket2 0x905064c⟩,
      ⟨1, 2, extendPacket2 0x282⟩,
      ⟨1, 3, extendPacket2 0x408b0502⟩,
      ⟨1, 4, extendPacket2 0x4e20000⟩,
      ⟨1, 5, extendPacket2 0x4b70000⟩,
      ⟨2, 3, extendPacket2 0x1d802d7⟩,
      ⟨2, 4, extendPacket2 0x1e00000⟩,
      ⟨2, 5, extendPacket2 0x1b501cc⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet2_ok : packet2.valid 3 370 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 3 370 ledger0.rates packet2 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def block2 : Section.Block 3 370 := ⟨ledger0, packet2, ⟨packet2_ok⟩⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_370


namespace Levine.ChartWalshPrice.SignedPivot3_370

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

end Levine.ChartWalshPrice.SignedPivot3_370
