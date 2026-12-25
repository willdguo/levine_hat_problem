import Levine.ChartWalshData.SignedPivot5_3601Parts.Part018

namespace Levine.ChartWalshPrice.SignedPivot5_3601

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def extendPacket1 := widen 9 2 0

def packet1 : Section.Packet :=
  ⟨2, masks 9 2 [0x19701e201e40037], 8, ![
    ⟨extendPacket1 0x19100b100b10191, extendPacket1 0x841500150010841⟩,
    ⟨extendPacket1 0xc201f401e201e2, extendPacket1 0x6062262838223822⟩,
    ⟨extendPacket1 0x48018801880048, extendPacket1 0x7c80228022807c80⟩,
    ⟨extendPacket1 0x2000c000c00100, extendPacket1 0x44060406045804⟩,
    ⟨extendPacket1 0x34002200340030, extendPacket1 0x7828662278280050⟩,
    ⟨extendPacket1 0x18000d000d00180, extendPacket1 0x5d00061006105d00⟩,
    ⟨extendPacket1 0x110012001200114, extendPacket1 0x5810584058402068⟩,
    ⟨extendPacket1 0x1c00180018001c0, extendPacket1 0x5e005d005d005e00⟩], [
    ⟨16, [
      ⟨extendPacket1 0xc200bc00340048, extendPacket1 0x2000e00100004, extendPacket1 0x606002a878004c80⟩,
      ⟨extendPacket1 0x4800e2002401aa, extendPacket1 0x4001800380006, extendPacket1 0x7800600618184422⟩,
      ⟨extendPacket1 0x34001d01c6002a, extendPacket1 0x100027003a0026, extendPacket1 0x28284209001e08a2⟩,
      ⟨extendPacket1 0x1800198004e0048, extendPacket1 0x20002c003e0004, extendPacket1 0x5500209460060000⟩,
      ⟨extendPacket1 0x11004300340048, extendPacket1 0x21003100100004, extendPacket1 0x4141003300000000⟩,
      ⟨extendPacket1 0x2500bc00340048, extendPacket1 0x31000e00100004, extendPacket1 0x2409000000000000⟩], [
      ⟨0, 1, extendPacket1 0x68e4416900000000⟩,
      ⟨0, 2, extendPacket1 0xc5e414350020000⟩,
      ⟨0, 3, extendPacket1 0x50020000⟩,
      ⟨0, 4, extendPacket1 0x6d414300000000⟩,
      ⟨0, 5, extendPacket1 0xbde029e50020000⟩,
      ⟨1, 2, extendPacket1 0x637d20a03a1f4384⟩,
      ⟨1, 3, extendPacket1 0x208a29c00000⟩,
      ⟨1, 4, extendPacket1 0xbf420a041490000⟩,
      ⟨1, 5, extendPacket1 0x20a0208a2b542ca7⟩,
      ⟨2, 3, extendPacket1 0x221405140000⟩,
      ⟨2, 4, extendPacket1 0xc33000000000000⟩,
      ⟨2, 5, extendPacket1 0x1801029e0000208a⟩,
      ⟨2, 7, extendPacket1 0xc5e0000⟩,
      ⟨3, 4, extendPacket1 0x43f700000000⟩,
      ⟨3, 5, extendPacket1 0x29e00000000⟩,
      ⟨4, 5, extendPacket1 0x2a43f700000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x14000d0085000b, extendPacket1 0x18000f00110017, extendPacket1 0x780040a128284411⟩,
      ⟨extendPacket1 0x31002200450011, extendPacket1 0x29001000190021, extendPacket1 0x5005442224094141⟩,
      ⟨extendPacket1 0x5002f001900b0, extendPacket1 0x39001f00450038, extendPacket1 0x280504830a410550⟩,
      ⟨extendPacket1 0x14000d0002000b, extendPacket1 0x18000f004a0017, extendPacket1 0x6600000⟩], [
      ⟨0, 1, extendPacket1 0x43b0053400000059⟩,
      ⟨0, 2, extendPacket1 0x33120000114b0059⟩,
      ⟨0, 3, extendPacket1 0x16cb0000⟩,
      ⟨0, 4, extendPacket1 0xbb3414311610059⟩,
      ⟨0, 5, extendPacket1 0x7d9⟩,
      ⟨0, 6, extendPacket1 0x114b0000⟩,
      ⟨1, 2, extendPacket1 0xc1900003a354404⟩,
      ⟨1, 3, extendPacket1 0x272018010000⟩,
      ⟨1, 4, extendPacket1 0x484443f738a10059⟩,
      ⟨1, 5, extendPacket1 0x6490000000000000⟩,
      ⟨1, 6, extendPacket1 0x79e80000⟩,
      ⟨1, 7, extendPacket1 0x445d0000⟩,
      ⟨2, 3, extendPacket1 0x270a270a0000⟩,
      ⟨2, 4, extendPacket1 0x180143f72234445d⟩,
      ⟨2, 5, extendPacket1 0x1801000000004404⟩,
      ⟨2, 6, extendPacket1 0x2b540000⟩,
      ⟨2, 7, extendPacket1 0xc5e0000⟩,
      ⟨3, 4, extendPacket1 0x47414307aa0059⟩,
      ⟨3, 5, extendPacket1 0x780⟩,
      ⟨3, 6, extendPacket1 0xeca0000⟩,
      ⟨4, 5, extendPacket1 0x7d9⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0xd600a1001b003b, extendPacket1 0x1a0029000f0007, extendPacket1 0x18065005048308a2⟩,
      ⟨extendPacket1 0x4d003f002f001a, extendPacket1 0x3d0037001f0036, extendPacket1 0x50053003048308a2⟩,
      ⟨extendPacket1 0x2b0032001b003b, extendPacket1 0x4f0038000f0007, extendPacket1 0x4803600600000000⟩], [
      ⟨0, 1, extendPacket1 0x20e763575028002a⟩,
      ⟨0, 2, extendPacket1 0x270a114100000bde⟩,
      ⟨0, 3, extendPacket1 0xbde13df00000000⟩,
      ⟨0, 4, extendPacket1 0xbb3414311610000⟩,
      ⟨0, 5, extendPacket1 0xc19000000000000⟩,
      ⟨0, 6, extendPacket1 0x1801000000000000⟩,
      ⟨1, 2, extendPacket1 0x145f272000000c2d⟩,
      ⟨1, 3, extendPacket1 0x20cd000000000000⟩,
      ⟨1, 4, extendPacket1 0x480346c35002002a⟩,
      ⟨1, 5, extendPacket1 0x445d000000002ca7⟩,
      ⟨1, 6, extendPacket1 0x4803180100000000⟩,
      ⟨1, 7, extendPacket1 0xc7400000000⟩,
      ⟨2, 3, extendPacket1 0x2b54270a00000000⟩,
      ⟨2, 4, extendPacket1 0x2a02940b87⟩,
      ⟨2, 5, extendPacket1 0x180100000000208a⟩,
      ⟨2, 6, extendPacket1 0x73⟩,
      ⟨3, 4, extendPacket1 0x29e07800000⟩,
      ⟨3, 5, extendPacket1 0x47000000000000⟩,
      ⟨4, 6, extendPacket1 0x180100000000⟩,
      ⟨4, 7, extendPacket1 0xc7400000000⟩]⟩,
    ⟨16, [
      ⟨extendPacket1 0x4300ac000b0085, extendPacket1 0x43002600270041, extendPacket1 0x3302a804832828⟩,
      ⟨extendPacket1 0xb0019003f0014, extendPacket1 0x47004500370048, extendPacket1 0x332a8004832828⟩,
      ⟨extendPacket1 0x430014000b0085, extendPacket1 0x43004a00270041, extendPacket1 0x282800000000⟩], [
      ⟨0, 1, extendPacket1 0x25945028330c⟩,
      ⟨0, 2, extendPacket1 0x1801529c00001858⟩,
      ⟨0, 4, extendPacket1 0x11610000⟩,
      ⟨0, 6, extendPacket1 0x184600000000002a⟩,
      ⟨0, 7, extendPacket1 0xc5e00000000⟩,
      ⟨1, 2, extendPacket1 0x2a208a00004829⟩,
      ⟨1, 3, extendPacket1 0x7aa00006889⟩,
      ⟨1, 4, extendPacket1 0x50020000⟩,
      ⟨1, 5, extendPacket1 0x2a00000000⟩,
      ⟨1, 6, extendPacket1 0x20cd002a00000000⟩,
      ⟨1, 7, extendPacket1 0xec000000000⟩,
      ⟨2, 3, extendPacket1 0x270a00000000⟩,
      ⟨2, 4, extendPacket1 0x416902940000⟩,
      ⟨2, 5, extendPacket1 0x78000000000⟩,
      ⟨2, 6, extendPacket1 0x2b131a9f00000073⟩,
      ⟨3, 4, extendPacket1 0x7800000⟩,
      ⟨3, 6, extendPacket1 0x2a⟩,
      ⟨3, 7, extendPacket1 0xec000000000⟩]⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3601
