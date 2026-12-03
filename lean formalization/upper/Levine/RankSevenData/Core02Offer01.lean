import Levine.RankSevenData.GlueOffers
import Levine.RankSevenData.Glue02Layouts
import Levine.RankSevenData.Extra02L00V02A4B5F0
import Levine.RankSevenData.Extra02L00V02A4B5F1

namespace Levine.RankSeven.Data.Core02Offer01

open Anchor Quotient GraphicMinor SpaceCensus LowSigned CoreProfile GlueOffers
open Core02 (layout)
set_option maxRecDepth 32768
set_option maxHeartbeats 16000000
set_option exponentiation.threshold 4096
set_option Elab.async false

private abbrev stencil := Core02.CoordinateData.R00.certificate
private def shape : GlueRules.Shape 7 4 := .one 0 (some 3)
private def plan : Plan stencil shape Chart02.p Chart02.r Extra02L00V02A4B5F0.layout Extra02Slots02.p Extra02Slots02.r where
  slots := ![.inl 0,.inl 1,.inl 2,.inl 3,.inl 4,.inl 5,.inl 6,.inl 7,.inr false]
  labels := ![.inl 0,.inl 1,.inl 2,.inl 3,.inl 4,.inr false]
  old := by decide +kernel
  first := by decide +kernel
  second := by decide +kernel

private def bank : List (Signed 2 Extra02L00V02A4B5F0.layout Extra02Slots02.p Extra02Slots02.r) := [
  ⟨Extra02L00V02A4B5F0.ref,Extra02L00V02A4B5F0.primal,Extra02L00V02A4B5F0.q,2048,Extra02L00V02A4B5F0.fits,Extra02L00V02A4B5F0.spectrum⟩,
  ⟨Extra02L00V02A4B5F1.ref,Extra02L00V02A4B5F1.primal,Extra02L00V02A4B5F1.q,2048,Extra02L00V02A4B5F1.fits,Extra02L00V02A4B5F1.spectrum⟩]

private theorem coverage : ∀ y : WordCode 9,
    (∀ i j,back (plan.slots i) = some j → y.val.testBit i.val = (Chart02.rep 7).val.testBit j.val) →
    bank.any (fun a=>a.ref==y) = true := by decide +kernel

def entry : Entry stencil Chart02.p Chart02.r (Chart02.rep 7) :=
  offer stencil shape Chart02.p Chart02.r Chart02.positions (Chart02.rep 7) Extra02L00V02A4B5F0.layout Extra02Slots02.p Extra02Slots02.r plan bank coverage

end Levine.RankSeven.Data.Core02Offer01
