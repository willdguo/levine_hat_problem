import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_3620Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_3620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_3620


namespace Levine.ChartWalshPrice.SignedPivot5_3620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 3620 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_3620


namespace Levine.ChartWalshPrice.SignedPivot5_3620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

def addr1 : ℕ → ℕ := fun j => match j with
      | 5 => 28
      | 6 => 32
      | 9 => 29
      | 18 => 34
      | _ => 0

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

def addr2 : ℕ → ℕ := fun j => readGuide #[0x25000000280000002c0000000000000024000000260000002700000000000000000000000000000000] (j % 13)

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

def addr3 : ℕ → ℕ := fun j => readGuide #[0x3c000000000000000000000039000000000000003500000000000000380000003b000000340000003700000030000000000000004400000040] (j % 25)

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

def addr4 : ℕ → ℕ := fun j => match j with
      | 10 => 72
      | 30 => 74
      | _ => 0

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

def addr5 : ℕ → ℕ := fun j => match j with
      | 3 => 76
      | 26 => 80
      | _ => 0

abbrev scheme6 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_3c521acf51c3b077

abbrev addr6 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme7 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_da891ff7f578d1f4

def addr7 : ℕ → ℕ := fun j => match j with
      | 3 => 84
      | 6 => 88
      | 18 => 90
      | 30 => 91
      | _ => 0

abbrev scheme8 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_c93b605b1fd9b2ee

def addr8 : ℕ → ℕ := fun j => match j with
      | 3 => 92
      | _ => 0

abbrev scheme9 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_27c4a59f3b67151c

def addr9 : ℕ → ℕ := fun j => match j with
      | 3 => 96
      | 24 => 100
      | _ => 0

abbrev scheme16 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_a0da6f2c4ce54321

abbrev addr16 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme17 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_374ef983d9565a69

abbrev addr17 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme18 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_119bb312fbf87acd

abbrev addr18 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme19 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c96c981818fb51c

def addr19 : ℕ → ℕ := fun j => match j with
      | 684 => 4
      | 697 => 8
      | 835 => 12
      | 854 => 16
      | _ => 0

abbrev scheme20 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_daded06d489ef055

def addr20 : ℕ → ℕ := fun j => match j with
      | 835 => 20
      | _ => 0

abbrev scheme21 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0d5e2a435eb1064c

abbrev addr21 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme22 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_984e5efddf1716ec

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_353dd0886b3d4990

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44d4236c8fc4550c

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_efbc0c7b950541fd

def addr25 : ℕ → ℕ := fun j => match j with
      | 972 => 24
      | _ => 0

abbrev scheme26 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_e6a351416b162e03

abbrev addr26 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_2efab75a173da6d2

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c8a6a1a7c3b7efdc

abbrev addr30 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme31 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4df8334e8aad2759

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_d9fe6250e4840066

abbrev addr32 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme36 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_9b9cc300c232141d

abbrev addr36 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme52 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_7b766df63704c520

abbrev addr52 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_add71d47759bb606

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme54 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cad6dce33412f368

abbrev addr54 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_abd5ac363053f609

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme56 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_bb4f27c69104d582

abbrev addr56 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_5331d0bc661c15cd

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme58 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c8d970f06907a6d5

abbrev addr58 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_752e9947e1b09041

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [6, 11, 14, 1, 15, 16], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [6, 11, 14, 1, 15], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [6, 14, 1, 15, 17], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0, 17, 6, 1, 11, 14, 16], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [6, 14, 0, 16], addr5⟩⟩
  | 6 => ⟨5, some ⟨scheme6, [6, 11, 14, 16], addr6⟩⟩
  | 7 => ⟨5, some ⟨scheme7, [6, 1, 14, 11, 17, 16], addr7⟩⟩
  | 8 => ⟨5, some ⟨scheme8, [6, 14], addr8⟩⟩
  | 9 => ⟨5, some ⟨scheme9, [6, 14], addr9⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 1, 14, 4, 15, 16, 9, 17, 18, 19], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [6, 14, 15, 1, 9], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 14, 6, 20, 10], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 14, 4, 6, 21, 22, 23, 24, 1, 15, 16, 25, 26, 27, 28, 29], addr19⟩⟩
  | 20 => ⟨10, some ⟨scheme20, [6, 21, 1, 30, 5, 31, 8, 0, 27, 22, 15, 20, 9, 26, 18, 32, 33, 34], addr20⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [6, 14, 15, 1, 32, 35], addr21⟩⟩
  | 22 => ⟨10, some ⟨scheme22, [6, 14, 32, 1], addr22⟩⟩
  | 23 => ⟨10, some ⟨scheme23, [6, 14, 17, 15, 20, 32, 11], addr23⟩⟩
  | 24 => ⟨10, some ⟨scheme24, [6, 21, 20, 22, 11], addr24⟩⟩
  | 25 => ⟨10, some ⟨scheme25, [6, 21, 1, 8, 30, 36, 16, 37, 14, 15, 25, 11, 26, 38, 39], addr25⟩⟩
  | 26 => ⟨10, some ⟨scheme26, [21, 4, 5, 12, 14, 1, 13, 9, 17], addr26⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [11, 21, 6, 14, 5], addr29⟩⟩
  | 30 => ⟨10, some ⟨scheme30, [6, 16, 40, 14, 9, 25], addr30⟩⟩
  | 31 => ⟨10, some ⟨scheme31, [6, 14, 11, 25, 5], addr31⟩⟩
  | 32 => ⟨10, some ⟨scheme32, [6, 14, 15, 32, 1], addr32⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [6, 21, 14, 20, 10], addr33⟩⟩
  | 36 => ⟨10, some ⟨scheme36, [6, 16, 1, 21], addr36⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0, 14, 1, 15, 16, 17, 2, 18, 3, 4], addr51⟩⟩
  | 52 => ⟨15, some ⟨scheme52, [1, 15, 14, 5, 19], addr52⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [6], addr53⟩⟩
  | 54 => ⟨15, some ⟨scheme54, [6], addr54⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [6], addr55⟩⟩
  | 56 => ⟨15, some ⟨scheme56, [6], addr56⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [6, 1, 14, 19, 5, 20, 15, 2], addr57⟩⟩
  | 58 => ⟨15, some ⟨scheme58, [6, 4, 14, 19, 7, 1, 21, 5], addr58⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [6, 1, 14, 4, 22, 23, 8], addr59⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x69000000470100004602000045040000440800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004310]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[2, 3, 0, 1, 3, 1, 0, 2, 3], [(8, 7), (7, 8), (7, 6), (8, 7), (1, 3), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3620


namespace Levine.ChartWalshPrice.SignedPivot5_3620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 3620 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3620
