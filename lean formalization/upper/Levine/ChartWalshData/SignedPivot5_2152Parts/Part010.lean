import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot5_2152Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot5_2152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2152) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2152


namespace Levine.ChartWalshPrice.SignedPivot5_2152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_2152


namespace Levine.ChartWalshPrice.SignedPivot5_2152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 2152 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_2152


namespace Levine.ChartWalshPrice.SignedPivot5_2152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
abbrev scheme1 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_49e382c51b318264

abbrev addr1 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme2 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_2d927df409d12bf2

def addr2 : ℕ → ℕ := fun j => match j with
      | 12 => 672
      | _ => 0

abbrev scheme3 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_5ae4b0a30bebaa97

abbrev addr3 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme4 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_f6094f9987daf65a

abbrev addr4 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme5 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_eb24167f504fc793

abbrev addr5 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme12 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_58b29b87d57a48ef

abbrev addr12 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme13 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_35f4487630c06014

abbrev addr13 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme14 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_723a594ee5f789cb

abbrev addr14 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme15 : Scheme 5 := Levine.ChartWalshSchemeCatalogue.s_84cb544e5700dd1c

def addr15 : ℕ → ℕ := fun j => match j with
      | 9 => 16392
      | 17 => 32776
      | _ => 0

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

abbrev scheme33 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_84cf65793e980f1e

abbrev addr33 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme34 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_694ae238423bcf39

abbrev addr34 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme37 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_156fc901446f52dd

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme38 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_0e5d3e81884ba53f

abbrev addr38 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_fda2dabb4b92f0d2

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme43 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_96068c40f3e8b8e8

abbrev addr43 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_23957ec2b40e6d98

def addr44 : ℕ → ℕ := fun j => readGuide #[0x50000000000000004000000000000000080000000000000010000000000000000000000000000000110000000000000000000000000000000000000000000000000000000000000000000000000000004100000000000000000000003000000000000000000000002100000000000000000000000000000060000000010000000000000031000000000000000000000020000000000000000000000000] (j % 47)

abbrev scheme45 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_57e3bb642577d9b2

def addr45 : ℕ → ℕ := fun j => readGuide #[0xb1000000c00000008100000000000000000000000000000000000000000000000000000000000000f00000008000000091000000000000000000000000000000000000000000000000000000b0000000a1000000000000007000000100000000e0000000f1000000a0000000000000000000000000000000c10000000000000000000000000000000000000000000000000000000000000000000000e1000000d00000000000000000000000000000009000000000] (j % 46)

abbrev scheme48 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_4c79ccf170069607

def addr48 : ℕ → ℕ := fun j => readGuide #[0x190000000000000000000000000000001700000013000000000000001500000000000000140000001600000000000000000000000000000000000000028000000000000000000000000000000000000011200000000000001100000018000000000000000000000000000000000000000000000000000000000000000000000000000000182000000000000000000000000000000000000000000000000000000000000000000000120000001b00000000000000000000000000000000000000000000001410000000000000000000000000000000000000000000000000000011300000000000000000000000000000000000001a000000000] (j % 63)

abbrev scheme49 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_44b628e143747b68

def addr49 : ℕ → ℕ := fun j => readGuide #[0x210000001d0000002400000000000000000000001c0000001e000000000000000000000001800000000000002500000000000000230000000000000000000000000000001f0000000000000022000000200000000000000000000000000000000000000000000000000000001c100000000] (j % 29)

abbrev scheme50 : Scheme 10 := Levine.ChartWalshSchemeCatalogue.s_c752766b5cd0b0d2

def addr50 : ℕ → ℕ := fun j => readGuide #[0x2620000000000000000000000000000000000000270000000000000000000000293000000000000000000000000000002810000000000000290000000000000000000000000000000000000027300000260000000000000000000000271000000000000000000000261000000000000028000000000] (j % 30)

abbrev scheme51 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c1b80de0851c039c

abbrev addr51 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme53 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_add71d47759bb606

abbrev addr53 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme55 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_abd5ac363053f609

abbrev addr55 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme57 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_5331d0bc661c15cd

abbrev addr57 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme59 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_752e9947e1b09041

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_c99a52455e33129b

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_03a8f1843ae8d967

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme63 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_cb022808c5055314

