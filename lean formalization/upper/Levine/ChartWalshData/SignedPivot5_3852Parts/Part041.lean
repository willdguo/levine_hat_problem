import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_3852Parts.Part040

namespace Levine.ChartWalshPrice.SignedPivot5_3852

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

def addr1 : ℕ → ℕ := fun j => match j with
      | 16 => 61450
      | _ => 0

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

abbrev addr2 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

abbrev addr7 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

abbrev addr8 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme10 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_797975336f1cab39

abbrev addr10 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

def addr16 : ℕ → ℕ := fun j => readGuide #[0x50460000506f00000000000000000000000000000000000000000000000000000000000050aa00000000000000000000500a0000000000005032000050fb00000000000000000000505b0000000000000000000050e700000014000000000000000000000000000050820000000000000000000050d20000000000000000000000000000000000000000000000000000504700000000000050960000000000000000000050ab00000000000000000000500b000000000000000000000000000000000000506e00005033000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005083000050fa00000000000050d30000505a0000000000000000000050be000050970000000000000000000050e60000000000000000000000000000000000000000000000000000000000000000] (j % 84)

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

abbrev addr19 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme20 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_daded06d489ef055

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_984e5efddf1716ec

def addr22 : ℕ → ℕ := fun j => readGuide #[0xa00b00000000000050200000a00c000000000000002b000000000000501e000000000000000000000000000050210000a00d00000028000000000000a00a000000000000501f000000000000000000000000000000000000000000000000] (j % 25)

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0dab9aff07dcd58f

def addr28 : ℕ → ℕ := fun j => match j with
      | 240 => 60
      | 752 => 64
      | _ => 0

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d9fe6250e4840066

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme39 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d1426d0e510d69d4

abbrev addr39 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

def addr51 : ℕ → ℕ := fun j => readGuide #[0xb0000000c0000001f00000000000000000000000d00000000000000000000001e000000000000000a00000020000000000000000000000000000000000000000000000000000000210000000000000000] (j % 23)

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cad6dce33412f368

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_abd5ac363053f609

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_bb4f27c69104d582

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c8d970f06907a6d5

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cb022808c5055314

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0, 19, 4, 15, 20], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [1, 19, 21], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [1, 21, 19], addr3⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [3, 19, 8, 16], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [3, 19, 17, 18], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [3, 19], addr8⟩⟩
  | 10 => ⟨5, some ⟨scheme10, [13, 19], addr10⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [3, 19, 9, 1, 2, 10, 11, 20, 21, 22, 23, 24, 25, 4, 26, 27], addr16⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [3, 19, 1, 28, 12, 29, 30], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [1, 19, 30, 20, 31, 28], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [3, 19, 32, 28], addr20⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [2, 19, 4, 21, 13, 1, 7, 11, 22, 23, 3, 9, 12, 27, 30, 6, 33, 34], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [3, 21, 30, 7, 22, 23, 35, 36, 37, 38, 20, 27, 2, 28, 31], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [13, 19, 23], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [3, 37, 20, 30], addr25⟩⟩
  | 28 => ⟨10, some ⟨scheme28, [3, 19, 0, 21, 22, 37, 20, 14, 39, 40, 41, 42, 25, 43, 23, 2, 44, 45, 46, 47], addr28⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [2, 19, 1], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [2, 19, 1], addr32⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [2, 19, 3], addr38⟩⟩
  | 39 => ⟨10, some ⟨scheme39, [2, 28, 1], addr39⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 1, 19, 2, 20, 3, 4, 5, 6, 21, 22, 23, 7, 24, 8, 25], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [3, 19, 9, 26, 23, 20, 27, 28, 29], addr52⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [3, 19, 9, 20, 28, 8], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [1], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [1], addr56⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [1], addr58⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [3, 19, 9, 20, 28, 8], addr63⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x1]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[2, 1, 3, 1, 2], [(0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3852
