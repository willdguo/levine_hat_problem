import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_1533Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot5_1533

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

abbrev addr1 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

abbrev addr5 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

abbrev addr12 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0d5e2a435eb1064c

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c8a6a1a7c3b7efdc

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c79ccf170069607

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_add71d47759bb606

def addr53 : ℕ → ℕ := fun j => match j with
      | 4966 => 12
      | 23401 => 13
      | _ => 0

abbrev scheme54 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cad6dce33412f368

def addr54 : ℕ → ℕ := fun j => match j with
      | 1013 => 4
      | 19433 => 20
      | 30234 => 5
      | _ => 0

abbrev scheme59 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_752e9947e1b09041

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0, 8], addr1⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [1, 8], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0, 8, 9], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [0, 10], addr5⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [0, 8], addr12⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [1, 8, 0, 9], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 8, 10], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 8], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 9, 1, 8], addr19⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [0, 8, 9, 11], addr21⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [0, 8, 9], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [0, 8], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [0, 8], addr31⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [0, 8, 9], addr37⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [0, 8, 1, 9, 12], addr48⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 8, 1, 9], addr51⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0, 8, 1, 10, 2], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [0, 8, 10, 1, 3, 4], addr54⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [1, 8, 3, 11, 12, 0, 10, 13], addr59⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [0, 8, 1, 3, 14, 4, 15, 5, 16, 6, 7], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 3, 1, 0, 2, 1, 3, 1, 2], [(8, 7), (7, 8), (7, 5), (7, 2), (8, 7), (6, 8), (6, 7), (6, 5), (6, 3), (1, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1533