abbrev addr63 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 15 := Levine.ChartWalshSchemeCatalogue.s_ad93288ab2c11d51

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨5, some ⟨scheme1, [0, 6], addr1⟩⟩
  | 2 => ⟨5, some ⟨scheme2, [0], addr2⟩⟩
  | 3 => ⟨5, some ⟨scheme3, [0, 6], addr3⟩⟩
  | 4 => ⟨5, some ⟨scheme4, [0], addr4⟩⟩
  | 5 => ⟨5, some ⟨scheme5, [0], addr5⟩⟩
  | 12 => ⟨5, some ⟨scheme12, [0, 6], addr12⟩⟩
  | 13 => ⟨5, some ⟨scheme13, [0], addr13⟩⟩
  | 14 => ⟨5, some ⟨scheme14, [0], addr14⟩⟩
  | 15 => ⟨5, some ⟨scheme15, [0, 7, 4], addr15⟩⟩
  | 16 => ⟨10, some ⟨scheme16, [0, 6], addr16⟩⟩
  | 17 => ⟨10, some ⟨scheme17, [0, 6], addr17⟩⟩
  | 18 => ⟨10, some ⟨scheme18, [0, 6], addr18⟩⟩
  | 19 => ⟨10, some ⟨scheme19, [0, 6], addr19⟩⟩
  | 21 => ⟨10, some ⟨scheme21, [0, 6, 7], addr21⟩⟩
  | 29 => ⟨10, some ⟨scheme29, [0, 6], addr29⟩⟩
  | 33 => ⟨10, some ⟨scheme33, [0, 6, 8, 9], addr33⟩⟩
  | 34 => ⟨10, some ⟨scheme34, [0, 6], addr34⟩⟩
  | 37 => ⟨10, some ⟨scheme37, [0, 6, 10, 11], addr37⟩⟩
  | 38 => ⟨10, some ⟨scheme38, [0, 6], addr38⟩⟩
  | 42 => ⟨10, some ⟨scheme42, [0, 6], addr42⟩⟩
  | 43 => ⟨10, some ⟨scheme43, [0, 6, 12], addr43⟩⟩
  | 44 => ⟨10, some ⟨scheme44, [0, 6, 4, 13, 14, 15, 16, 17, 18, 19, 20, 21], addr44⟩⟩
  | 45 => ⟨10, some ⟨scheme45, [0, 4, 19, 12, 18, 14, 13, 22, 23, 21], addr45⟩⟩
  | 48 => ⟨10, some ⟨scheme48, [0, 6, 1, 18, 12, 24, 13, 23, 25, 26, 27], addr48⟩⟩
  | 49 => ⟨10, some ⟨scheme49, [0, 19, 4, 6, 12, 21, 28, 29, 13, 30], addr49⟩⟩
  | 50 => ⟨10, some ⟨scheme50, [0, 19, 3, 23, 12, 13, 5, 31, 6, 28], addr50⟩⟩
  | 51 => ⟨15, some ⟨scheme51, [0], addr51⟩⟩
  | 53 => ⟨15, some ⟨scheme53, [0], addr53⟩⟩
  | 55 => ⟨15, some ⟨scheme55, [0], addr55⟩⟩
  | 57 => ⟨15, some ⟨scheme57, [0], addr57⟩⟩
  | 59 => ⟨15, some ⟨scheme59, [0, 1, 6, 7, 8, 9, 10, 11, 12, 13], addr59⟩⟩
  | 61 => ⟨15, some ⟨scheme61, [0, 13, 7, 8, 14, 15, 2], addr61⟩⟩
  | 62 => ⟨15, some ⟨scheme62, [0, 1, 8, 7, 16, 17], addr62⟩⟩
  | 63 => ⟨15, some ⟨scheme63, [0, 13, 7, 8, 18, 3, 9, 19, 17, 14], addr63⟩⟩
  | 65 => ⟨15, some ⟨scheme65, [0, 7, 8, 14, 13, 17, 4, 20], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x0]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1, 2, 3, 1, 2, 3, 1], [(8, 7), (7, 8), (7, 6), (7, 5), (7, 3), (8, 7), (6, 5), (6, 3), (6, 2), (5, 8), (5, 7), (5, 6), (5, 2), (6, 5), (3, 2), (2, 3), (3, 2), (0, 3), (0, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot5_2152
