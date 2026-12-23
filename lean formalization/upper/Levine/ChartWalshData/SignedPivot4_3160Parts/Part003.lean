import Levine.ChartWalshData.SignedPivot4_3160Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_3160

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def rates0 : Section.Rates := [rate0_0]


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3160


namespace Levine.ChartWalshPrice.SignedPivot4_3160

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem rates0_ok : rates0.all (Section.Common.valid 4 3160 exterior0) = true := by
  unfold rates0
  refine Pivot.valid_cons rate0_0_ok ?_
  rfl


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3160


namespace Levine.ChartWalshPrice.SignedPivot4_3160

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def ledger0 : Section.Ledger 4 3160 :=
  ⟨exterior0, rates0, planes0, ⟨exterior0_ok⟩, ⟨rates0_ok⟩, ⟨planes0_ok⟩⟩

def extendPacket0 := widen 8 2 0

def packet0 : Section.Packet :=
  ⟨2, masks 8 2 [0x54005400120095], 7, ![
    ⟨extendPacket0 0x65006500410062, extendPacket0 0x2849284950516302⟩,
    ⟨extendPacket0 0x16001600240011, extendPacket0 0x1e0a1e0a78185541⟩,
    ⟨extendPacket0 0x88008800880008, extendPacket0 0x6680668066807f80⟩,
    ⟨extendPacket0 0x34003400320040, extendPacket0 0x780c780c66120504⟩,
    ⟨extendPacket0 0x20002000200020, extendPacket0 0x60006000600060⟩,
    ⟨extendPacket0 0xd000d000c00074, extendPacket0 0x1c101c101c047d08⟩,
    ⟨extendPacket0 0x800080008000d0, extendPacket0 0x1900190019001c10⟩], [
    ⟨16, [
      ⟨extendPacket0 0x16001600410011, extendPacket0 0x2000200010002, extendPacket0 0x1e001e0050501441⟩,
      ⟨extendPacket0 0x88008800240019, extendPacket0 0x4000400020006, extendPacket0 0x6600660018180a41⟩,
      ⟨extendPacket0 0x5100510088002a, extendPacket0 0x900090004000d, extendPacket0 0x5005500566001980⟩,
      ⟨extendPacket0 0x450045001f0028, extendPacket0 0x110011002f0014, extendPacket0 0x2828282804c80780⟩,
      ⟨extendPacket0 0x2000200290011, extendPacket0 0x1a001a00350002, extendPacket0 0x6600662a800000⟩,
      ⟨extendPacket0 0x1f001f00410011, extendPacket0 0x2f002f00010002, extendPacket0 0x4b004b00000000⟩], [
      ⟨0, 1, extendPacket0 0x186f186f38ea1404⟩,
      ⟨0, 2, extendPacket0 0x606f606f446c0898⟩,
      ⟨0, 3, extendPacket0 0x6e006e02f84599⟩,
      ⟨0, 4, extendPacket0 0x29fc29fc0000030d⟩,
      ⟨0, 5, extendPacket0 0x610061007a0000⟩,
      ⟨1, 2, extendPacket0 0x61f061f02991e7f⟩,
      ⟨1, 3, extendPacket0 0x1394139402995012⟩,
      ⟨1, 4, extendPacket0 0x6e006e29860512⟩,
      ⟨1, 5, extendPacket0 0xf000f2d1b0000⟩,
      ⟨2, 3, extendPacket0 0x42094209049d0898⟩,
      ⟨2, 4, extendPacket0 0x282018f⟩,
      ⟨2, 5, extendPacket0 0xf080000⟩,
      ⟨3, 4, extendPacket0 0x6e006e00000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x14001400160008, extendPacket0 0x180018000a0004, extendPacket0 0x186018600a0a6600⟩,
      ⟨extendPacket0 0x71007100040022, extendPacket0 0x19001900120009, extendPacket0 0x5005500578006600⟩,
      ⟨extendPacket0 0x8a008a00450008, extendPacket0 0x1e001e00130004, extendPacket0 0x66006628280000⟩,
      ⟨extendPacket0 0x1d001d000d0008, extendPacket0 0x35003500370004, extendPacket0 0x40a140a112210000⟩,
      ⟨extendPacket0 0xb000b001b0008, extendPacket0 0x370037003d0004, extendPacket0 0x33003348030000⟩,
      ⟨extendPacket0 0x29002900160008, extendPacket0 0x3d003d000a0004, extendPacket0 0x891089100000000⟩], [
      ⟨0, 1, extendPacket0 0x29f329f3408b0000⟩,
      ⟨0, 2, extendPacket0 0x91709177772630c⟩,
      ⟨0, 3, extendPacket0 0x11161116408b6791⟩,
      ⟨0, 5, extendPacket0 0xf000f557a0000⟩,
      ⟨1, 2, extendPacket0 0x2d000512⟩,
      ⟨1, 3, extendPacket0 0x24172417208a0512⟩,
      ⟨1, 4, extendPacket0 0x299d0000⟩,
      ⟨1, 5, extendPacket0 0xb9a0b9a2d000000⟩,
      ⟨2, 3, extendPacket0 0x4084408422130000⟩,
      ⟨2, 4, extendPacket0 0x61006122690000⟩,
      ⟨2, 5, extendPacket0 0x4206420622080000⟩,
      ⟨3, 4, extendPacket0 0x1b0000⟩,
      ⟨3, 5, extendPacket0 0x4920492001b0000⟩,
      ⟨4, 5, extendPacket0 0x610000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x22002200120002, extendPacket0 0xa000a00180019, extendPacket0 0x606060666000066⟩,
      ⟨extendPacket0 0x2b002b0008000a, extendPacket0 0x2700270044001d, extendPacket0 0x483048307800066⟩,
      ⟨extendPacket0 0x90009001e0002, extendPacket0 0x2d002d004e0019, extendPacket0 0x285028561800000⟩], [
      ⟨0, 1, extendPacket0 0x2b1f2b1f78000000⟩,
      ⟨0, 2, extendPacket0 0x601a0512⟩,
      ⟨0, 3, extendPacket0 0xf000f00000790⟩,
      ⟨0, 4, extendPacket0 0x40900000⟩,
      ⟨0, 5, extendPacket0 0xd8a0d8a00000000⟩,
      ⟨0, 6, extendPacket0 0x588a0000⟩,
      ⟨1, 2, extendPacket0 0x269a269a02820000⟩,
      ⟨1, 3, extendPacket0 0x61f061f2b040000⟩,
      ⟨1, 4, extendPacket0 0x20910000⟩,
      ⟨1, 5, extendPacket0 0xf070f0700000000⟩,
      ⟨1, 6, extendPacket0 0x31870000⟩,
      ⟨2, 3, extendPacket0 0x28d028d2695030d⟩,
      ⟨2, 4, extendPacket0 0x6040061⟩,
      ⟨2, 6, extendPacket0 0x6040000⟩,
      ⟨3, 5, extendPacket0 0xf000f00000000⟩,
      ⟨3, 6, extendPacket0 0x90c0000⟩]⟩,
    ⟨16, [
      ⟨extendPacket0 0x8000800090013, extendPacket0 0x4400440025001b, extendPacket0 0x6180618002850303⟩,
      ⟨extendPacket0 0x1e001e002d0007, extendPacket0 0x46004600270023, extendPacket0 0x6180618002850303⟩], [
      ⟨0, 1, extendPacket0 0x3884388460010790⟩,
      ⟨0, 2, extendPacket0 0x601a0000⟩,
      ⟨0, 3, extendPacket0 0x471b⟩,
      ⟨0, 4, extendPacket0 0x282⟩,
      ⟨0, 5, extendPacket0 0x282⟩,
      ⟨0, 6, extendPacket0 0x180e180e00000000⟩,
      ⟨1, 2, extendPacket0 0x4084408446940a1a⟩,
      ⟨1, 3, extendPacket0 0x408b⟩,
      ⟨1, 4, extendPacket0 0x18f⟩,
      ⟨1, 5, extendPacket0 0x4860917⟩,
      ⟨1, 6, extendPacket0 0x918091800000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3160


namespace Levine.ChartWalshPrice.SignedPivot4_3160

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem packet0_ok : packet0.valid 4 3160 ledger0.rates = true :=
  Section.Fast.valid
    (by kernel_check_true : Section.Fast.check 4 3160 ledger0.rates packet0 = true)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3160
