import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot6_241Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot6_241

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_50a949e052c4201b

abbrev addr1 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme2 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_c99f6e3d59b99a3c

abbrev addr2 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme3 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_f55e7c12bae5dbbb

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_f8627b76ebaed6c3

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme7 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_ae8e75c30b8c9b69

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_8ec2db3490b656b0

def addr8 : ℕ → ℕ := fun j => match j with
      | 39 => 1120
      | 41 => 1128
      | 50 => 1129
      | _ => 0

abbrev scheme9 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_bf90f40a728b6c9b

abbrev addr9 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme10 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_a98ce0a38c0c6511

abbrev addr10 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme11 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_2f73e6aa9d30bd08

abbrev addr11 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme14 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_50cf973ada4a083f

abbrev addr14 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme15 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_e1d421cc799579d2

abbrev addr15 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7c21e8870a53aac3

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_6bf63e47dfd30fd4

def addr18 : ℕ → ℕ := fun j => match j with
      | 2973 => 8
      | 3403 => 16
      | _ => 0

abbrev scheme19 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7b1f90abe9dc6149

def addr19 : ℕ → ℕ := fun j => match j with
      | 498 => 24
      | 500 => 32
      | 2757 => 40
      | _ => 0

abbrev scheme20 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_d581fd186c25d4ae

def addr20 : ℕ → ℕ := fun j => match j with
      | 3913 => 48
      | 3963 => 56
      | 3973 => 64
      | _ => 0

abbrev scheme22 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_f1d51031f10e3ab1

def addr22 : ℕ → ℕ := fun j => match j with
      | 3270 => 72
      | _ => 0

abbrev scheme23 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57d5d5331ce37fd6

def addr23 : ℕ → ℕ := fun j => readGuide #[0xf000000000000000000000000000000000000000000000005900000000000000000000000000000000000000b90000000000000000000000b800000000000000000000000000000000000000000000000000000000000000000000000000000000000000e800000000000000000000000000000000000000b0000000000000000000000000000000000000000000000000000000a80000000000000000000000a1000000e00000000000000099000000a00000000000000098000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001300000012800000000000000000000000000000000000000d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000000000000000000110000000000000000000000000000000c80000000000000000000000000000000000000000000000000000011900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009000000000000000000000008900000088000000000000000000000000000000000000008100000000000000000000000000000000000000000000000000000000000000800000007800000000000000000000000000000000000000000000000000000000000000000000005800000000000000000000000000000108000000000000000000000000000001000000000000000120000000000000006900000071000000000000000000000061000000000000000000000000000000700000006800000000000001180000000000000060000000000000000000000000000000000000000000000000000000f8000000000000000000000000000000000000000000000131000000000000000000000000000000000000000000000000000000c000000000000000d8] (j % 191)

abbrev scheme24 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ac655a24c07ad398

def addr24 : ℕ → ℕ := fun j => readGuide #[0x1680000001c00000000000001480000016000000000000001700000000000000000000001580000014000000138000001780000015000000000] (j % 15)

abbrev scheme25 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_793cf3fcf9749efd

def addr25 : ℕ → ℕ := fun j => match j with
      | 2546 => 384
      | _ => 0

abbrev scheme26 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_73a4e2741c496f50

def addr26 : ℕ → ℕ := fun j => readGuide #[0x2780000000000000000000000000000000000000270000002200000000000000268000000000000000000000000000000240000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000002c00000000000000000000000000000000000000000000000000000000000002180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001d0000001c8000000000000000000000000000002a000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000210000001b8000001b0000002480000000000000000000000000000000000000000000000000000025800000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000001a8000001f80000000000000250000001f00000024000000000000002980000000000000290000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000028800000000000000000000000000000000000000000000019800000280000000000000000000000000000001e800000000000000000000000000000190000000000000018800000000000001e0000001d8000000000000000000000000000000000000000000000000000000000000023800000000000000000000000000000230000000000000000000000208000000000000000000000000000002280000000000000000] (j % 163)

abbrev scheme27 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8463234dbd63d8c

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_8a315e0bab7f2203

def addr28 : ℕ → ℕ := fun j => match j with
      | 939 => 680
      | 1388 => 688
      | 2540 => 696
      | 3270 => 704
      | _ => 0

abbrev scheme31 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_d754448abb15d022

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b9044fdae1853cf9

def addr32 : ℕ → ℕ := fun j => match j with
      | 818 => 712
      | 1146 => 720
      | _ => 0

