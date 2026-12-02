import Levine.FiveHatReferences
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.BigOperators.Field

/-! Along an axis of the five-hat movement simplex, each mixed word
moves to one of six bins with one sign. On the second cyclic chart,
most moves have price four. One negative destination per word has
price eight. We check every endpoint for both prices at its actual
radius and obtain an upper bound for every nonnegative mixture that
uses total price at most one quarter. -/

namespace Levine.FiveHats.Distinct

open scoped BigOperators
open Finset

abbrev Bin := Fin 6
abbrev Move := FlipPattern × Bin × Bool

def cell (x : FlipPattern) : Head := ⟨referenceCell true x % 5, Nat.mod_lt _ (by decide)⟩

def binSign (z : FlipPattern) (b : Bin) : ℤ :=
  if hb : b.val < 5 then wordSign z ⟨b.val, hb⟩ else 1

def jump (m : Move) (z : FlipPattern) : ℤ :=
  if referenceCell true m.1 = 5 then 0 else
    (if m.2.2 then binSign z m.2.1 else - binSign z m.2.1) - wordSign z (cell m.1)

def referenceInt (z : FlipPattern) (i : Head) : ℤ :=
  ∑ b : Head, cyclicMoment true i b * wordSign z b

def data : Moves Move where
  reference := referenceScores true
  change z i m := (wordSign m.1 i * jump m z : ℤ)
  outside z m := (|jump m z| : ℤ)

def exceptionalBin (x : FlipPattern) : Nat :=
  (#[6,3,2,2,1,1,1,1,0,3,0,2,0,0,0,0,4,3,2,2,4,3,1,1,4,3,4,2,4,3,4,6] :
    Array Nat)[x.val]!

def rate (m : Move) : ℤ :=
  if !m.2.2 && m.2.1.val = exceptionalBin m.1 then 8 else 4

def denom (m : Move) : ℤ := 4 * rate m

theorem rate_pos (m : Move) : 0 < rate m := by
  unfold rate; split <;> decide

theorem denom_pos (m : Move) : 0 < denom m := by
  unfold denom
  exact mul_pos (by decide) (rate_pos m)

def scaledHead (m : Move) (z : FlipPattern) (i : Head) : ℤ :=
  referenceInt z i * denom m + 32 * (wordSign m.1 i * jump m z)

def scaledAway (m : Move) (z : FlipPattern) : ℤ := 32 * |jump m z|

def numerator (m : Move) (z : FlipPattern) : ContrastKind → ℤ
  | .heads i k => scaledHead m z i - scaledHead m z k
  | .headOutside i true => scaledHead m z i + scaledAway m z + 2 * denom m
  | .headOutside i false => -scaledHead m z i + scaledAway m z + 2 * denom m
  | .outsiders => 2 * scaledAway m z + 2 * denom m

theorem reference_eq (z : FlipPattern) (i : Head) :
    data.reference z i = (referenceInt z i : ℚ) / 32 := by
  simp [data, referenceScores, referenceInt, extracted_reference_moments]

theorem axis_value (m : Move) (z : FlipPattern) (k : ContrastKind) :
    contrast data.base data.slope (singleMove m (1 / (denom m : ℚ))) z k =
      (numerator m z k : ℚ) / (32 * (denom m : ℚ)) := by
  rw [Moves.contrast_eq]
  simp only [singleMove, mul_ite, mul_zero, Finset.sum_ite_eq', mem_univ,
    ↓reduceIte, reference_eq]
  have hd : (denom m : ℚ) ≠ 0 := by exact_mod_cast (denom_pos m).ne'
  cases k with
  | heads i k =>
    simp [data, numerator, scaledHead, contrastValue]
    field_simp [hd]
  | headOutside i b =>
    cases b <;> simp [data, numerator, scaledHead, scaledAway, contrastValue]
      <;> field_simp [hd] <;> ring
  | outsiders =>
    simp [data, numerator, scaledAway, contrastValue]
    field_simp [hd]
    ring

