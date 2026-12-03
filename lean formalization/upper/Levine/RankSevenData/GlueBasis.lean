import Levine.RankSevenData.GluePhysical

/-! Two inverse binary matrices certify the exterior and marked-path
coordinates. Evaluating the maps on their standard basis vectors suffices,
including for the identity on the full eleven-dimensional chart. -/

namespace Levine.RankSeven.GlueBasis

open Anchor Quotient GraphicMinor RankEight.Fourier SpaceCensus Finset
open scoped BigOperators Classical
open private sum_coordinates from Levine.RankEightFourier

def synth {d : ℕ} (A : Fin d → Q) : Cube d →ₗ[Bit] Q where
  toFun := GlueCoordinates.combination A
  map_add' u v := by simp [GlueCoordinates.combination,add_smul,sum_add_distrib]
  map_smul' r u := by simp [GlueCoordinates.combination,Finset.smul_sum,smul_smul]

def read {d : ℕ} (A : Fin d → Q) : Q →ₗ[Bit] Cube d := LinearMap.pi (fun i=>pairing (A i))

private theorem on_axes {d h : ℕ} (A B : Cube d →ₗ[Bit] Cube h)
    (same : ∀ i,A (coordinate i)=B (coordinate i)) : A=B := by
  apply LinearMap.ext
  intro u
  calc
    A u=A (∑ i,u i • coordinate i) := congrArg A (sum_coordinates u).symm
    _=B (∑ i,u i • coordinate i) := by simp only [map_sum,map_smul,same]
    _=B u := congrArg B (sum_coordinates u)

theorem inverse {t c : ℕ} (E : Fin t→Q) (A : Fin c→Q) (U : Q→ₗ[Bit] Cube t) (V : Q→ₗ[Bit] Cube c)
    (recovers : ∀ i,synth E (U (coordinate i))+synth A (V (coordinate i))=(coordinate i : Q))
    (left : ∀ i,U (synth E (coordinate i))=coordinate i)
    (other : ∀ i,U (synth A (coordinate i))=0) :
    (∀ z : Q,∃ u b,z=GlueCoordinates.combination E u+GlueCoordinates.combination A b) ∧
    (∀ u v b d,GlueCoordinates.combination E u+GlueCoordinates.combination A b=
      GlueCoordinates.combination E v+GlueCoordinates.combination A d → u=v) := by
  have roundTrip : (synth E).comp U+(synth A).comp V=LinearMap.id := on_axes _ _ recovers
  have lu : U.comp (synth E)=LinearMap.id := on_axes _ _ left
  have lv : U.comp (synth A)=0 := on_axes _ _ other
  constructor
  · intro z
    exact ⟨U z,V z,(LinearMap.congr_fun roundTrip z).symm⟩
  · intro u v b d eq
    have e:=congrArg U eq
    rw [map_add,map_add] at e
    change U.comp (synth E) u + U.comp (synth A) b=U.comp (synth E) v + U.comp (synth A) d at e
    simpa only [lu,lv,LinearMap.id_coe,id_eq,LinearMap.zero_apply,add_zero] using e

end Levine.RankSeven.GlueBasis
