import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot6_502Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot6_502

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

abbrev scheme16 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7c21e8870a53aac3

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_3c11b64cb9f4a589

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_6bf63e47dfd30fd4

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7b1f90abe9dc6149

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_d581fd186c25d4ae

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_5d1a1f20096b26f1

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_f1d51031f10e3ab1

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57d5d5331ce37fd6

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ac655a24c07ad398

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8463234dbd63d8c

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c1d3d2235859bc2e

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_3ce8454a6dbfbcd5

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme65 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_0900035163e1c441

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨6, some ⟨scheme1, [4], addr1⟩⟩
  | 2 => ⟨6, some ⟨scheme2, [11], addr2⟩⟩
  | 3 => ⟨6, some ⟨scheme3, [11], addr3⟩⟩
  | 4 => ⟨6, some ⟨scheme4, [11], addr4⟩⟩
  | 5 => ⟨6, some ⟨scheme5, [0], addr5⟩⟩
  | 6 => ⟨6, some ⟨scheme6, [11], addr6⟩⟩
  | 7 => ⟨6, some ⟨scheme7, [4], addr7⟩⟩
  | 16 => ⟨12, some ⟨scheme16, [2, 1, 12, 0], addr16⟩⟩
  | 17 => ⟨12, some ⟨scheme17, [1, 0, 11, 13], addr17⟩⟩
  | 18 => ⟨12, some ⟨scheme18, [11, 4, 13, 14, 15], addr18⟩⟩
  | 19 => ⟨12, some ⟨scheme19, [11, 13], addr19⟩⟩
  | 20 => ⟨12, some ⟨scheme20, [11, 5, 2, 16, 17], addr20⟩⟩
  | 21 => ⟨12, some ⟨scheme21, [11, 18, 19], addr21⟩⟩
  | 22 => ⟨12, some ⟨scheme22, [11, 14, 15, 1], addr22⟩⟩
  | 23 => ⟨12, some ⟨scheme23, [11, 13, 4], addr23⟩⟩
  | 24 => ⟨12, some ⟨scheme24, [11, 0], addr24⟩⟩
  | 27 => ⟨12, some ⟨scheme27, [11, 13, 12], addr27⟩⟩
  | 37 => ⟨12, some ⟨scheme37, [11, 12, 1], addr37⟩⟩
  | 42 => ⟨12, some ⟨scheme42, [1, 7, 11, 4, 5], addr42⟩⟩
  | 51 => ⟨18, some ⟨scheme51, [0, 12], addr51⟩⟩
  | 52 => ⟨18, some ⟨scheme52, [0, 12], addr52⟩⟩
  | 53 => ⟨18, some ⟨scheme53, [0, 12], addr53⟩⟩
  | 54 => ⟨18, some ⟨scheme54, [0, 12], addr54⟩⟩
  | 55 => ⟨18, some ⟨scheme55, [0, 1, 2, 12, 3, 4, 5, 6, 7], addr55⟩⟩
  | 56 => ⟨18, some ⟨scheme56, [1, 0, 7, 12, 3, 4, 5, 13, 8, 9, 14, 15], addr56⟩⟩
  | 65 => ⟨18, some ⟨scheme65, [3, 1, 2, 0, 13, 14, 10, 8, 16, 4, 12], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 2, 1, 3, 1, 0, 2], [(9, 8), (8, 9), (9, 8), (7, 6), (6, 7), (7, 6), (1, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot6_502
