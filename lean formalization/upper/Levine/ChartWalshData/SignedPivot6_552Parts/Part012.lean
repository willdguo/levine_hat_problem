import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot6_552Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot6_552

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

abbrev scheme11 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_2f73e6aa9d30bd08

abbrev addr11 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme13 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_547d1dee183e8cfb

abbrev addr13 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme14 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_50cf973ada4a083f

abbrev addr14 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7c21e8870a53aac3

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_3c11b64cb9f4a589

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_6bf63e47dfd30fd4

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_7b1f90abe9dc6149

def addr19 : ℕ → ℕ := fun j => match j with
      | 2964 => 4
      | 2994 => 5
      | _ => 0

abbrev scheme20 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_d581fd186c25d4ae

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_5d1a1f20096b26f1

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_f1d51031f10e3ab1

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57d5d5331ce37fd6

def addr23 : ℕ → ℕ := fun j => match j with
      | 2249 => 6
      | _ => 0

abbrev scheme24 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ac655a24c07ad398

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme26 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_73a4e2741c496f50

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8463234dbd63d8c

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_8a315e0bab7f2203

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_de8d179a944a7f7d

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e5eaea70aa3476ec

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_83e629b4ec102aac

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c1d3d2235859bc2e

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e0f8efc533f819db

def addr38 : ℕ → ℕ := fun j => readGuide #[0xa000000000000000000000000000000000000000800000000000000000000000000000009000000000000000c000000000000000b00000000] (j % 17)

abbrev scheme39 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_4312e2679ae9b1db

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme40 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_0c8f2a079f15c793

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_93ffeb8745fb4376

abbrev addr41 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_3ce8454a6dbfbcd5

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_32df1a1fc81ee662

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9f81a3131bf34d9e

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_df94b96bd3ee1bf5

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_46c2b2b54aa5c27f

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_be21c50ab7491dc1

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_71577aecc9d339d0

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_f6ef3961775102f5

def addr55 : ℕ → ℕ := fun j => match j with
      | 38190 => 2
      | _ => 0

abbrev scheme56 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_8bce41bba02deb1b

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_23de92493b697418

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_ed655ee0c1a0e667

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_599368fcd68633c3

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme64 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_fb4e5112f8f9d0cd

abbrev addr64 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_0900035163e1c441

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨6, some ⟨scheme1, [1], addr1⟩⟩
  | 2 => ⟨6, some ⟨scheme2, [1], addr2⟩⟩
  | 3 => ⟨6, some ⟨scheme3, [3], addr3⟩⟩
  | 4 => ⟨6, some ⟨scheme4, [1], addr4⟩⟩
  | 5 => ⟨6, some ⟨scheme5, [3], addr5⟩⟩
  | 6 => ⟨6, some ⟨scheme6, [1], addr6⟩⟩
  | 7 => ⟨6, some ⟨scheme7, [3], addr7⟩⟩
  | 8 => ⟨6, some ⟨scheme8, [11], addr8⟩⟩
  | 11 => ⟨6, some ⟨scheme11, [3], addr11⟩⟩
  | 13 => ⟨6, some ⟨scheme13, [1], addr13⟩⟩
  | 14 => ⟨6, some ⟨scheme14, [3], addr14⟩⟩
  | 16 => ⟨12, some ⟨scheme16, [1], addr16⟩⟩
  | 17 => ⟨12, some ⟨scheme17, [1], addr17⟩⟩
  | 18 => ⟨12, some ⟨scheme18, [1, 5, 14], addr18⟩⟩
  | 19 => ⟨12, some ⟨scheme19, [1, 15], addr19⟩⟩
  | 20 => ⟨12, some ⟨scheme20, [1], addr20⟩⟩
  | 21 => ⟨12, some ⟨scheme21, [1], addr21⟩⟩
  | 22 => ⟨12, some ⟨scheme22, [1, 14], addr22⟩⟩
  | 23 => ⟨12, some ⟨scheme23, [11, 3, 1, 15, 16, 13, 17, 18], addr23⟩⟩
  | 24 => ⟨12, some ⟨scheme24, [11, 14, 3, 1, 18], addr24⟩⟩
  | 26 => ⟨12, some ⟨scheme26, [10, 3, 1, 18, 16], addr26⟩⟩
  | 27 => ⟨12, some ⟨scheme27, [1], addr27⟩⟩
  | 28 => ⟨12, some ⟨scheme28, [1], addr28⟩⟩
  | 33 => ⟨12, some ⟨scheme33, [10, 3, 14, 18, 1], addr33⟩⟩
  | 34 => ⟨12, some ⟨scheme34, [1, 14], addr34⟩⟩
  | 36 => ⟨12, some ⟨scheme36, [1, 15, 19], addr36⟩⟩
  | 37 => ⟨12, some ⟨scheme37, [1, 8], addr37⟩⟩
  | 38 => ⟨12, some ⟨scheme38, [11, 1, 7, 18, 3, 19, 20, 21, 22], addr38⟩⟩
  | 39 => ⟨12, some ⟨scheme39, [1], addr39⟩⟩
  | 40 => ⟨12, some ⟨scheme40, [1], addr40⟩⟩
  | 41 => ⟨12, some ⟨scheme41, [1], addr41⟩⟩
  | 42 => ⟨12, some ⟨scheme42, [1], addr42⟩⟩
  | 43 => ⟨12, some ⟨scheme43, [1, 19], addr43⟩⟩
  | 50 => ⟨12, some ⟨scheme50, [1], addr50⟩⟩
  | 51 => ⟨18, some ⟨scheme51, [0, 1, 14], addr51⟩⟩
  | 52 => ⟨18, some ⟨scheme52, [0, 1, 2, 14, 15, 3], addr52⟩⟩
  | 53 => ⟨18, some ⟨scheme53, [2, 15, 1, 3, 14], addr53⟩⟩
  | 54 => ⟨18, some ⟨scheme54, [3, 1, 14], addr54⟩⟩
  | 55 => ⟨18, some ⟨scheme55, [1, 3, 4, 14, 2, 5, 15, 6, 7, 8, 9, 10, 11], addr55⟩⟩
  | 56 => ⟨18, some ⟨scheme56, [2, 15, 1], addr56⟩⟩
  | 57 => ⟨18, some ⟨scheme57, [2, 15, 1], addr57⟩⟩
  | 58 => ⟨18, some ⟨scheme58, [10, 5, 14, 3, 16, 7, 17], addr58⟩⟩
  | 63 => ⟨18, some ⟨scheme63, [3, 17, 1, 16, 4, 12, 18], addr63⟩⟩
  | 64 => ⟨18, some ⟨scheme64, [2, 15, 1, 14], addr64⟩⟩
  | 65 => ⟨18, some ⟨scheme65, [2, 15, 1], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x2]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(9, 8), (9, 7), (9, 6), (9, 5), (9, 4), (9, 0), (6, 5), (5, 6), (6, 5), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot6_552