abbrev scheme36 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_83e629b4ec102aac

def addr36 : ℕ → ℕ := fun j => match j with
      | 750 => 728
      | 821 => 736
      | 2483 => 744
      | _ => 0

abbrev scheme38 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e0f8efc533f819db

def addr38 : ℕ → ℕ := fun j => readGuide #[0x308000000000000003500000000000002f10000030000000330000000000000000000000319000000000000000000000000000002f0000000000000000000000318000003280000032000000000000003100000000000000000000000000000003400000000000003400000033800000000000002f800000000000000000000031100000000] (j % 35)

abbrev scheme39 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_4312e2679ae9b1db

def addr39 : ℕ → ℕ := fun j => match j with
      | 2414 => 840
      | 2758 => 848
      | _ => 0

abbrev scheme40 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_0c8f2a079f15c793

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_93ffeb8745fb4376

def addr41 : ℕ → ℕ := fun j => match j with
      | 2414 => 856
      | 3690 => 864
      | _ => 0

abbrev scheme44 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_709d807bfb60e5b9

def addr44 : ℕ → ℕ := fun j => readGuide #[0x3c000000000000003a000000000000000000000041000000399000003980000000000000000000000000000000000000000000003900000000000000000000004200000000000000000000000000000038800000000000003f8000003b8000000000000000000000000000000000000040800000000000000000000000000000000000003f0000000000000000000000000000003800000000000000004000004180000000000000379000000000000043000000000000000000000000000000000000004290000036900000378000003b0000003a8000003700000000000000000000003b90000000000000000000000000000000000000411000000000000000000000000000000000000000000000000000000000000000000000000000003e80000000000000000000003680000000000000000000000000000003c000003d1000003e000000000000000000000000000000000000003a900000000000003d800000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003d000000000000000000000000000000000000000000000000000000000000004280000000000000000000000000000000000000000000003c800000000] (j % 122)

abbrev scheme45 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_feff5560ef495726

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme46 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_520c750c4cb46653

def addr46 : ℕ → ℕ := fun j => match j with
      | 1385 => 1080
      | 2525 => 12
      | _ => 0

abbrev scheme47 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_1243c8aca172f038

def addr47 : ℕ → ℕ := fun j => match j with
      | 830 => 1088
      | 1131 => 1096
      | _ => 0

abbrev scheme50 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9f81a3131bf34d9e

def addr50 : ℕ → ℕ := fun j => match j with
      | 748 => 20
      | 1269 => 1104
      | 3782 => 1112
      | _ => 0

