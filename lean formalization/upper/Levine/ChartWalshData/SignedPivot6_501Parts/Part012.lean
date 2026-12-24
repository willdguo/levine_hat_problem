import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot6_501Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot6_501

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

abbrev scheme4 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_acb43fe6b3eeb8c5

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_8251af93c27cb012

abbrev addr5 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_f8627b76ebaed6c3

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme7 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_ae8e75c30b8c9b69

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_8ec2db3490b656b0

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_bf90f40a728b6c9b

abbrev addr9 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7c21e8870a53aac3

def addr16 : ℕ → ℕ := fun j => readGuide #[0x1f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000001800000000000000040000000000000000000000000000001b000000270000000000000000000000000000000000000000000000000000001200000000000000000000000000000019000000000000000000000000000000140000000000000000000000000000001000000000000000000000000d0000000000000000000000130000000c0000000000000000000000000000002800000000000000000000000000000000000000000000000000000000000000000000000000000024000000000000000000000000000000300000000000000021000000000000000000000011000000000000000000000000000000150000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f0000000000000000000000000000000000000009000000000000001e00000000000000080000000000000000000000000000000b0000000000000000000000000000000000000031000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000001c00000000000000000000000000000000000000000000002c00000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000] (j % 146)

abbrev scheme17 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_3c11b64cb9f4a589

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_6bf63e47dfd30fd4

def addr18 : ℕ → ℕ := fun j => readGuide #[0x5000000000000000000000000000000000000000000000000000000000000000000000003600000039000000000000005400000044000000000000000000000035000000000000000000000000000000000000000000000000000000000000000000000048000000000000000000000000000000000000000000000000000000000000000000000000000000000000003400000000000000000000000000000000000000000000004000000000000000380000000000000000000000000000000000000000000000000000000000000000000000000000003d00000000000000000000000000000037000000000000000000000000000000000000003c0000004c0000004b0000000000000000] (j % 69)

abbrev scheme19 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7b1f90abe9dc6149

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_d581fd186c25d4ae

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_5d1a1f20096b26f1

def addr21 : ℕ → ℕ := fun j => readGuide #[0x7800000000000000000000000000000000000000000000000000000072000000630000005f00000000000000000000006c00000000000000000000007f00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007e000000000000000000000000000000000000000000000000000000000000006b0000000000000000000000600000005c00000000000000000000000000000000000000000000000000000000000000000000006d000000000000000000000059000000000000000000000000000000680000000000000000000000000000005800000000000000000000006400000000000000000000000000000000000000880000000000000000000000610000006900000080000000000000006200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007c000000000000006a0000000000000000000000000000005a0000008300000000000000000000000000000000000000000000000000000000000000000000007000000065000000000000000000000000000000000000000000000000000000840000000000000000000000000000007400000000000000000000000000000000000000000000005b00000000000000000000000000000000000000000000000000000000000000000000000000000000] (j % 134)

abbrev scheme22 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_f1d51031f10e3ab1

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57d5d5331ce37fd6

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ac655a24c07ad398

def addr24 : ℕ → ℕ := fun j => readGuide #[0x9400000000000000000000008d000000000000000000000000000000000000000000000098000000000000009000000000000000000000008c0000000000000000] (j % 17)

abbrev scheme25 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_793cf3fcf9749efd

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8463234dbd63d8c

def addr27 : ℕ → ℕ := fun j => readGuide #[0xa10000000000000000000000c4000000a4000000a90000000000000000000000000000000000000000000000000000000000000000000000b1000000a800000000000000000000000000000000000000a0000000dc00000000000000d400000000000000c00000000000000000000000c8000000b400000000000000000000000000000000000000000000000000000000000000d0000000b00000009c0000000000000000000000000000000000000000000000cc000000bc000000c1000000a5000000000000000000000000000000000000000000000000000000ac00000000000000d80000000000000000000000b800000000] (j % 62)

