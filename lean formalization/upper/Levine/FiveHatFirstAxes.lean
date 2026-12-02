import Levine.FiveHatDistinctPhysical
import Mathlib.Tactic.FinCases

/-! The first cyclic template uses one integer reciprocal radius for each
source word, destination bin, and sign. The five distinct normals share
these radii. The four exterior weights that pay for them depend on the
normal and are verified in the pricing module. -/

namespace Levine.FiveHats.FirstCycle

open scoped BigOperators
open Finset
open Distinct (Move Bin Mode)

def cell (x : FlipPattern) : Head := ⟨referenceCell false x % 5, Nat.mod_lt _ (by decide)⟩

def jump (m : Move) (z : FlipPattern) : ℤ :=
  if referenceCell false m.1 = 5 then 0 else
    Distinct.selectedPhase z m.2 - wordSign z (cell m.1)

def referenceInt (z : FlipPattern) (i : Head) : ℤ :=
  ∑ b : Head, cyclicMoment false i b * wordSign z b

def data : Moves Move where
  reference := referenceScores false
  change z i m := (wordSign m.1 i * jump m z : ℤ)
  outside z m := (|jump m z| : ℤ)

private def radii (x : FlipPattern) : Array ℤ :=
  match x.val with
  | 0 => #[1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
  | 1 => #[9, 10, 12, 8, 11, 8, 17, 7, 10, 1, 9, 9]
  | 2 => #[12, 8, 11, 8, 17, 7, 10, 1, 9, 10, 9, 9]
  | 3 => #[9, 9, 12, 7, 17, 6, 9, 9, 9, 1, 9, 9]
  | 4 => #[11, 8, 17, 7, 10, 1, 9, 10, 12, 8, 9, 9]
  | 5 => #[9, 10, 34, 7, 10, 1, 15, 8, 8, 13, 10, 10]
  | 6 => #[12, 7, 17, 6, 9, 9, 9, 1, 9, 9, 9, 9]
  | 7 => #[9, 10, 34, 6, 11, 9, 8, 12, 10, 1, 10, 10]
  | 8 => #[17, 7, 10, 1, 9, 10, 12, 8, 11, 8, 9, 9]
  | 9 => #[15, 8, 8, 13, 9, 10, 34, 7, 10, 1, 10, 10]
  | 10 => #[34, 7, 10, 1, 15, 8, 8, 13, 9, 10, 10, 10]
  | 11 => #[13, 7, 8, 10, 13, 7, 10, 8, 9, 1, 9, 9]
  | 12 => #[17, 6, 9, 9, 9, 1, 9, 9, 12, 7, 9, 9]
  | 13 => #[13, 7, 10, 8, 9, 1, 13, 7, 8, 10, 9, 9]
  | 14 => #[34, 6, 11, 9, 8, 12, 10, 1, 9, 10, 10, 10]
  | 15 => #[17, 7, 12, 8, 9, 10, 9, 9, 10, 1, 9, 9]
  | 16 => #[10, 1, 9, 10, 12, 8, 11, 8, 17, 7, 9, 9]
  | 17 => #[9, 1, 9, 9, 12, 7, 17, 6, 9, 9, 9, 9]
  | 18 => #[8, 13, 9, 10, 34, 7, 10, 1, 15, 8, 10, 10]
  | 19 => #[10, 1, 9, 10, 34, 6, 11, 9, 8, 12, 10, 10]
  | 20 => #[10, 1, 15, 8, 8, 13, 9, 10, 34, 7, 10, 10]
  | 21 => #[9, 1, 13, 7, 8, 10, 13, 7, 10, 8, 9, 9]
  | 22 => #[8, 10, 13, 7, 10, 8, 9, 1, 13, 7, 9, 9]
  | 23 => #[10, 1, 17, 7, 12, 8, 9, 10, 9, 9, 9, 9]
  | 24 => #[9, 9, 9, 1, 9, 9, 12, 7, 17, 6, 9, 9]
  | 25 => #[8, 12, 10, 1, 9, 10, 34, 6, 11, 9, 10, 10]
  | 26 => #[10, 8, 9, 1, 13, 7, 8, 10, 13, 7, 9, 9]
  | 27 => #[9, 9, 10, 1, 17, 7, 12, 8, 9, 10, 9, 9]
  | 28 => #[11, 9, 8, 12, 10, 1, 9, 10, 34, 6, 10, 10]
  | 29 => #[9, 10, 9, 9, 10, 1, 17, 7, 12, 8, 9, 9]
  | 30 => #[12, 8, 9, 10, 9, 9, 10, 1, 17, 7, 9, 9]
  | _ => #[1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]

