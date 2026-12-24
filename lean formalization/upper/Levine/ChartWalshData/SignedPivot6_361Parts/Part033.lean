import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot6_361Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot6_361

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

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme9 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_bf90f40a728b6c9b

abbrev addr9 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme10 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_a98ce0a38c0c6511

abbrev addr10 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme11 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_2f73e6aa9d30bd08

abbrev addr11 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme12 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_589bac0bd4a0783e

abbrev addr12 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme13 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_547d1dee183e8cfb

abbrev addr13 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7c21e8870a53aac3

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_6bf63e47dfd30fd4

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7b1f90abe9dc6149

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_d581fd186c25d4ae

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_f1d51031f10e3ab1

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57d5d5331ce37fd6

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ac655a24c07ad398

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_793cf3fcf9749efd

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_73a4e2741c496f50

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8463234dbd63d8c

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_8a315e0bab7f2203

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_3893178e4d8d96bf

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_32a94e5b60bea2f0

def addr30 : ℕ → ℕ := fun j => readGuide #[0xb0000000a80000202c00000000000020040000000000000000000000c0000020240000000000000000000000000000000000000000000000000000000000002014000000000000201c000000e0000000000000000000000000000000d800000000000000b8000000d0000000000000203c000000c80000000000000000] (j % 34)

abbrev scheme31 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_d754448abb15d022

def addr31 : ℕ → ℕ := fun j => readGuide #[0x1180000000000000120000000f000000108000000000000010100000000000001000000000000000000000000e8000000000000200c0000000000000000000000000000011000000000000000f80000000000000000000000000000000000000000] (j % 25)

abbrev scheme32 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b9044fdae1853cf9

def addr32 : ℕ → ℕ := fun j => match j with
      | 2046 => 8244
      | 3219 => 296
      | _ => 0

abbrev scheme33 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_de8d179a944a7f7d

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e5eaea70aa3476ec

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme35 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9a7bd2f40b8b4bf8

abbrev addr35 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_83e629b4ec102aac

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c1d3d2235859bc2e

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e0f8efc533f819db

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_4312e2679ae9b1db

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_feff5560ef495726

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_df94b96bd3ee1bf5

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_46c2b2b54aa5c27f

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_be21c50ab7491dc1

def addr53 : ℕ → ℕ := fun j => readGuide #[0x8000000000000000000000000000000000000000000000000000000200000001800000028000000000000001000000030] (j % 13)

abbrev scheme54 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_71577aecc9d339d0

def addr54 : ℕ → ℕ := fun j => match j with
      | 100287 => 56
      | _ => 0

abbrev scheme55 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_f6ef3961775102f5

def addr55 : ℕ → ℕ := fun j => readGuide #[0x14000000150000000c00000000000000050000000000000000000000000000000000000004000000000000000000000041000000000000000000000040] (j % 17)

abbrev scheme56 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_8bce41bba02deb1b

def addr56 : ℕ → ℕ := fun j => readGuide #[0x580000000000000050000000000000007000000000000000680000004800000060] (j % 9)

abbrev scheme57 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_23de92493b697418

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_ed655ee0c1a0e667

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_7dc9624c9ff6f5d6

def addr59 : ℕ → ℕ := fun j => readGuide #[0xa000000098000000000000000000000078000000000000000000000088000000000000008000000090] (j % 11)