abbrev scheme29 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_3893178e4d8d96bf

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_32a94e5b60bea2f0

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_d754448abb15d022

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b9044fdae1853cf9

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e5eaea70aa3476ec

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_83e629b4ec102aac

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_df94b96bd3ee1bf5

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_46c2b2b54aa5c27f

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_be21c50ab7491dc1

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_71577aecc9d339d0

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_f6ef3961775102f5

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_8bce41bba02deb1b

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_23de92493b697418

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_ed655ee0c1a0e667

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_339f0a22cb50d96e

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨6, some ⟨scheme1, [7], addr1⟩⟩
  | 2 => ⟨6, some ⟨scheme2, [1], addr2⟩⟩
  | 3 => ⟨6, some ⟨scheme3, [7], addr3⟩⟩
  | 4 => ⟨6, some ⟨scheme4, [7], addr4⟩⟩
  | 5 => ⟨6, some ⟨scheme5, [7], addr5⟩⟩
  | 6 => ⟨6, some ⟨scheme6, [7], addr6⟩⟩
  | 7 => ⟨6, some ⟨scheme7, [7], addr7⟩⟩
  | 8 => ⟨6, some ⟨scheme8, [7], addr8⟩⟩
  | 9 => ⟨6, some ⟨scheme9, [7], addr9⟩⟩
  | 16 => ⟨12, some ⟨scheme16, [1, 13, 7, 14, 15, 8, 3, 16, 17], addr16⟩⟩
  | 17 => ⟨12, some ⟨scheme17, [7], addr17⟩⟩
  | 18 => ⟨12, some ⟨scheme18, [1, 7, 15, 13, 11, 3, 18, 9, 5, 14, 17, 19], addr18⟩⟩
  | 19 => ⟨12, some ⟨scheme19, [7], addr19⟩⟩
  | 20 => ⟨12, some ⟨scheme20, [7], addr20⟩⟩
  | 21 => ⟨12, some ⟨scheme21, [1, 7, 3, 13, 18, 4, 20, 8, 15, 14, 21], addr21⟩⟩
  | 22 => ⟨12, some ⟨scheme22, [7], addr22⟩⟩
  | 23 => ⟨12, some ⟨scheme23, [7], addr23⟩⟩
  | 24 => ⟨12, some ⟨scheme24, [1, 7, 12, 15, 3, 13, 18], addr24⟩⟩
  | 25 => ⟨12, some ⟨scheme25, [7], addr25⟩⟩
  | 27 => ⟨12, some ⟨scheme27, [1, 7, 13, 3, 14, 2, 18, 9, 8, 4, 22], addr27⟩⟩
  | 29 => ⟨12, some ⟨scheme29, [7], addr29⟩⟩
  | 30 => ⟨12, some ⟨scheme30, [7], addr30⟩⟩
  | 31 => ⟨12, some ⟨scheme31, [7], addr31⟩⟩
  | 32 => ⟨12, some ⟨scheme32, [7], addr32⟩⟩
  | 34 => ⟨12, some ⟨scheme34, [7], addr34⟩⟩
  | 36 => ⟨12, some ⟨scheme36, [7], addr36⟩⟩
  | 51 => ⟨18, some ⟨scheme51, [0, 1, 13, 2, 14, 3, 4, 15, 5, 16, 6, 17, 18, 19, 20, 7], addr51⟩⟩
  | 52 => ⟨18, some ⟨scheme52, [7, 1, 13, 2, 14, 5, 15, 16, 3, 21, 22, 23], addr52⟩⟩
  | 53 => ⟨18, some ⟨scheme53, [7, 13], addr53⟩⟩
  | 54 => ⟨18, some ⟨scheme54, [7, 13], addr54⟩⟩
  | 55 => ⟨18, some ⟨scheme55, [3, 7, 14, 2, 1, 21, 20, 8, 4], addr55⟩⟩
  | 56 => ⟨18, some ⟨scheme56, [2, 14, 7, 8, 1, 21, 24, 3, 15, 9, 25, 26, 27], addr56⟩⟩
  | 57 => ⟨18, some ⟨scheme57, [7, 13], addr57⟩⟩
  | 58 => ⟨18, some ⟨scheme58, [7, 13], addr58⟩⟩
  | 62 => ⟨18, some ⟨scheme62, [1, 7, 14, 2, 20, 3, 13, 28, 24, 29, 21, 10, 30], addr62⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x7]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 2, 1, 3, 1, 0, 2], [(9, 8), (8, 9), (9, 8), (7, 6), (6, 7), (7, 6), (1, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot6_501