def denom (m : Move) : ℤ := (radii m.1)[2*m.2.1.val + (if m.2.2 then 1 else 0)]!

private theorem denom_positive : ∀ m, 0 < denom m := by decide +kernel
theorem denom_pos (m : Move) : 0 < denom m := denom_positive m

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

private theorem mean_of_axes (p : Move → ℚ) (hp : ∀ j, 0 ≤ p j)
    (hprice : ∑ m, (denom m : ℚ) * p m ≤ 1)
    (hchecks : ∀ m, 5 * (∑ z, cap m z) ≤ 4096 * denom m) :
    data.meanHalfRange p ≤ 2 / 5 := by
  have h64 : (0 : ℚ) < 64 := by norm_num
  apply (div_le_iff₀ h64).mpr
  apply sumMax_le_of_intercepts data.base data.slope (fun m => (denom m : ℚ)) p
    1 _ (by norm_num) (fun m => by change (0 : ℚ) < (denom m : ℚ); exact_mod_cast denom_pos m) hp hprice
  · exact (div_le_iff₀ h64).mp (zero_moves_le data false rfl)
  · exact fun m => (div_le_iff₀ h64).mp (ray_le_of_integers m (hchecks m))

private def referenceTable (x : FlipPattern) : Array ℤ :=
  match x.val with
  | 0 => #[0, 0, 0, 0, 0]
  | 1 => #[-12, 0, -4, 4, 12]
  | 2 => #[0, -4, 4, 12, -12]
  | 3 => #[-12, -4, 0, 16, 0]
  | 4 => #[-4, 4, 12, -12, 0]
  | 5 => #[-16, 4, 8, -8, 12]
  | 6 => #[-4, 0, 16, 0, -12]
  | 7 => #[-16, 0, 12, 4, 0]
  | 8 => #[4, 12, -12, 0, -4]
  | 9 => #[-8, 12, -16, 4, 8]
  | 10 => #[4, 8, -8, 12, -16]
  | 11 => #[-8, 8, -12, 16, -4]
  | 12 => #[0, 16, 0, -12, -4]
  | 13 => #[-12, 16, -4, -8, 8]
  | 14 => #[0, 12, 4, 0, -16]
  | 15 => #[-12, 12, 0, 4, -4]
  | 16 => #[12, -12, 0, -4, 4]
  | 17 => #[0, -12, -4, 0, 16]
  | 18 => #[12, -16, 4, 8, -8]
  | 19 => #[0, -16, 0, 12, 4]
  | 20 => #[8, -8, 12, -16, 4]
  | 21 => #[-4, -8, 8, -12, 16]
  | 22 => #[8, -12, 16, -4, -8]
  | 23 => #[-4, -12, 12, 0, 4]
  | 24 => #[16, 0, -12, -4, 0]
  | 25 => #[4, 0, -16, 0, 12]
  | 26 => #[16, -4, -8, 8, -12]
  | 27 => #[4, -4, -12, 12, 0]
  | 28 => #[12, 4, 0, -16, 0]
  | 29 => #[0, 4, -4, -12, 12]
  | 30 => #[12, 0, 4, -4, -12]
  | _ => #[0, 0, 0, 0, 0]

private def cachedReference (z : FlipPattern) (i : Head) : ℤ := (referenceTable z)[i.val]!

private theorem cached_reference_correct :
    ∀ z i, referenceInt z i = cachedReference z i := by decide +kernel