def cap (m : Move) (z : FlipPattern) : ℤ := univ.sup' univ_nonempty (numerator m z)

theorem ray_le_of_integers (m : Move)
    (h : 5 * (∑ z, cap m z) ≤ 4096 * denom m) :
    data.meanHalfRange (singleMove m (1 / (denom m : ℚ))) ≤ 2 / 5 := by
  have hd : (0 : ℚ) < denom m := by exact_mod_cast denom_pos m
  have hd' : (0 : ℚ) < 32 * (denom m : ℚ) := by positivity
  apply (div_le_iff₀ (by norm_num : (0 : ℚ) < 64)).mpr
  calc
    _ ≤ ∑ z : FlipPattern, (cap m z : ℚ) / (32 * (denom m : ℚ)) := by
      unfold sumMax
      apply Finset.sum_le_sum
      intro z _
      apply Finset.sup'_le
      intro k _
      rw [axis_value]
      exact div_le_div_of_nonneg_right
        (by exact_mod_cast Finset.le_sup' (numerator m z) (mem_univ k)) hd'.le
    _ ≤ _ := by
      rw [← Finset.sum_div, ← Int.cast_sum, div_le_iff₀ hd']
      have hrat : (5 : ℚ) * ((∑ z, cap m z : ℤ) : ℚ) ≤ 4096 * (denom m : ℚ) := by
        exact_mod_cast h
      linarith

theorem mean_bound_of_ray_checks (p : Move → ℚ) (hp : ∀ j, 0 ≤ p j)
    (hprice : ∑ m, (rate m : ℚ) * p m ≤ 1 / 4)
    (hchecks : ∀ m, 5 * (∑ z, cap m z) ≤ 4096 * denom m) :
    data.meanHalfRange p ≤ 2 / 5 := by
  have h64 : (0 : ℚ) < 64 := by norm_num
  apply (div_le_iff₀ h64).mpr
  apply sumMax_le_of_intercepts data.base data.slope (fun m => (rate m : ℚ)) p
    (1 / 4) _ (by norm_num) (fun m => by change (0 : ℚ) < (rate m : ℚ); exact_mod_cast rate_pos m) hp hprice
  · exact (div_le_iff₀ h64).mp (zero_moves_le data true rfl)
  · intro m
    have hi := (div_le_iff₀ h64).mp (ray_le_of_integers m (hchecks m))
    convert hi using 2
    congr 1
    simp [denom]
    ring

private def referenceTable (z : FlipPattern) : Array ℤ :=
  match z.val with
  | 0 => #[0, 0, 0, 0, 0]
  | 1 => #[-12, -4, 0, 4, 12]
  | 2 => #[-4, 0, 4, 12, -12]
  | 3 => #[-16, -4, 4, 16, 0]
  | 4 => #[0, 4, 12, -12, -4]
  | 5 => #[-12, 0, 12, -8, 8]
  | 6 => #[-4, 4, 16, 0, -16]
  | 7 => #[-16, 0, 16, 4, -4]
  | 8 => #[4, 12, -12, -4, 0]
  | 9 => #[-8, 8, -12, 0, 12]
  | 10 => #[0, 12, -8, 8, -12]
  | 11 => #[-12, 8, -8, 12, 0]
  | 12 => #[4, 16, 0, -16, -4]
  | 13 => #[-8, 12, 0, -12, 8]
  | 14 => #[0, 16, 4, -4, -16]
  | 15 => #[-12, 12, 4, 0, -4]
  | 16 => #[12, -12, -4, 0, 4]
  | 17 => #[0, -16, -4, 4, 16]
  | 18 => #[8, -12, 0, 12, -8]
  | 19 => #[-4, -16, 0, 16, 4]
  | 20 => #[12, -8, 8, -12, 0]
  | 21 => #[0, -12, 8, -8, 12]
  | 22 => #[8, -8, 12, 0, -12]
  | 23 => #[-4, -12, 12, 4, 0]
  | 24 => #[16, 0, -16, -4, 4]
  | 25 => #[4, -4, -16, 0, 16]
  | 26 => #[12, 0, -12, 8, -8]
  | 27 => #[0, -4, -12, 12, 4]
  | 28 => #[16, 4, -4, -16, 0]
  | 29 => #[4, 0, -4, -12, 12]
  | 30 => #[12, 4, 0, -4, -12]
  | _ => #[0, 0, 0, 0, 0]

private def cachedReference (z : FlipPattern) (i : Head) : ℤ := (referenceTable z)[i.val]!

private theorem cached_reference_correct :
    ∀ z i, referenceInt z i = cachedReference z i := by decide +kernel

/-- The four entries give the minimum and maximum baseline score in
each of the two sign classes of the source word. A nibble stores the
score divided by four, shifted up by six. -/
private def extremaTable (x : FlipPattern) : ℕ :=
  match x.val with
  | 0 => 0xc660c930c930ca20c930c930ca20ca20c930c930c930c930ca20c930ca20c930c930ca20c930ca20c930c930c930c930ca20ca20c930c930ca20c930c930c66
  | 1 => 0x66663395997366a277934493aa7277a2669333949983669377a24493aa727793559322a5889355a2669333949983669355a222a58893559366a2339599736666
  | 2 => 0x66665593339522a59973889366a255a27793669344933394aa72998377a26693669355a2339422a5998388936693559377a266a244933395aa72997377936666
  | 3 => 0x66665396937562a597638493a67275a27693639494836394a7629483a7627693659352a6839452a6968383949683659375a262a584935396a672937597636666
  | 4 => 0x66666693559355a23395339422a522a5997399838893889366a2669355a25593779377a2669366a24493449333943395aa72aa729983997377a2779366936666
  | 5 => 0x66666395957365a273954396a27572a5967393849863869376a26493a5727593759372a5869365a26493439693846395a572a2759863957376a2739596736666
  | 6 => 0x66666593539652a69375839462a552a69763968384938394a672968375a26593769375a2639462a59483849363945396a762a67294839375a762976376936666
  | 7 => 0x66666397937662a793658396a27572a69653938494638394a6529483a5627593759372a6839462a79483839693846397a562a27594639376a652936596536666
  | 8 => 0x66667793669377a25593669355a266a2339544933394449322a5339422a533959973aa729983aa72889399838893997366a277a26693779355a2669355936666
  | 9 => 0x66667395967376a275936493a57276a2639543969384649372a54396a27573959573a2759863a572869393849863967365a272a58693759365a2639595736666
  | 10 => 0x66667593639572a59573869365a265a27395649343964396a275938472a563959673a5729384a275986398638693957376a276a264937395a572967375936666
  | 11 => 0x66667396937572a595638493a57275a27395639893866398a2659386a26573959573a2769364a276964393649643957375a272a584937396a572937595636666
  | 12 => 0x66667693659375a25396639452a662a5937594838394849362a5639452a653969763a7629683a6728493948383949375a672a7629683976375a2769365936666
  | 13 => 0x66667395957375a273966398a27672a5937593869364849372a56398a27673969563a2659643a5728493938693649375a572a2659643956375a2739595736666
  | 14 => 0x66667593639772a69376839462a762a79365948383968396a275938472a663979653a5629384a2759463946383949376a652a65294839365a562965375936666
  | 15 => 0x66667399937772aa93668399a27772aa9355938893668399a2559388a26673999533a2669344a2779433936693449377a522a25594339366a522935595336666
  | 16 => 0x666699737793aa726693998377a2aa72559388936693998355a2889366a29973339566a2449377a2339466934493779322a555a23394669322a5559333956666
  | 17 => 0x666693759763a67276939483a762a762659383949683968375a28493a6729763539662a5849375a2639463949483769352a652a68394659362a5539693756666
  | 18 => 0x666695737395a2759673986376a2a5727593869364939384a572986376a29673639565a2439672a5938486936493759372a565a243966395a275957373956666
  | 19 => 0x666693769365a27596539463a652a5627593839494839384a5629463a6529653639762a7839672a6938483949483759372a662a783966397a275937693656666
  | 20 => 0x666696737593a5726395938472a5a275957398638693986365a2869365a29573739576a2649376a24396649343967395a275a5729384967372a5759363956666
  | 21 => 0x666693759563a57273959386a265a265957393649643964375a28493a5729563739672a5849375a26398639893867395a276a2769364957372a5739693756666
  | 22 => 0x666695737396a2769375936472a5a2769563964384939364a572964375a29573739575a2639872a59386849363987396a265a57293869375a265956373956666
  | 23 => 0x666693779366a27793559366a255a2669533934494339344a5229433a5229533739972aa839972aa9388839993887399a266a27793669377a255936693556666
  | 24 => 0x666697637693a7626593968375a2a672539684936394948352a6839462a593759375a6729483a762839496838493976362a575a26394769352a6659353966666
  | 25 => 0x666693659653a65275939483a562a652639783969384948372a68396a27593659376a2759463a562839493849463965362a772a68394759362a7639793766666
  | 26 => 0x666695637395a2659573964375a2a5727396849363989386a276936472a593759375a5729386a265936496438493956372a575a263987395a276957373966666
  | 27 => 0x666693669355a25595339433a522a5227399839993889388a2669366a25593559377a2779366a266934493449433953372aa72aa83997399a277937793666666
  | 28 => 0x666696537593a5626397938472a6a275937694638394946362a7839462a793769365a6529483a6528396948383969365a275a5629384965372a6759363976666
  | 29 => 0x666693559533a52273999388a266a255937793669344943372aa8399a27793669366a2559433a5228399938893669355a277a2669344953372aa739993776666
  | 30 => 0x666695337399a2669377934472aaa2779366943383999366a277934472aa93779355a5229388a2559366943383999366a255a52293889355a266953373996666
  | _ => 0x660c930c930ca20c930c930ca20ca20c930c930c930c930ca20c930ca20c930c930ca20c930ca20c930c930c930c930ca20ca20c930c930ca20c930c930c660c

private def extremum (x z : FlipPattern) (pos upper : Bool) : ℤ :=
  let j := 4*z.val + (if pos then 2 else 0) + (if upper then 1 else 0)
  4 * (((extremaTable x >>> (4*j)) &&& 15 : ℕ) : ℤ) - 24

private def positive (x : FlipPattern) (i : Head) : Bool := x.val.testBit (4-i.val)

set_option maxHeartbeats 0 in
set_option maxRecDepth 32768 in
private theorem checked_extrema : ∀ x z i,
    extremum x z (positive x i) false ≤ cachedReference z i ∧
      cachedReference z i ≤ extremum x z (positive x i) true := by
  intro x
  fin_cases x <;> decide +kernel

private def stepScale (m : Move) : ℤ := if rate m = 4 then 2 else 1

private def shift (m : Move) (z : FlipPattern) : ℤ := stepScale m * jump m z

private def hi (m : Move) (z : FlipPattern) : ℤ :=
  max (extremum m.1 z true true + shift m z) (extremum m.1 z false true - shift m z)

private def lo (m : Move) (z : FlipPattern) : ℤ :=
  min (extremum m.1 z true false + shift m z) (extremum m.1 z false false - shift m z)

private def capUnits (m : Move) (z : FlipPattern) : ℤ :=
  max (hi m z - lo m z)
    (max (max (hi m z) (-lo m z) + |shift m z| + 2) (2 * |shift m z| + 2))

private theorem scale_eq (m : Move) : denom m * (stepScale m) = 32 := by
  simp only [denom, stepScale, rate]
  split <;> decide

private theorem scaledHead_eq (m : Move) (z : FlipPattern) (i : Head) :
    scaledHead m z i = denom m *
      (cachedReference z i + wordSign m.1 i * shift m z) := by
  simp only [scaledHead, cached_reference_correct, shift, mul_add]
  rw [← scale_eq m]
  ring

private theorem scaledAway_eq (m : Move) (z : FlipPattern) :
    scaledAway m z = denom m * |shift m z| := by
  have hpos : 0 ≤ stepScale m := by unfold stepScale; split <;> decide
  simp only [scaledAway, shift, abs_mul, abs_of_nonneg hpos, ← mul_assoc, scale_eq]

private theorem cap_le_units (m : Move) (z : FlipPattern) : cap m z ≤ denom m * capUnits m z := by
  have d := (denom_pos m).le
  have rawbound (i : Head) : lo m z ≤ cachedReference z i + wordSign m.1 i * shift m z ∧
      cachedReference z i + wordSign m.1 i * shift m z ≤ hi m z := by
    have he := checked_extrema m.1 z i
    cases h : positive m.1 i
    · have hs : wordSign m.1 i = -1 := by simpa [wordSign, positive] using congrArg (fun b : Bool => if b then (1 : ℤ) else -1) h
      rw [h] at he
      simp only [hs, neg_one_mul, ← sub_eq_add_neg]
      exact ⟨(min_le_right _ _).trans (sub_le_sub_right he.1 _),
        (sub_le_sub_right he.2 _).trans (le_max_right _ _)⟩
    · have hs : wordSign m.1 i = 1 := by simpa [wordSign, positive] using congrArg (fun b : Bool => if b then (1 : ℤ) else -1) h
      rw [h] at he
      simp only [hs, one_mul]
      exact ⟨(min_le_left _ _).trans (add_le_add_right he.1 _),
        (add_le_add_right he.2 _).trans (le_max_left _ _)⟩
  apply Finset.sup'_le
  intro k _
  cases k with
  | heads i j =>
    rw [numerator, scaledHead_eq, scaledHead_eq, ← mul_sub]
    exact mul_le_mul_of_nonneg_left
      (le_max_of_le_left (sub_le_sub (rawbound i).2 (rawbound j).1)) d
  | headOutside i b =>
    cases b
    · rw [numerator, scaledHead_eq, scaledAway_eq, ← mul_neg, mul_comm 2 (denom m),
        ← mul_add, ← mul_add]
      exact mul_le_mul_of_nonneg_left (le_max_of_le_right (le_max_of_le_left
        (add_le_add_right (add_le_add_right
          ((neg_le_neg (rawbound i).1).trans (le_max_right _ _)) _) _))) d
    · rw [numerator, scaledHead_eq, scaledAway_eq, mul_comm 2 (denom m), ← mul_add, ← mul_add]
      exact mul_le_mul_of_nonneg_left (le_max_of_le_right (le_max_of_le_left
        (add_le_add_right (add_le_add_right ((rawbound i).2.trans (le_max_left _ _)) _) _))) d
  | outsiders =>
    rw [numerator, scaledAway_eq, mul_left_comm, mul_comm 2 (denom m), ← mul_add]
    exact mul_le_mul_of_nonneg_left (le_max_of_le_right (le_max_right _ _)) d

set_option maxHeartbeats 0 in
set_option maxRecDepth 32768 in
private theorem checked_rays : ∀ (x : FlipPattern) (bs : Bin × Bool),
    5 * (∑ z : FlipPattern, capUnits (x,bs) z) ≤ 4096 := by
  intro x
  fin_cases x <;> decide +kernel

theorem distinct_mean_bound (p : Move → ℚ) (hp : ∀ m, 0 ≤ p m)
    (hprice : ∑ m, (rate m : ℚ) * p m ≤ 1 / 4) :
    data.meanHalfRange p ≤ 2 / 5 := by
  apply mean_bound_of_ray_checks p hp hprice
  intro m
  calc
    _ ≤ 5 * ∑ z : FlipPattern, denom m * capUnits m z :=
      mul_le_mul_of_nonneg_left (sum_le_sum fun z _ => cap_le_units m z) (by decide)
    _ = denom m * (5 * ∑ z : FlipPattern, capUnits m z) := by rw [← mul_sum]; ring
    _ ≤ _ := by simpa only [mul_comm (denom m) 4096] using
        mul_le_mul_of_nonneg_left (checked_rays m.1 m.2) (denom_pos m).le

end Levine.FiveHats.Distinct
