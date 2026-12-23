import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot6_205Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot6_205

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

abbrev scheme10 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_a98ce0a38c0c6511

abbrev addr10 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme11 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_2f73e6aa9d30bd08

abbrev addr11 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme12 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_589bac0bd4a0783e

abbrev addr12 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme13 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_547d1dee183e8cfb

abbrev addr13 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme14 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_50cf973ada4a083f

abbrev addr14 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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
      | 1244 => 2
      | _ => 0

abbrev scheme20 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_d581fd186c25d4ae

def addr20 : ℕ → ℕ := fun j => match j with
      | 849 => 4
      | 2385 => 8
      | _ => 0

abbrev scheme21 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_5d1a1f20096b26f1

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_f1d51031f10e3ab1

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57d5d5331ce37fd6

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ac655a24c07ad398

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_793cf3fcf9749efd

def addr25 : ℕ → ℕ := fun j => readGuide #[0x28000000000000001c000000000000002000000024000000000000000000000000000000000000001000000014000000000000000000000000000000180000000000000000000000000000000c] (j % 22)

abbrev scheme26 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_73a4e2741c496f50

def addr26 : ℕ → ℕ := fun j => match j with
      | 3484 => 44
      | _ => 0

abbrev scheme27 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8463234dbd63d8c

def addr27 : ℕ → ℕ := fun j => match j with
      | 981 => 48
      | _ => 0

abbrev scheme28 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_8a315e0bab7f2203

def addr28 : ℕ → ℕ := fun j => match j with
      | 1770 => 52
      | 3303 => 56
      | 3853 => 60
      | 3885 => 64
      | _ => 0

abbrev scheme29 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_3893178e4d8d96bf

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_32a94e5b60bea2f0

def addr30 : ℕ → ℕ := fun j => match j with
      | 977 => 68
      | _ => 0

abbrev scheme31 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_d754448abb15d022

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b9044fdae1853cf9

def addr32 : ℕ → ℕ := fun j => match j with
      | 1133 => 72
      | 1147 => 76
      | 1299 => 80
      | 3178 => 84
      | _ => 0

abbrev scheme33 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_de8d179a944a7f7d

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e5eaea70aa3476ec

def addr34 : ℕ → ℕ := fun j => match j with
      | 244 => 88
      | 1711 => 92
      | 3194 => 6
      | _ => 0

abbrev scheme35 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9a7bd2f40b8b4bf8

def addr35 : ℕ → ℕ := fun j => match j with
      | 3857 => 96
      | _ => 0

abbrev scheme36 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_83e629b4ec102aac

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c1d3d2235859bc2e

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_e0f8efc533f819db

def addr38 : ℕ → ℕ := fun j => match j with
      | 3466 => 100
      | _ => 0

abbrev scheme39 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_4312e2679ae9b1db

def addr39 : ℕ → ℕ := fun j => readGuide #[0x74000000780000006800000070000000000000006c00000000] (j % 7)

abbrev scheme40 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_0c8f2a079f15c793

abbrev addr40 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme41 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_93ffeb8745fb4376

def addr41 : ℕ → ℕ := fun j => match j with
      | 1147 => 124
      | 1702 => 128
      | _ => 0

abbrev scheme42 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_3ce8454a6dbfbcd5

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_32df1a1fc81ee662

def addr43 : ℕ → ℕ := fun j => match j with
      | 881 => 132
      | 2458 => 136
      | 3279 => 140
      | _ => 0

abbrev scheme44 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_709d807bfb60e5b9

def addr44 : ℕ → ℕ := fun j => match j with
      | 1937 => 144
      | _ => 0

abbrev scheme45 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_feff5560ef495726

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme46 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_520c750c4cb46653

def addr46 : ℕ → ℕ := fun j => match j with
      | 3857 => 148
      | _ => 0

abbrev scheme47 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_1243c8aca172f038

def addr47 : ℕ → ℕ := fun j => match j with
      | 1118 => 152
      | 1338 => 156
      | 3194 => 160
      | _ => 0

abbrev scheme48 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_67f295c6df6000a9

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_cd88204cef2a2bfb

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme50 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_9f81a3131bf34d9e

