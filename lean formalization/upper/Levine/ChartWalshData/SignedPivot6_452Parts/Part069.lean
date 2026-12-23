import Levine.ChartWalshSchemeCatalogue
import Levine.ChartWalshData.SignedPivot6_452Parts.Part068

namespace Levine.ChartWalshPrice.SignedPivot6_452

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem full : Pages.Covered 6 lastPlan guard 66 :=
  Pages.covered (rot:=grid4.rotate) layout4.rotate patterns6 layout scheme lastPlan pagePrices guard
    address order split_ok rfl inverse
    (combine (combine (combine (combine (combine (combine (combine (combine page0 page1) (combine page2 page3)) (combine (combine page4 page5) (combine page6 page7))) (combine (combine (combine page8 page9) (combine page10 page11)) (combine (combine page12 page13) (combine page14 page15)))) (combine (combine (combine (combine page16 page17) (combine page18 page19)) (combine (combine page20 page21) (combine page22 page23))) (combine (combine (combine page24 page25) (combine page26 page27)) (combine (combine page28 page29) (combine page30 page31))))) (combine (combine (combine (combine (combine page32 page33) (combine page34 page35)) (combine (combine page36 page37) (combine page38 page39))) (combine (combine (combine page40 page41) (combine page42 page43)) (combine (combine page44 page45) (combine page46 page47)))) (combine (combine (combine (combine page48 page49) (combine page50 page51)) (combine (combine page52 page53) (combine page54 page55))) (combine (combine (combine page56 page57) (combine page58 page59)) (combine (combine page60 page61) (combine page62 page63)))))) (combine (combine (combine (combine (combine (combine page64 page65) (combine page66 page67)) (combine (combine page68 page69) (combine page70 page71))) (combine (combine (combine page72 page73) (combine page74 page75)) (combine (combine page76 page77) (combine page78 page79)))) (combine (combine (combine (combine page80 page81) (combine page82 page83)) (combine (combine page84 page85) (combine page86 page87))) (combine (combine (combine page88 page89) (combine page90 page91)) (combine (combine page92 page93) (combine page94 page95))))) (combine (combine (combine (combine (combine page96 page97) (combine page98 page99)) (combine (combine page100 page101) (combine page102 page103))) (combine (combine (combine page104 page105) (combine page106 page107)) (combine (combine page108 page109) (combine page110 page111)))) (combine (combine (combine (combine page112 page113) (combine page114 page115)) (combine (combine page116 page117) (combine page118 page119))) (combine (combine (combine page120 page121) (combine page122 page123)) (combine (combine page124 page125) (combine page126 page127))))))) (combine (combine (combine (combine (combine (combine (combine page128 page129) (combine page130 page131)) (combine (combine page132 page133) (combine page134 page135))) (combine (combine (combine page136 page137) (combine page138 page139)) (combine (combine page140 page141) (combine page142 page143)))) (combine (combine (combine (combine page144 page145) (combine page146 page147)) (combine (combine page148 page149) (combine page150 page151))) (combine (combine (combine page152 page153) (combine page154 page155)) (combine (combine page156 page157) (combine page158 page159))))) (combine (combine (combine (combine (combine page160 page161) (combine page162 page163)) (combine (combine page164 page165) (combine page166 page167))) (combine (combine (combine page168 page169) (combine page170 page171)) (combine (combine page172 page173) (combine page174 page175)))) (combine (combine (combine (combine page176 page177) (combine page178 page179)) (combine (combine page180 page181) (combine page182 page183))) (combine (combine (combine page184 page185) (combine page186 page187)) (combine (combine page188 page189) (combine page190 page191)))))) (combine (combine (combine (combine (combine (combine page192 page193) (combine page194 page195)) (combine (combine page196 page197) (combine page198 page199))) (combine (combine (combine page200 page201) (combine page202 page203)) (combine (combine page204 page205) (combine page206 page207)))) (combine (combine (combine (combine page208 page209) (combine page210 page211)) (combine (combine page212 page213) (combine page214 page215))) (combine (combine (combine page216 page217) (combine page218 page219)) (combine (combine page220 page221) (combine page222 page223))))) (combine (combine (combine (combine (combine page224 page225) (combine page226 page227)) (combine (combine page228 page229) (combine page230 page231))) (combine (combine (combine page232 page233) (combine page234 page235)) (combine (combine page236 page237) (combine page238 page239)))) (combine (combine (combine (combine page240 page241) (combine page242 page243)) (combine (combine page244 page245) (combine page246 page247))) (combine (combine (combine page248 page249) (combine page250 page251)) (combine (combine page252 page253) (combine page254 page255))))))))

