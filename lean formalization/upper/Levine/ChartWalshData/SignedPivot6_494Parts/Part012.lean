import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot6_494Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot6_494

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

abbrev scheme5 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_8251af93c27cb012

abbrev addr5 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_f8627b76ebaed6c3

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme15 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_e1d421cc799579d2

abbrev addr15 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7c21e8870a53aac3

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_3c11b64cb9f4a589

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_6bf63e47dfd30fd4

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7b1f90abe9dc6149

def addr19 : ℕ → ℕ := fun j => match j with
      | 1420 => 1
      | 1989 => 2
      | _ => 0

abbrev scheme22 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_f1d51031f10e3ab1

def addr22 : ℕ → ℕ := fun j => readGuide #[0x90000000000000000000000000000000600000004000000080000000500000007] (j % 10)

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

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_d754448abb15d022

def addr31 : ℕ → ℕ := fun j => match j with
      | 2138 => 10
      | 3354 => 12
      | 3802 => 14
      | _ => 0

abbrev scheme32 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b9044fdae1853cf9

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_de8d179a944a7f7d

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_83e629b4ec102aac

def addr36 : ℕ → ℕ := fun j => readGuide #[0x150000000000000016000000120000000000000010000000140000000000000011] (j % 9)

abbrev scheme38 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e0f8efc533f819db

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_709d807bfb60e5b9

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_feff5560ef495726

def addr45 : ℕ → ℕ := fun j => readGuide #[0x190000001e00000000000000000000001a0000000000000018000000200000001c] (j % 11)

abbrev scheme46 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_520c750c4cb46653

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme47 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_1243c8aca172f038

abbrev addr47 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_67f295c6df6000a9

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme58 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_ed655ee0c1a0e667

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_7dc9624c9ff6f5d6

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_51023a6fc0b0b072

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_86b11c1d9b7f7535

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_339f0a22cb50d96e

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_599368fcd68633c3

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨6, some ⟨scheme1, [1], addr1⟩⟩
  | 2 => ⟨6, some ⟨scheme2, [6], addr2⟩⟩
  | 3 => ⟨6, some ⟨scheme3, [2], addr3⟩⟩
  | 5 => ⟨6, some ⟨scheme5, [6], addr5⟩⟩
  | 6 => ⟨6, some ⟨scheme6, [1], addr6⟩⟩
  | 8 => ⟨6, some ⟨scheme8, [1], addr8⟩⟩
  | 9 => ⟨6, some ⟨scheme9, [1], addr9⟩⟩
  | 10 => ⟨6, some ⟨scheme10, [6], addr10⟩⟩
  | 11 => ⟨6, some ⟨scheme11, [6], addr11⟩⟩
  | 12 => ⟨6, some ⟨scheme12, [6], addr12⟩⟩
  | 15 => ⟨6, some ⟨scheme15, [1], addr15⟩⟩
  | 16 => ⟨12, some ⟨scheme16, [1, 4, 8, 9, 10], addr16⟩⟩
  | 17 => ⟨12, some ⟨scheme17, [1, 4, 8, 10, 11], addr17⟩⟩
  | 18 => ⟨12, some ⟨scheme18, [1, 10, 4, 2, 11], addr18⟩⟩
  | 19 => ⟨12, some ⟨scheme19, [1, 11, 8, 12, 6, 9, 13, 14], addr19⟩⟩
  | 22 => ⟨12, some ⟨scheme22, [1, 12, 8, 9, 3], addr22⟩⟩
  | 23 => ⟨12, some ⟨scheme23, [1, 7, 8], addr23⟩⟩
  | 24 => ⟨12, some ⟨scheme24, [1, 7, 10, 2], addr24⟩⟩
  | 25 => ⟨12, some ⟨scheme25, [7, 1, 8, 6], addr25⟩⟩
  | 26 => ⟨12, some ⟨scheme26, [7, 1, 8, 2], addr26⟩⟩
  | 27 => ⟨12, some ⟨scheme27, [7, 8, 2], addr27⟩⟩
  | 28 => ⟨12, some ⟨scheme28, [7, 8], addr28⟩⟩
  | 29 => ⟨12, some ⟨scheme29, [1, 3, 7], addr29⟩⟩
  | 30 => ⟨12, some ⟨scheme30, [7, 6, 1, 15], addr30⟩⟩
  | 31 => ⟨12, some ⟨scheme31, [1, 3, 15, 7, 4, 2, 16], addr31⟩⟩
  | 32 => ⟨12, some ⟨scheme32, [1, 3, 8, 9], addr32⟩⟩
  | 33 => ⟨12, some ⟨scheme33, [1, 7, 15, 17, 5], addr33⟩⟩
  | 36 => ⟨12, some ⟨scheme36, [7, 1, 12, 15, 16, 18], addr36⟩⟩
  | 38 => ⟨12, some ⟨scheme38, [7, 1, 15, 5, 12], addr38⟩⟩
  | 44 => ⟨12, some ⟨scheme44, [1, 8, 7, 9], addr44⟩⟩
  | 45 => ⟨12, some ⟨scheme45, [7, 1, 8, 12, 4, 19], addr45⟩⟩
  | 46 => ⟨12, some ⟨scheme46, [7, 6, 15, 1, 3], addr46⟩⟩
  | 47 => ⟨12, some ⟨scheme47, [7, 1], addr47⟩⟩
  | 48 => ⟨12, some ⟨scheme48, [7, 1, 8], addr48⟩⟩
  | 51 => ⟨18, some ⟨scheme51, [0, 1, 8, 2], addr51⟩⟩
  | 52 => ⟨18, some ⟨scheme52, [0, 1, 8, 2], addr52⟩⟩
  | 53 => ⟨18, some ⟨scheme53, [1, 8, 3], addr53⟩⟩
  | 54 => ⟨18, some ⟨scheme54, [3, 1, 8, 4, 5], addr54⟩⟩
  | 55 => ⟨18, some ⟨scheme55, [4, 1, 2, 3, 8, 5], addr55⟩⟩
  | 58 => ⟨18, some ⟨scheme58, [5, 1, 8, 2], addr58⟩⟩
  | 59 => ⟨18, some ⟨scheme59, [1, 8, 5, 4], addr59⟩⟩
  | 60 => ⟨18, some ⟨scheme60, [3, 8, 5], addr60⟩⟩
  | 61 => ⟨18, some ⟨scheme61, [3, 8, 5, 2], addr61⟩⟩
  | 62 => ⟨18, some ⟨scheme62, [4, 1, 8, 3, 2], addr62⟩⟩
  | 63 => ⟨18, some ⟨scheme63, [3, 1, 8, 5, 2], addr63⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x3]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0], [(8, 7), (7, 8), (8, 7), (6, 9), (6, 8), (6, 7), (6, 4), (6, 0), (2, 1), (1, 3), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot6_494
