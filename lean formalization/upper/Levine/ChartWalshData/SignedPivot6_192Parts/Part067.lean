import Levine.ChartWalshData.SignedPivot6_192Parts.Part066

namespace Levine.ChartWalshPrice.SignedPivot6_192

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page254 : Segment checkPage 254 255 :=
  @segment _ 254 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_192


namespace Levine.ChartWalshPrice.SignedPivot6_192

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page255 : Segment checkPage 255 256 :=
  @segment _ 255 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_192


namespace Levine.ChartWalshPrice.SignedPivot6_192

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

end Levine.ChartWalshPrice.SignedPivot6_192


namespace Levine.ChartWalshPrice.SignedPivot6_192

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def scheme1 : Scheme 6 := ⟨[1], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr1 : ℕ → ℕ := fun _ => 0

def scheme2 : Scheme 6 := ⟨[2], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr2 : ℕ → ℕ := fun _ => 0

def scheme3 : Scheme 6 := ⟨[3], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr3 : ℕ → ℕ := fun _ => 0

def scheme6 : Scheme 6 := ⟨[6], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr6 : ℕ → ℕ := fun _ => 0

def scheme7 : Scheme 6 := ⟨[7], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr7 : ℕ → ℕ := fun _ => 0

def scheme8 : Scheme 6 := ⟨[8], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr8 : ℕ → ℕ := fun _ => 0

def scheme10 : Scheme 6 := ⟨[10], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr10 : ℕ → ℕ := fun _ => 0

def scheme14 : Scheme 6 := ⟨[14], [
  ⟨[], []⟩,
  ⟨[0], []⟩]⟩
def addr14 : ℕ → ℕ := fun _ => 0

def scheme16 : Scheme 12 := ⟨[1, 2], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩]⟩
def addr16 : ℕ → ℕ := fun _ => 0

def scheme18 : Scheme 12 := ⟨[2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩]⟩
def addr18 : ℕ → ℕ := fun _ => 0

def scheme19 : Scheme 12 := ⟨[3, 5], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩]⟩
def addr19 : ℕ → ℕ := fun _ => 0

def scheme20 : Scheme 12 := ⟨[3, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩]⟩
def addr20 : ℕ → ℕ := fun _ => 0

def scheme22 : Scheme 12 := ⟨[1, 6], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩]⟩
def addr22 : ℕ → ℕ := fun _ => 0

def scheme23 : Scheme 12 := ⟨[1, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩]⟩
def addr23 : ℕ → ℕ := fun _ => 0

def scheme24 : Scheme 12 := ⟨[2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩]⟩
def addr24 : ℕ → ℕ := fun _ => 0

def scheme25 : Scheme 12 := ⟨[3, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩]⟩
def addr25 : ℕ → ℕ := fun _ => 0

def scheme28 : Scheme 12 := ⟨[1, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩]⟩
def addr28 : ℕ → ℕ := fun _ => 0

def scheme31 : Scheme 12 := ⟨[6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩]⟩
def addr31 : ℕ → ℕ := fun _ => 0

def scheme32 : Scheme 12 := ⟨[7, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩]⟩
def addr32 : ℕ → ℕ := fun _ => 0

def scheme38 : Scheme 12 := ⟨[6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩]⟩
def addr38 : ℕ → ℕ := fun _ => 0

def scheme39 : Scheme 12 := ⟨[7, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩]⟩
def addr39 : ℕ → ℕ := fun _ => 0

def scheme40 : Scheme 12 := ⟨[4, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩]⟩
def addr40 : ℕ → ℕ := fun _ => 0

def scheme41 : Scheme 12 := ⟨[5, 11], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩]⟩
def addr41 : ℕ → ℕ := fun _ => 0

def scheme50 : Scheme 12 := ⟨[1, 14], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩]⟩
def addr50 : ℕ → ℕ := fun _ => 0

