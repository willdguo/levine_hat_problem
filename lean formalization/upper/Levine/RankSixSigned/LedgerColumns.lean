import Levine.RankSixSigned.LedgerPlanes

namespace Levine.RankSixSigned.Colours

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option exponentiation.threshold 4096
set_option Elab.async false

open GraphCutSpan.Kernel Prices

def fields (u : Fin 15) : ℕ :=
  match u.val with
  | 0 => 0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
  | 1 => 0xcccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
  | 2 => 0x9999666699996666999966669999666699996666999966669999666699996666999966669999666699996666999966669999666699996666999966669999666699996666999966669999666699996666999966669999666699996666999966669999666699996666999966669999666699996666999966669999666699996666
  | 3 => 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
  | 4 => 0xa5a5a5a55a5a5a5aa5a5a5a55a5a5a5aa5a5a5a55a5a5a5aa5a5a5a55a5a5a5aa5a5a5a55a5a5a5aa5a5a5a55a5a5a5aa5a5a5a55a5a5a5aa5a5a5a55a5a5a5aa5a5a5a55a5a5a5aa5a5a5a55a5a5a5aa5a5a5a55a5a5a5aa5a5a5a55a5a5a5aa5a5a5a55a5a5a5aa5a5a5a55a5a5a5aa5a5a5a55a5a5a5aa5a5a5a55a5a5a5a
  | 5 => 0x3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c
  | 6 => 0x6969696969696969969696969696969669696969696969699696969696969696696969696969696996969696969696966969696969696969969696969696969669696969696969699696969696969696696969696969696996969696969696966969696969696969969696969696969669696969696969699696969696969696
  | 7 => 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
  | 8 => 0xaa55aa55aa55aa55aa55aa55aa55aa5555aa55aa55aa55aa55aa55aa55aa55aaaa55aa55aa55aa55aa55aa55aa55aa5555aa55aa55aa55aa55aa55aa55aa55aaaa55aa55aa55aa55aa55aa55aa55aa5555aa55aa55aa55aa55aa55aa55aa55aaaa55aa55aa55aa55aa55aa55aa55aa5555aa55aa55aa55aa55aa55aa55aa55aa
  | 9 => 0x33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc
  | 10 => 0x6699669966996699669966996699669999669966996699669966996699669966669966996699669966996699669966999966996699669966996699669966996666996699669966996699669966996699996699669966996699669966996699666699669966996699669966996699669999669966996699669966996699669966
  | 11 => 0xf00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00f0ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff0f00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00f0ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff0
  | 12 => 0x5aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa5a55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55aa55a
  | 13 => 0x3cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc3c33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33c3cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc3c33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33cc33c
  | 14 => 0x9669966996699669966996699669966996699669966996699669966996699669966996699669966996699669966996699669966996699669966996699669966969966996699669966996699669966996699669966996699669966996699669966996699669966996699669966996699669966996699669966996699669966996
  | _ => 0

private theorem step0 : Segment (matchAt fields) 0 64 :=
  @segment _ 0 64 (by kernel_check_true)

private theorem step64 : Segment (matchAt fields) 64 128 :=
  @segment _ 64 64 (by kernel_check_true)

private theorem step128 : Segment (matchAt fields) 128 192 :=
  @segment _ 128 64 (by kernel_check_true)

private theorem step192 : Segment (matchAt fields) 192 256 :=
  @segment _ 192 64 (by kernel_check_true)

private theorem step256 : Segment (matchAt fields) 256 320 :=
  @segment _ 256 64 (by kernel_check_true)

private theorem step320 : Segment (matchAt fields) 320 384 :=
  @segment _ 320 64 (by kernel_check_true)

private theorem step384 : Segment (matchAt fields) 384 448 :=
  @segment _ 384 64 (by kernel_check_true)

private theorem step448 : Segment (matchAt fields) 448 512 :=
  @segment _ 448 64 (by kernel_check_true)

private theorem step512 : Segment (matchAt fields) 512 576 :=
  @segment _ 512 64 (by kernel_check_true)

private theorem step576 : Segment (matchAt fields) 576 640 :=
  @segment _ 576 64 (by kernel_check_true)

private theorem step640 : Segment (matchAt fields) 640 704 :=
  @segment _ 640 64 (by kernel_check_true)

private theorem step704 : Segment (matchAt fields) 704 768 :=
  @segment _ 704 64 (by kernel_check_true)

private theorem step768 : Segment (matchAt fields) 768 832 :=
  @segment _ 768 64 (by kernel_check_true)

private theorem step832 : Segment (matchAt fields) 832 896 :=
  @segment _ 832 64 (by kernel_check_true)

private theorem step896 : Segment (matchAt fields) 896 960 :=
  @segment _ 896 64 (by kernel_check_true)

private theorem step960 : Segment (matchAt fields) 960 1024 :=
  @segment _ 960 64 (by kernel_check_true)

theorem matchesFields : Reads fields :=
  reads_of_segment (combine (combine (combine (combine step0 step64) (combine step128 step192)) (combine (combine step256 step320) (combine step384 step448))) (combine (combine (combine step512 step576) (combine step640 step704)) (combine (combine step768 step832) (combine step896 step960))))

end Levine.RankSixSigned.Colours