abbrev scheme51 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_df94b96bd3ee1bf5

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_46c2b2b54aa5c27f

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_71577aecc9d339d0

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_f6ef3961775102f5

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_8bce41bba02deb1b

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_ed655ee0c1a0e667

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_7dc9624c9ff6f5d6

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_51023a6fc0b0b072

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_339f0a22cb50d96e

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_599368fcd68633c3

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_fb4e5112f8f9d0cd

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨6, some ⟨scheme1, [2], addr1⟩⟩
  | 2 => ⟨6, some ⟨scheme2, [2, 5], addr2⟩⟩
  | 3 => ⟨6, some ⟨scheme3, [1], addr3⟩⟩
  | 6 => ⟨6, some ⟨scheme6, [1, 2], addr6⟩⟩
  | 7 => ⟨6, some ⟨scheme7, [2], addr7⟩⟩
  | 8 => ⟨6, some ⟨scheme8, [2], addr8⟩⟩
  | 9 => ⟨6, some ⟨scheme9, [2], addr9⟩⟩
  | 10 => ⟨6, some ⟨scheme10, [1], addr10⟩⟩
  | 11 => ⟨6, some ⟨scheme11, [2], addr11⟩⟩
  | 14 => ⟨6, some ⟨scheme14, [1], addr14⟩⟩
  | 15 => ⟨6, some ⟨scheme15, [2], addr15⟩⟩
  | 16 => ⟨12, some ⟨scheme16, [1, 5, 11, 12, 0, 2, 8, 13, 14], addr16⟩⟩
  | 18 => ⟨12, some ⟨scheme18, [1, 2, 3, 13, 5, 7, 15], addr18⟩⟩
  | 19 => ⟨12, some ⟨scheme19, [1, 2, 0, 12, 16, 17, 18, 19], addr19⟩⟩
  | 20 => ⟨12, some ⟨scheme20, [1, 2, 7, 0, 17, 16, 13, 12, 20, 3], addr20⟩⟩
  | 22 => ⟨12, some ⟨scheme22, [1, 2, 14, 0, 13, 16, 20, 12, 19], addr22⟩⟩
  | 23 => ⟨12, some ⟨scheme23, [1, 17, 2, 21, 12, 14, 16, 22, 3, 23, 0, 24, 25, 26, 27, 28, 8, 11, 29, 30], addr23⟩⟩
  | 24 => ⟨12, some ⟨scheme24, [1, 3, 12, 5, 27, 16, 2, 14, 21, 31, 32, 33], addr24⟩⟩
  | 25 => ⟨12, some ⟨scheme25, [1, 0, 12, 15, 17, 16, 3, 2, 25, 23, 33], addr25⟩⟩
  | 26 => ⟨12, some ⟨scheme26, [1, 2, 12, 23, 0, 3, 14, 16, 9, 17, 25, 27, 11, 33, 30, 28, 24, 34, 35, 36, 37], addr26⟩⟩
  | 27 => ⟨12, some ⟨scheme27, [1, 0, 21, 9, 24, 3, 2, 11, 20, 23], addr27⟩⟩
  | 28 => ⟨12, some ⟨scheme28, [1, 9, 23, 0, 3, 11, 16, 38], addr28⟩⟩
  | 31 => ⟨12, some ⟨scheme31, [0, 1, 11, 25, 16, 39, 3, 2, 8, 20, 21], addr31⟩⟩
  | 32 => ⟨12, some ⟨scheme32, [9, 2, 1, 0, 24, 12, 15, 21, 3, 28, 16, 40, 41], addr32⟩⟩
  | 36 => ⟨12, some ⟨scheme36, [1, 16, 2, 12, 42, 0, 9, 11, 20, 43], addr36⟩⟩
  | 38 => ⟨12, some ⟨scheme38, [1, 3, 25, 2, 12, 23, 33, 44], addr38⟩⟩
  | 39 => ⟨12, some ⟨scheme39, [1, 2, 16, 3, 0, 20, 23, 9, 45], addr39⟩⟩
  | 40 => ⟨12, some ⟨scheme40, [16, 1, 0, 3, 12], addr40⟩⟩
  | 41 => ⟨12, some ⟨scheme41, [1, 0, 2, 3, 15, 12, 16, 17, 46], addr41⟩⟩
  | 44 => ⟨12, some ⟨scheme44, [1, 2, 11, 3, 0, 23, 16, 17, 12, 34, 25, 29, 15, 33, 35, 46, 27, 28, 10, 47], addr44⟩⟩
  | 45 => ⟨12, some ⟨scheme45, [1, 2, 16, 23, 42, 0, 10, 18, 20, 12], addr45⟩⟩
  | 46 => ⟨12, some ⟨scheme46, [1, 0, 23, 21, 3, 15, 17, 2, 12, 41, 48], addr46⟩⟩
  | 47 => ⟨12, some ⟨scheme47, [9, 23, 16, 1, 2, 7, 42, 0, 20], addr47⟩⟩
  | 50 => ⟨12, some ⟨scheme50, [1, 3, 11, 0, 28, 23, 2, 18, 37, 16], addr50⟩⟩
  | 51 => ⟨18, some ⟨scheme51, [0, 11], addr51⟩⟩
  | 52 => ⟨18, some ⟨scheme52, [1, 12], addr52⟩⟩
  | 54 => ⟨18, some ⟨scheme54, [0, 11], addr54⟩⟩
  | 55 => ⟨18, some ⟨scheme55, [0, 1, 12, 2, 3, 4, 5, 6, 13, 7, 14, 8, 15], addr55⟩⟩
  | 56 => ⟨18, some ⟨scheme56, [0, 13, 6, 1], addr56⟩⟩
  | 58 => ⟨18, some ⟨scheme58, [1, 12], addr58⟩⟩
  | 59 => ⟨18, some ⟨scheme59, [0, 13], addr59⟩⟩
  | 60 => ⟨18, some ⟨scheme60, [4, 13, 2, 3, 0, 16, 17, 18], addr60⟩⟩
  | 62 => ⟨18, some ⟨scheme62, [0, 13], addr62⟩⟩
  | 63 => ⟨18, some ⟨scheme63, [1, 12], addr63⟩⟩
  | 64 => ⟨18, some ⟨scheme64, [0, 13, 6, 1], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[1], [(8, 7), (7, 8), (8, 7), (5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot6_241