end Levine.ChartWalshPrice.SignedPivot6_452


namespace Levine.ChartWalshPrice.SignedPivot6_452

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

abbrev scheme9 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_bf90f40a728b6c9b

abbrev addr9 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme10 : Scheme 6 := Levine.ChartWalshSchemeCatalogue.s_a98ce0a38c0c6511

abbrev addr10 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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
      | 1241 => 1
      | 3756 => 2
      | _ => 0

abbrev scheme20 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_d581fd186c25d4ae

abbrev addr20 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme21 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_5d1a1f20096b26f1

def addr21 : ℕ → ℕ := fun j => match j with
      | 3963 => 4
      | _ => 0

abbrev scheme22 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_f1d51031f10e3ab1

abbrev addr22 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme23 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_57d5d5331ce37fd6

abbrev addr23 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme24 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_ac655a24c07ad398

abbrev addr24 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme25 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_793cf3fcf9749efd

abbrev addr25 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme27 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c8463234dbd63d8c

abbrev addr27 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme28 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_8a315e0bab7f2203

abbrev addr28 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme29 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_3893178e4d8d96bf

abbrev addr29 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme30 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_32a94e5b60bea2f0

def addr30 : ℕ → ℕ := fun j => match j with
      | 637 => 6
      | _ => 0

abbrev scheme31 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_d754448abb15d022

abbrev addr31 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme32 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_b9044fdae1853cf9

def addr32 : ℕ → ℕ := fun j => match j with
      | 1676 => 8
      | 2874 => 10
      | _ => 0

abbrev scheme37 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_c1d3d2235859bc2e

abbrev addr37 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme42 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_3ce8454a6dbfbcd5

abbrev addr42 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme44 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_709d807bfb60e5b9

abbrev addr44 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme45 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_feff5560ef495726

abbrev addr45 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme46 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_520c750c4cb46653

abbrev addr46 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme48 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_67f295c6df6000a9

abbrev addr48 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme49 : Scheme 12 := Levine.ChartWalshSchemeCatalogue.s_cd88204cef2a2bfb

abbrev addr49 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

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

abbrev scheme59 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_7dc9624c9ff6f5d6

abbrev addr59 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme60 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_51023a6fc0b0b072

abbrev addr60 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme61 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_86b11c1d9b7f7535

abbrev addr61 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme62 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_339f0a22cb50d96e

abbrev addr62 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

abbrev scheme65 : Scheme 18 := Levine.ChartWalshSchemeCatalogue.s_0900035163e1c441