abbrev scheme62 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_339f0a22cb50d96e

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_599368fcd68633c3

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨6, some ⟨scheme1, [1], addr1⟩⟩
  | 2 => ⟨6, some ⟨scheme2, [1], addr2⟩⟩
  | 3 => ⟨6, some ⟨scheme3, [1], addr3⟩⟩
  | 6 => ⟨6, some ⟨scheme6, [1], addr6⟩⟩
  | 7 => ⟨6, some ⟨scheme7, [1], addr7⟩⟩
  | 8 => ⟨6, some ⟨scheme8, [1], addr8⟩⟩
  | 9 => ⟨6, some ⟨scheme9, [1], addr9⟩⟩
  | 10 => ⟨6, some ⟨scheme10, [1], addr10⟩⟩
  | 11 => ⟨6, some ⟨scheme11, [1], addr11⟩⟩
  | 12 => ⟨6, some ⟨scheme12, [5, 1], addr12⟩⟩
  | 13 => ⟨6, some ⟨scheme13, [1], addr13⟩⟩
  | 16 => ⟨12, some ⟨scheme16, [1], addr16⟩⟩
  | 18 => ⟨12, some ⟨scheme18, [1], addr18⟩⟩
  | 19 => ⟨12, some ⟨scheme19, [1], addr19⟩⟩
  | 20 => ⟨12, some ⟨scheme20, [1], addr20⟩⟩
  | 22 => ⟨12, some ⟨scheme22, [1], addr22⟩⟩
  | 23 => ⟨12, some ⟨scheme23, [1], addr23⟩⟩
  | 24 => ⟨12, some ⟨scheme24, [1], addr24⟩⟩
  | 25 => ⟨12, some ⟨scheme25, [1], addr25⟩⟩
  | 26 => ⟨12, some ⟨scheme26, [1], addr26⟩⟩
  | 27 => ⟨12, some ⟨scheme27, [1], addr27⟩⟩
  | 28 => ⟨12, some ⟨scheme28, [1], addr28⟩⟩
  | 29 => ⟨12, some ⟨scheme29, [9, 3, 18, 19, 1, 20, 8, 7], addr29⟩⟩
  | 30 => ⟨12, some ⟨scheme30, [9, 4, 19, 20, 5, 21, 1, 18, 3, 22, 15, 8, 23], addr30⟩⟩
  | 31 => ⟨12, some ⟨scheme31, [9, 7, 1, 18, 8, 19, 4, 22, 5, 16, 20, 17, 24], addr31⟩⟩
  | 32 => ⟨12, some ⟨scheme32, [9, 7, 18, 1, 4, 22, 20, 8], addr32⟩⟩
  | 33 => ⟨12, some ⟨scheme33, [1], addr33⟩⟩
  | 34 => ⟨12, some ⟨scheme34, [1], addr34⟩⟩
  | 35 => ⟨12, some ⟨scheme35, [1], addr35⟩⟩
  | 36 => ⟨12, some ⟨scheme36, [1], addr36⟩⟩
  | 37 => ⟨12, some ⟨scheme37, [7, 22, 9, 19, 8, 1, 20], addr37⟩⟩
  | 38 => ⟨12, some ⟨scheme38, [1], addr38⟩⟩
  | 39 => ⟨12, some ⟨scheme39, [1], addr39⟩⟩
  | 45 => ⟨12, some ⟨scheme45, [1], addr45⟩⟩
  | 51 => ⟨18, some ⟨scheme51, [0, 1, 18, 19], addr51⟩⟩
  | 52 => ⟨18, some ⟨scheme52, [0, 1, 18, 19], addr52⟩⟩
  | 53 => ⟨18, some ⟨scheme53, [1, 2, 19, 3, 20, 21, 4, 5, 22, 6, 23, 24, 7, 8, 25, 26, 27, 28, 29, 30, 31], addr53⟩⟩
  | 54 => ⟨18, some ⟨scheme54, [4, 1, 20, 7, 2, 21, 30, 3, 5, 32, 9, 23, 22, 33, 25, 34, 35, 36, 37, 38, 27, 10, 39, 40], addr54⟩⟩
  | 55 => ⟨18, some ⟨scheme55, [3, 20, 9, 4, 21, 5, 2, 22, 1, 7, 35, 8, 34, 25, 11, 32, 39, 12, 13], addr55⟩⟩
  | 56 => ⟨18, some ⟨scheme56, [3, 1, 20, 4, 26, 32, 19, 31, 24, 8, 9, 21, 22, 25, 28, 41, 42, 43, 44, 30, 34, 45, 46, 47], addr56⟩⟩
  | 57 => ⟨18, some ⟨scheme57, [1, 19], addr57⟩⟩
  | 58 => ⟨18, some ⟨scheme58, [1, 19], addr58⟩⟩
  | 59 => ⟨18, some ⟨scheme59, [7, 20, 4, 1, 21, 30, 41, 36, 25, 48, 8, 22, 11, 32, 34, 24, 5, 35, 31, 43, 42, 49, 50, 51, 2, 33, 14, 52, 53, 54], addr59⟩⟩
  | 62 => ⟨18, some ⟨scheme62, [1, 19], addr62⟩⟩
  | 63 => ⟨18, some ⟨scheme63, [1, 19], addr63⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 0, 2], [(9, 6), (6, 9), (9, 6), (5, 4), (4, 5), (5, 4), (2, 1), (1, 3), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot6_361