def scheme51 : Scheme 18 := ⟨[1, 2, 4], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[2], [(0, 12), (1, 13), (2, 14), (3, 15), (4, 16), (5, 17), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[0, 2], [(12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[1, 2], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[0, 1, 2], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩]⟩
def addr51 : ℕ → ℕ := fun _ => 0

def scheme52 : Scheme 18 := ⟨[1, 2, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[2], [(0, 12), (1, 13), (2, 14), (3, 15), (4, 16), (5, 17), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[0, 2], [(12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[1, 2], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[0, 1, 2], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩]⟩
def addr52 : ℕ → ℕ := fun _ => 0

def scheme54 : Scheme 18 := ⟨[1, 6, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[2], [(0, 12), (1, 13), (2, 14), (3, 15), (4, 16), (5, 17), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[0, 2], [(12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[1, 2], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[0, 1, 2], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩]⟩
def addr54 : ℕ → ℕ := fun _ => 0

def scheme55 : Scheme 18 := ⟨[2, 4, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[2], [(0, 12), (1, 13), (2, 14), (3, 15), (4, 16), (5, 17), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[0, 2], [(12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[1, 2], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[0, 1, 2], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩]⟩
def addr55 : ℕ → ℕ := fun _ => 0

def scheme56 : Scheme 18 := ⟨[2, 5, 9], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[2], [(0, 12), (1, 13), (2, 14), (3, 15), (4, 16), (5, 17), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[0, 2], [(12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[1, 2], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[0, 1, 2], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩]⟩
def addr56 : ℕ → ℕ := fun _ => 0

def scheme58 : Scheme 18 := ⟨[3, 5, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[2], [(0, 12), (1, 13), (2, 14), (3, 15), (4, 16), (5, 17), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[0, 2], [(12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[1, 2], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[0, 1, 2], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩]⟩
def addr58 : ℕ → ℕ := fun _ => 0

def scheme63 : Scheme 18 := ⟨[1, 6, 8], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[2], [(0, 12), (1, 13), (2, 14), (3, 15), (4, 16), (5, 17), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[0, 2], [(12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[1, 2], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[0, 1, 2], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩]⟩
def addr63 : ℕ → ℕ := fun _ => 0

def scheme64 : Scheme 18 := ⟨[1, 4, 10], [
  ⟨[], []⟩,
  ⟨[0], []⟩,
  ⟨[1], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[0, 1], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5)]⟩,
  ⟨[2], [(0, 12), (1, 13), (2, 14), (3, 15), (4, 16), (5, 17), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[0, 2], [(12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[1, 2], [(0, 6), (1, 7), (2, 8), (3, 9), (4, 10), (5, 11), (6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩,
  ⟨[0, 1, 2], [(6, 0), (7, 1), (8, 2), (9, 3), (10, 4), (11, 5), (12, 0), (13, 1), (14, 2), (15, 3), (16, 4), (17, 5)]⟩]⟩
def addr64 : ℕ → ℕ := fun _ => 0

def bank : Star.Bank := fun p =>
  match p.val with
  | 1 => ⟨6, some ⟨scheme1, [3], addr1⟩⟩
  | 2 => ⟨6, some ⟨scheme2, [2], addr2⟩⟩
  | 3 => ⟨6, some ⟨scheme3, [2], addr3⟩⟩
  | 6 => ⟨6, some ⟨scheme6, [2], addr6⟩⟩
  | 7 => ⟨6, some ⟨scheme7, [2], addr7⟩⟩
  | 8 => ⟨6, some ⟨scheme8, [2], addr8⟩⟩
  | 10 => ⟨6, some ⟨scheme10, [2], addr10⟩⟩
  | 14 => ⟨6, some ⟨scheme14, [2], addr14⟩⟩
  | 16 => ⟨12, some ⟨scheme16, [3], addr16⟩⟩
  | 18 => ⟨12, some ⟨scheme18, [2], addr18⟩⟩
  | 19 => ⟨12, some ⟨scheme19, [2], addr19⟩⟩
  | 20 => ⟨12, some ⟨scheme20, [2], addr20⟩⟩
  | 22 => ⟨12, some ⟨scheme22, [1], addr22⟩⟩
  | 23 => ⟨12, some ⟨scheme23, [3], addr23⟩⟩
  | 24 => ⟨12, some ⟨scheme24, [2], addr24⟩⟩
  | 25 => ⟨12, some ⟨scheme25, [2], addr25⟩⟩
  | 28 => ⟨12, some ⟨scheme28, [3], addr28⟩⟩
  | 31 => ⟨12, some ⟨scheme31, [2], addr31⟩⟩
  | 32 => ⟨12, some ⟨scheme32, [2], addr32⟩⟩
  | 38 => ⟨12, some ⟨scheme38, [2], addr38⟩⟩
  | 39 => ⟨12, some ⟨scheme39, [2], addr39⟩⟩
  | 40 => ⟨12, some ⟨scheme40, [2], addr40⟩⟩
  | 41 => ⟨12, some ⟨scheme41, [2], addr41⟩⟩
  | 50 => ⟨12, some ⟨scheme50, [3], addr50⟩⟩
  | 51 => ⟨18, some ⟨scheme51, [1], addr51⟩⟩
  | 52 => ⟨18, some ⟨scheme52, [3], addr52⟩⟩
  | 54 => ⟨18, some ⟨scheme54, [1], addr54⟩⟩
  | 55 => ⟨18, some ⟨scheme55, [2], addr55⟩⟩
  | 56 => ⟨18, some ⟨scheme56, [2], addr56⟩⟩
  | 58 => ⟨18, some ⟨scheme58, [2], addr58⟩⟩
  | 63 => ⟨18, some ⟨scheme63, [1, 3, 4], addr63⟩⟩
  | 64 => ⟨18, some ⟨scheme64, [3], addr64⟩⟩
  | _ => ⟨0, none⟩

def hints : Guide := #[0x2]

def descent0 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[1], [(5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot6_192