abbrev addr50 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨6, some ⟨scheme1, [1], addr1⟩⟩
  | 2 => ⟨6, some ⟨scheme2, [1], addr2⟩⟩
  | 3 => ⟨6, some ⟨scheme3, [1], addr3⟩⟩
  | 4 => ⟨6, some ⟨scheme4, [1], addr4⟩⟩
  | 5 => ⟨6, some ⟨scheme5, [1], addr5⟩⟩
  | 6 => ⟨6, some ⟨scheme6, [1], addr6⟩⟩
  | 7 => ⟨6, some ⟨scheme7, [3], addr7⟩⟩
  | 8 => ⟨6, some ⟨scheme8, [1], addr8⟩⟩
  | 9 => ⟨6, some ⟨scheme9, [1], addr9⟩⟩
  | 10 => ⟨6, some ⟨scheme10, [1], addr10⟩⟩
  | 11 => ⟨6, some ⟨scheme11, [1], addr11⟩⟩
  | 12 => ⟨6, some ⟨scheme12, [1], addr12⟩⟩
  | 13 => ⟨6, some ⟨scheme13, [1], addr13⟩⟩
  | 14 => ⟨6, some ⟨scheme14, [10], addr14⟩⟩
  | 15 => ⟨6, some ⟨scheme15, [1], addr15⟩⟩
  | 16 => ⟨12, some ⟨scheme16, [0, 1, 11, 2], addr16⟩⟩
  | 17 => ⟨12, some ⟨scheme17, [0], addr17⟩⟩
  | 18 => ⟨12, some ⟨scheme18, [1, 11, 3], addr18⟩⟩
  | 19 => ⟨12, some ⟨scheme19, [1, 3, 2, 12, 4, 5], addr19⟩⟩
  | 20 => ⟨12, some ⟨scheme20, [2, 11, 1, 3, 13, 6, 14], addr20⟩⟩
  | 21 => ⟨12, some ⟨scheme21, [2, 1, 3], addr21⟩⟩
  | 22 => ⟨12, some ⟨scheme22, [2, 11, 15], addr22⟩⟩
  | 23 => ⟨12, some ⟨scheme23, [4, 1, 11, 7], addr23⟩⟩
  | 24 => ⟨12, some ⟨scheme24, [4, 1, 11, 8], addr24⟩⟩
  | 25 => ⟨12, some ⟨scheme25, [5, 3, 11, 1, 13, 16, 12, 17], addr25⟩⟩
  | 26 => ⟨12, some ⟨scheme26, [2, 3, 13, 1, 11, 12], addr26⟩⟩
  | 27 => ⟨12, some ⟨scheme27, [1, 3, 13, 0, 18, 9], addr27⟩⟩
  | 28 => ⟨12, some ⟨scheme28, [3, 4, 13, 1, 11, 18, 19], addr28⟩⟩
  | 29 => ⟨12, some ⟨scheme29, [0, 6, 4, 11], addr29⟩⟩
  | 30 => ⟨12, some ⟨scheme30, [4, 12, 3, 13], addr30⟩⟩
  | 31 => ⟨12, some ⟨scheme31, [4, 3, 11, 7, 16], addr31⟩⟩
  | 32 => ⟨12, some ⟨scheme32, [2, 3, 4, 13, 19, 12, 10, 20, 21], addr32⟩⟩
  | 33 => ⟨12, some ⟨scheme33, [1, 3, 4, 11], addr33⟩⟩
  | 34 => ⟨12, some ⟨scheme34, [2, 11, 3, 8, 12], addr34⟩⟩
  | 35 => ⟨12, some ⟨scheme35, [2, 3, 11, 4, 22, 23], addr35⟩⟩
  | 36 => ⟨12, some ⟨scheme36, [2, 9, 3, 13, 11], addr36⟩⟩
  | 37 => ⟨12, some ⟨scheme37, [0, 4, 11, 9], addr37⟩⟩
  | 38 => ⟨12, some ⟨scheme38, [2, 11], addr38⟩⟩
  | 39 => ⟨12, some ⟨scheme39, [2, 13, 3, 12, 5, 8, 14, 11, 23, 24], addr39⟩⟩
  | 40 => ⟨12, some ⟨scheme40, [2, 13, 8, 5, 18], addr40⟩⟩
  | 41 => ⟨12, some ⟨scheme41, [2, 3, 13, 18], addr41⟩⟩
  | 42 => ⟨12, some ⟨scheme42, [2, 8, 11, 13], addr42⟩⟩
  | 43 => ⟨12, some ⟨scheme43, [2, 13, 3, 11, 5], addr43⟩⟩
  | 44 => ⟨12, some ⟨scheme44, [0, 2], addr44⟩⟩
  | 45 => ⟨12, some ⟨scheme45, [5, 8, 12, 3, 4, 25], addr45⟩⟩
  | 46 => ⟨12, some ⟨scheme46, [0, 11, 4, 13], addr46⟩⟩
  | 47 => ⟨12, some ⟨scheme47, [2, 13, 3, 10, 11], addr47⟩⟩
  | 48 => ⟨12, some ⟨scheme48, [0, 4, 13, 1, 3, 11, 16, 26], addr48⟩⟩
  | 49 => ⟨12, some ⟨scheme49, [2, 4, 3, 18], addr49⟩⟩
  | 50 => ⟨12, some ⟨scheme50, [10, 8, 13, 1], addr50⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x9]

end Levine.ChartWalshPrice.SignedPivot6_205