/-- For each visible word and each flip pattern, the four nibbles
record the two baseline extremes in each sign class, in units of four
and with offset six. -/
private def extremaTable (x : FlipPattern) : ℕ :=
  match x.val with
  | 0 => 0xc660c930c930c920c930ca30c920ca30c930ca30ca30c920c920c920ca30c930c930c920ca30ca30ca30c920c920c930c920ca30c920c930ca30c930c930c66
  | 1 => 0x6666339599736692669333a4997266a3779344a3aa83779277924492aa6377935593229688a355a355a3229488925593669233a59982669366a3339599736666
  | 2 => 0x6666559333952296997388a3669255a3669355a333a422949972889266a355937793669244a333a5aa83998277926693779266a344923395aa63997377936666
  | 3 => 0x6666539693756296967383a4967265a3769354a3a384729497628492a66375937593629684a353a6a583928487926593769263a594826395a663937597636666
  | 4 => 0x6666779355936692339544a3229633a59973aa8388a399826692779255a366936693779255a366a333a44492229433959972aa638892997366a3779355936666
  | 5 => 0x6666739595736692639543a5927663a59763a483a853978276927492a56376936593729685a365a353a44297829453969672a3659872967366a3739595736666
  | 6 => 0x6666759353966296937584a3629653a69673a58383a492849672879265a365937693769254a363a5a3849482729463959762a66384929375a663976375936666
  | 7 => 0x6666739693766297937583a5927663a69653a483a354928496628492a56375937593729684a363a6a3849287829463979662a36594729375a653936595636666
  | 8 => 0x6666669377937792559355a3669266a3339533a444a344922296229433a5339599739972aa83aa6388a3889299829973669266a37792779355a3559366936666
  | 9 => 0x6666639597637692659353a4967266a3739543a5a483749272964297a365739595739276a853a56385a3829498729573669263a59782769365a3539696736666
  | 10 => 0x6666659373957296957385a3669265a3639553a443a542979276829463a5539697639672a483a365a853987297829673769266a374927395a563957376936666
  | 11 => 0x6666639793657296957383a4967265a3739553a8a385729892668297a365739695639276a453a366a543927497429573769263a594827395a563937696536666
  | 12 => 0x6666769375937692539654a3629663a59375a38484a394826296729453a6639596739762a583a66383a48492928493759672a6638792976365a3759365936666
  | 13 => 0x6666739595637692639753a8927663a59365a385a453948272967298a366739595739266a543a56383a48297927493769672a3659742965365a3739695736666
  | 14 => 0x6666759373967296937684a3629763a69375a38483a592879276829463a6639796539662a483a365a3549472928493759662a65384929365a563956375936666
  | 15 => 0x6666739993667299937783aa927763aa9355a388a355928892668299a366739995339266a433a366a3449277924493779622a35594229355a533936695336666
  | 16 => 0x66669973669399727793aa837792aa63559388a355a388926692998266a399733395669233a466a344a3779244927793229655a32294559333a5669333956666
  | 17 => 0x66669375967396727693a3849762a663759384a3a583879276929482a66397635396629683a465a354a3729484927593629653a69284659363a5639593756666
  | 18 => 0x66669573639592769763a8537692a563659385a353a482949672987266a395737395669243a563a5a483978274927693729665a342975396a365967373956666
  | 19 => 0x66669376937592769653a3549662a563759384a3a384829496629472a65395637396629783a563a6a483928484927593729663a692876397a365937593656666
  | 20 => 0x66669763659396727395a4837296a3659573a85385a398726692978265a396736395769253a466a343a57492429773959276a5638294957363a5769353966666
  | 21 => 0x66669365957396727395a3859266a3659563a453a543974276929482a56396536397729683a465a353a87298829773969276a3669274957363a5739593766666
  | 22 => 0x66669563639792769365a4537296a3669573a54383a492749672974265a395737395769253a863a5a3859482729873959266a56382979376a365965373966666
  | 23 => 0x66669366937792779355a3559266a3669533a433a344924496229422a53395337399729983aa63aaa3889288829973999266a36692779377a355935593666666
  | 24 => 0x66669673769397627593a5837692a663539683a454a384926296928463a5937593759672a384a66384a3879294829763629665a37294759353a6659363956666
  | 25 => 0x66669375965396627593a3849662a653739683a5a483849272969287a365936593769276a354a56384a3829494729563629763a69284759363a6639793756666
  | 26 => 0x66669573739592669563a5437692a563639783a453a882979276927463a5937693659672a385a365a453974294829653729665a372987396a366957373956666
  | 27 => 0x66669377935592669533a3449622a533739983aaa388829992669277a355936693669277a355a366a433924494229533729963aa92887399a366937793556666
  | 28 => 0x66669653759396627396a4837296a3659376a35484a394726297928463a6937593759662a384a65383a58492928793659276a5638294956363a6759363976666
  | 29 => 0x66669355953396227399a3889266a3559366a355a433942272999288a366935593779266a344a53383aa8299927793669277a3669244953363aa739993776666
  | 30 => 0x66669533739992669366a4337299a3669377a34483aa92779277924463aa937793559622a388a355a3559422928893559266a53382999366a366953373996666
  | _ => 0x660c930c930c920c930ca30c920ca30c930ca30ca30c920c920c920ca30c930c930c920ca30ca30ca30c920c920c930c920ca30c920c930ca30c930c930c660c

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