abbrev addr65 : ℕ → ℕ := Levine.ChartWalshSchemeCatalogue.zeroAddress

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨6, some ⟨scheme1, [2], addr1⟩⟩
  | 2 => ⟨6, some ⟨scheme2, [2], addr2⟩⟩
  | 3 => ⟨6, some ⟨scheme3, [2], addr3⟩⟩
  | 4 => ⟨6, some ⟨scheme4, [2], addr4⟩⟩
  | 5 => ⟨6, some ⟨scheme5, [2], addr5⟩⟩
  | 6 => ⟨6, some ⟨scheme6, [2], addr6⟩⟩
  | 7 => ⟨6, some ⟨scheme7, [2], addr7⟩⟩
  | 9 => ⟨6, some ⟨scheme9, [2], addr9⟩⟩
  | 10 => ⟨6, some ⟨scheme10, [2], addr10⟩⟩
  | 12 => ⟨6, some ⟨scheme12, [2], addr12⟩⟩
  | 15 => ⟨6, some ⟨scheme15, [2], addr15⟩⟩
  | 16 => ⟨12, some ⟨scheme16, [2], addr16⟩⟩
  | 17 => ⟨12, some ⟨scheme17, [2], addr17⟩⟩
  | 18 => ⟨12, some ⟨scheme18, [2], addr18⟩⟩
  | 19 => ⟨12, some ⟨scheme19, [2, 3, 10], addr19⟩⟩
  | 20 => ⟨12, some ⟨scheme20, [2], addr20⟩⟩
  | 21 => ⟨12, some ⟨scheme21, [2, 10], addr21⟩⟩
  | 22 => ⟨12, some ⟨scheme22, [2, 11], addr22⟩⟩
  | 23 => ⟨12, some ⟨scheme23, [2], addr23⟩⟩
  | 24 => ⟨12, some ⟨scheme24, [2], addr24⟩⟩
  | 25 => ⟨12, some ⟨scheme25, [2], addr25⟩⟩
  | 27 => ⟨12, some ⟨scheme27, [2], addr27⟩⟩
  | 28 => ⟨12, some ⟨scheme28, [2], addr28⟩⟩
  | 29 => ⟨12, some ⟨scheme29, [2], addr29⟩⟩
  | 30 => ⟨12, some ⟨scheme30, [2, 10, 12], addr30⟩⟩
  | 31 => ⟨12, some ⟨scheme31, [2, 10], addr31⟩⟩
  | 32 => ⟨12, some ⟨scheme32, [2, 10], addr32⟩⟩
  | 37 => ⟨12, some ⟨scheme37, [2], addr37⟩⟩
  | 42 => ⟨12, some ⟨scheme42, [2], addr42⟩⟩
  | 44 => ⟨12, some ⟨scheme44, [2], addr44⟩⟩
  | 45 => ⟨12, some ⟨scheme45, [2], addr45⟩⟩
  | 46 => ⟨12, some ⟨scheme46, [2], addr46⟩⟩
  | 48 => ⟨12, some ⟨scheme48, [2], addr48⟩⟩
  | 49 => ⟨12, some ⟨scheme49, [2], addr49⟩⟩
  | 51 => ⟨18, some ⟨scheme51, [2, 10, 3], addr51⟩⟩
  | 52 => ⟨18, some ⟨scheme52, [2, 10], addr52⟩⟩
  | 53 => ⟨18, some ⟨scheme53, [2, 10, 4], addr53⟩⟩
  | 54 => ⟨18, some ⟨scheme54, [2, 10, 5, 11, 6, 7, 12], addr54⟩⟩
  | 55 => ⟨18, some ⟨scheme55, [2, 10, 7], addr55⟩⟩
  | 56 => ⟨18, some ⟨scheme56, [2, 10, 4, 13], addr56⟩⟩
  | 59 => ⟨18, some ⟨scheme59, [2, 10, 4, 14, 8, 9], addr59⟩⟩
  | 60 => ⟨18, some ⟨scheme60, [2, 10, 0, 4], addr60⟩⟩
  | 61 => ⟨18, some ⟨scheme61, [2, 3], addr61⟩⟩
  | 62 => ⟨18, some ⟨scheme62, [2, 14], addr62⟩⟩
  | 65 => ⟨18, some ⟨scheme65, [2, 14], addr65⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x2]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(8, 6), (6, 8), (8, 6), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot6_452


namespace Levine.ChartWalshPrice.SignedPivot6_452

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 452 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_452


namespace Levine.ChartWalshPrice.SignedPivot6_452

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidImage0 : Star.test rotation6 plan pool guard hints bank ⟨0, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage1 : Star.test rotation6 plan pool guard hints bank ⟨1, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage2 : Star.test rotation6 plan pool guard hints bank ⟨2, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage3 : Star.test rotation6 plan pool guard hints bank ⟨3, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage4 : Star.test rotation6 plan pool guard hints bank ⟨4, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage5 : Star.test rotation6 plan pool guard hints bank ⟨5, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage6 : Star.test rotation6 plan pool guard hints bank ⟨6, by decide⟩ = true :=
  by kernel_check_true

theorem paidImage7 : Star.test rotation6 plan pool guard hints bank ⟨7, by decide⟩ = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_452
