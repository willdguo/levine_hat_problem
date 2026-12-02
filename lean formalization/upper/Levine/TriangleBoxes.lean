import Levine.TriangleNumerics
import Levine.TriangleEnclosures
import Levine.TriangleBoxData
import Levine.TrianglePrescription

/-! A Boolean verifier for a rational subdivision of the triangle
balance. Each accepted leaf proves an actual interval statement. -/

namespace Levine.Triangle.Numerics

private theorem liftQ {x y : ℚ} (h : x ≤ y) : (x:ℝ) ≤ (y:ℝ) := Rat.cast_le.mpr h

private theorem roots_sound {loη hiη loR hiR W t₀ t₁ : ℚ} {η r u : ℝ}
    (ok : acceptedRoots hiη hiR W t₀ t₁ = true)
    (hη : (loη:ℝ) ≤ η) (hη' : η ≤ (hiη:ℝ))
    (hr : (loR:ℝ) ≤ r) (hr' : r ≤ (hiR:ℝ))
    (hu : 0 ≤ u) (hr₀ : 0 ≤ r) (hW : u ≤ (W:ℝ)) :
    ((lowerDiscount loη hiη loR hiR t₀ t₁ : ℚ):ℝ) ≤ discount r η u := by
  obtain ⟨p,q,a,b⟩ := of_decide_eq_true ok
  have ar := liftQ a
  have br := liftQ b
  push_cast at ar br
  unfold lowerDiscount
  push_cast
  exact discount_enclosure hη hη' hr hr' hu hr₀ hW (by exact_mod_cast p) (by exact_mod_cast q) ar br

private theorem threshold_mono {lo : ℚ} {η : ℝ} (h : (lo:ℝ)≤η) :
    errorThreshold η ≤ (threshold lo:ℝ) := by
  unfold threshold errorThreshold
  push_cast
  exact min_le_min (by linarith) (by linarith)

private theorem endpoint_sound {loη hiη v W C loR hiR : ℚ} (a : Fin 3) (e : Endpoint)
    (ok : acceptedEndpoint loη hiη v W C loR hiR a e = true)
    {η r u : ℝ} (hη : (loη:ℝ) ≤ η) (hη' : η ≤ (hiη:ℝ))
    (hr : (loR:ℝ) ≤ r) (hr' : r ≤ (hiR:ℝ)) (hr₀ : 0 ≤ r)
    (hu : 0 < u) (hv : (v:ℝ) ≤ u) (hW : u ≤ (W:ℝ))
    (hC : residualCap η u ≤ (C:ℝ)) (hC₀ : 0 ≤ C) :
    exteriorPrice (errorThreshold η) (residualCap η u) r u (priceNat a) ≤ discount r η u := by
  obtain ⟨roots, nums⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨pw, power, k₀, k₁, cost⟩ := of_decide_eq_true nums
  have lb := roots_sound roots hη hη' hr hr' hu.le hr₀ hW
  have pricePos : 0 < (priceNat a:ℝ) := by unfold priceNat; positivity
  have raised := liftQ power
  push_cast at raised
  have hb := power_bound e.grid (show (0:ℝ) ≤ e.power by exact_mod_cast pw)
    raised
  have h := price_enclosure (threshold_mono hη) hC (show (0:ℝ) ≤ C by exact_mod_cast hC₀)
    hr hu hv hW pricePos (price_log_upper a)
    (show (priceNat a:ℝ)*(threshold loη:ℝ)+(C:ℝ)*(priceLogUpper a:ℝ)-(loR:ℝ) ≤
      (v:ℝ)*((e.grid:ℝ)/64) by exact_mod_cast k₀)
    (show (priceNat a:ℝ)*(threshold loη:ℝ)+(C:ℝ)*(priceLogUpper a:ℝ)-(loR:ℝ) ≤
      (W:ℝ)*((e.grid:ℝ)/64) by exact_mod_cast k₁) hb
  apply h.trans (le_trans _ lb)
  have cost' := liftQ cost
  push_cast at cost'
  exact cost'

/-- One of the prices 4, 5, or 6 bounds the exterior excess for
every residual mass between D-u and D. -/
def Within (η u D : ℝ) : Prop :=
  ∃ a : Fin 3, ∀ r : ℝ, D-u ≤ r → r ≤ D →
    exteriorPrice (errorThreshold η) (residualCap η u) r u (priceNat a) ≤ discount r η u

private theorem leaf_sound {loη hiη D v W : ℚ} (l : Leaf)
    (ok : acceptedLeaf loη hiη D v W l = true) {η u : ℝ}
    (η₀ : 0 ≤ η) (ηmax : (hiη:ℝ) ≤ 3/80) (hη : (loη:ℝ) ≤ η) (hη' : η ≤ (hiη:ℝ))
    (hu : 0 < u) (hv : (v:ℝ) ≤ u) (hW : u ≤ (W:ℝ)) : Within η u (D:ℝ) := by
  obtain ⟨hl, high⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨num, low⟩ := Bool.and_eq_true_iff.mp hl
  obtain ⟨Wpos, Wmax, mpos, mcheck, fmax, cpos, dpos⟩ := of_decide_eq_true num
  let f := estimateCost W l.scale l.mant
  let C := numerator hiη/(1/4-f)
  have hf := cost_witness l.scale Wpos mpos mcheck
  have Wmax' := liftQ Wmax
  push_cast at Wmax'
  have fmax' : (f:ℝ) < ((1/4:ℚ):ℝ) := Rat.cast_lt.mpr fmax
  push_cast at fmax'
  have hC : residualCap η u ≤ (C:ℝ) := by
    dsimp only [C, numerator]
    push_cast
    exact residual_enclosure η₀ hη' ηmax hu.le hW (by linarith) hf fmax'
  have hd : (W:ℝ) ≤ D := by exact_mod_cast dpos
  have hr₀ : 0 ≤ (D:ℝ)-u := by linarith
  have hi := endpoint_sound l.price l.upper high hη hη' (r:= (D:ℝ)) le_rfl le_rfl
    (by linarith) hu hv hW hC cpos
  have low₀ : ((D-W:ℚ):ℝ) ≤ (D:ℝ)-u := by push_cast; linarith
  have low₁ : (D:ℝ)-u ≤ ((D-v:ℚ):ℝ) := by push_cast; linarith
  have lo := endpoint_sound l.price l.lower low hη hη' low₀ low₁ hr₀ hu hv hW hC cpos
  refine ⟨l.price, fun r hr hr' => ?_⟩
  let A : ℝ := priceNat l.price
  let c := (32*u)/(13*Real.exp 1*A*Real.log 2)
  let B := 1/u * Real.log 2
  let Z := (A*errorThreshold η*Real.log 2+(residualCap η u)*Real.log (1+Real.exp (-A*Real.log 2)))/u
  have ep (z : ℝ) : exteriorPrice (errorThreshold η) (residualCap η u) z u A = c*Real.exp (Z-B*z) := by
    dsimp only [exteriorPrice, c, Z, B]
    congr 2
    ring
  change exteriorPrice _ _ ((D:ℝ)-u) u A ≤ _ at lo
  change exteriorPrice _ _ (D:ℝ) u A ≤ _ at hi
  change exteriorPrice _ _ r u A ≤ _
  rw [ep] at lo hi ⊢
  have ha : (0:ℝ) < A := by dsimp [A,priceNat]; positivity
  have hl₂ : (0:ℝ) < Real.log 2 := Real.log_pos (by norm_num)
  exact balance_between_endpoints (by dsimp only [c]; positivity) (hη'.trans ηmax)
    hu.le (hW.trans Wmax') hr hr' lo hi

private theorem tree_sound {loη hiη D : ℚ} (t : Tree) {v W : ℚ}
    (ok : acceptedTree loη hiη D v W t = true) {η u : ℝ}
    (η₀ : 0 ≤ η) (ηmax : (hiη:ℝ) ≤ 3/80) (hη : (loη:ℝ) ≤ η) (hη' : η ≤ (hiη:ℝ))
    (hu : 0 < u) (hv : (v:ℝ) ≤ u) (hW : u ≤ (W:ℝ)) : Within η u (D:ℝ) := by
  induction t generalizing v W with
  | leaf l => exact leaf_sound l ok η₀ ηmax hη hη' hu hv hW
  | split t₁ t₂ h₁ h₂ =>
    obtain ⟨l,r⟩ := Bool.and_eq_true_iff.mp ok
    rcases le_total u (((v+W)/2:ℚ):ℝ) with h | h
    · exact h₁ l hv h
    · exact h₂ r h hW

/-- A single cutoff serves the no-light case and every positive
selected-light weight up to the mismatch threshold. -/
def Balance (η : ℝ) : Prop :=
  ∃ D : ℝ, errorThreshold η ≤ D ∧ D ≤ 1/8-η ∧
    (∀ r, 0 ≤ r → r ≤ D → 0 ≤ discount r η (errorThreshold η)) ∧
    (∀ u, 0 < u → u ≤ errorThreshold η → Within η u D)

theorem slab_sound {i : ℕ} (s : Slab) (ok : acceptedSlab i s = true) {η : ℝ}
    (hη : (gridEta i:ℝ) ≤ η) (hη' : η ≤ (gridEta (i+1):ℝ)) : Balance η := by
  obtain ⟨hr,tree⟩ := Bool.and_eq_true_iff.mp ok
  obtain ⟨num, roots⟩ := Bool.and_eq_true_iff.mp hr
  obtain ⟨amin,bmax,hsD,hdβ,hd₀,hroot⟩ := of_decide_eq_true num
  have η₀ : 0 ≤ η := (show (0:ℝ) ≤ (gridEta i:ℝ) by exact_mod_cast amin).trans hη
  have ηmax := liftQ bmax
  push_cast at ηmax
  have maxη := hη'.trans ηmax
  have su := threshold_mono hη
  have smax : errorThreshold η ≤ 13/640 := (min_le_right _ _).trans (by linarith)
  have s₀ : 0 ≤ errorThreshold η := by unfold errorThreshold; apply le_min <;> linarith
  have D₀ : (0:ℝ) ≤ s.cutoff := by exact_mod_cast hd₀
  have sd : (threshold (gridEta i):ℝ) ≤ s.cutoff := by exact_mod_cast hsD
  have ed := liftQ hdβ
  push_cast at ed
  refine ⟨s.cutoff, su.trans sd, by linarith, ?_, ?_⟩
  · intro r h₀ hD
    have hdiscount := roots_sound roots hη hη' (r:= (s.cutoff:ℝ)) le_rfl le_rfl s₀ D₀ su
    have top : 0 ≤ discount (s.cutoff:ℝ) η (errorThreshold η) :=
      (show (0:ℝ) ≤ _ by exact_mod_cast hroot).trans hdiscount
    have base : 0 ≤ discount 0 η (errorThreshold η) := by
      have hb : -((16:ℝ)⁻¹)+η ≤ 0 := by linarith
      simp [discount, H, Real.sqrt_sq_eq_abs, abs_of_nonpos hb]
      linarith
    simpa only [zero_mul] using balance_between_endpoints (a:=0) (b:=0) (c:=0)
      (by norm_num) maxη s₀ smax h₀ hD (by simpa using base) (by simpa using top)
  · intro u hu hU
    exact tree_sound s.tree tree η₀ ηmax hη hη' hu (by exact_mod_cast hu.le) (hU.trans su)

end Levine.Triangle.Numerics