private def hi (m : Move) (z : FlipPattern) : ℤ :=
  max (extremum m.1 z true true * denom m + 32 * jump m z)
      (extremum m.1 z false true * denom m - 32 * jump m z)

private def lo (m : Move) (z : FlipPattern) : ℤ :=
  min (extremum m.1 z true false * denom m + 32 * jump m z)
      (extremum m.1 z false false * denom m - 32 * jump m z)

private def upper (m : Move) (z : FlipPattern) : ℤ :=
  max (hi m z - lo m z) (max (max (hi m z) (-lo m z) + scaledAway m z + 2 * denom m)
    (2 * scaledAway m z + 2 * denom m))

private theorem head_bounds (m : Move) (z : FlipPattern) (i : Head) :
    lo m z ≤ scaledHead m z i ∧ scaledHead m z i ≤ hi m z := by
  have he := checked_extrema m.1 z i
  have hd := (denom_pos m).le
  unfold scaledHead
  rw [cached_reference_correct]
  cases h : positive m.1 i
  · have hs : wordSign m.1 i = -1 := by
      simpa [wordSign, positive] using congrArg (fun b : Bool => if b then (1 : ℤ) else -1) h
    rw [h] at he
    simp only [hs, neg_one_mul, mul_neg, ← sub_eq_add_neg]
    exact ⟨(min_le_right _ _).trans (sub_le_sub_right (mul_le_mul_of_nonneg_right he.1 hd) _),
      (sub_le_sub_right (mul_le_mul_of_nonneg_right he.2 hd) _).trans (le_max_right _ _)⟩
  · have hs : wordSign m.1 i = 1 := by
      simpa [wordSign, positive] using congrArg (fun b : Bool => if b then (1 : ℤ) else -1) h
    rw [h] at he
    simp only [hs, one_mul]
    exact ⟨(min_le_left _ _).trans (add_le_add_right (mul_le_mul_of_nonneg_right he.1 hd) _),
      (add_le_add_right (mul_le_mul_of_nonneg_right he.2 hd) _).trans (le_max_left _ _)⟩

private theorem cap_le_upper (m : Move) (z : FlipPattern) : cap m z ≤ upper m z := by
  apply Finset.sup'_le
  intro k _
  cases k with
  | heads i j => exact le_max_of_le_left (sub_le_sub (head_bounds m z i).2 (head_bounds m z j).1)
  | headOutside i b =>
    apply le_max_of_le_right
    apply le_max_of_le_left
    cases b
    · exact add_le_add_right (add_le_add_right
        ((neg_le_neg (head_bounds m z i).1).trans (le_max_right _ _)) _) _
    · exact add_le_add_right (add_le_add_right ((head_bounds m z i).2.trans (le_max_left _ _)) _) _
  | outsiders => exact le_max_of_le_right (le_max_right _ _)

set_option maxHeartbeats 0 in
set_option maxRecDepth 32768 in
private theorem checked_axes : ∀ (x : FlipPattern) (mode : Mode),
    5 * (∑ z : FlipPattern, upper (x,mode) z) ≤ 4096 * denom (x,mode) := by
  intro x
  fin_cases x <;> decide +kernel

theorem mean_bound (p : Move → ℚ) (hp : ∀ m, 0 ≤ p m)
    (hprice : ∑ m, (denom m : ℚ) * p m ≤ 1) : data.meanHalfRange p ≤ 2/5 := by
  apply mean_of_axes p hp hprice
  intro m
  exact (mul_le_mul_of_nonneg_left (sum_le_sum fun z _ => cap_le_upper m z)
    (by decide : (0 : ℤ) ≤ 5)).trans (checked_axes m.1 m.2)

end Levine.FiveHats.FirstCycle
