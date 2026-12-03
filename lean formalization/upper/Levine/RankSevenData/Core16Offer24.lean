import Levine.RankSevenData.GlueOffers
import Levine.RankSevenData.Glue16Layouts
import Levine.RankSevenData.Extra16L00V02A2B6F0V10A5B7F0
import Levine.RankSevenData.Extra16L00V02A2B6F0V10A5B7F1
import Levine.RankSevenData.Extra16L00V02A2B6F1V10A5B7F0
import Levine.RankSevenData.Extra16L00V02A2B6F1V10A5B7F1

namespace Levine.RankSeven.Data.Core16Offer24

open Anchor Quotient GraphicMinor SpaceCensus LowSigned CoreProfile GlueOffers
open Core16 (layout)
set_option maxRecDepth 32768
set_option maxHeartbeats 16000000
set_option exponentiation.threshold 4096
set_option Elab.async false

private abbrev stencil := Core16.CoordinateData.R00.certificate
private def shape : GlueRules.Shape 6 5 := .two 0 4 (some 1) (some 4)
private def plan : Plan stencil shape Chart16.p Chart16.r Extra16L00V02A2B6F0V10A5B7F0.layout Extra16Slots0210.p Extra16Slots0210.r where
  slots := ![.inl 0,.inl 1,.inl 2,.inl 3,.inl 4,.inl 5,.inl 6,.inl 7,.inl 8,.inr false,.inr true]
  labels := ![.inl 0,.inl 1,.inl 2,.inl 3,.inl 4,.inl 5,.inr false,.inr true]
  old := by decide +kernel
  first := by decide +kernel
  second := by decide +kernel

private def bank : List (Signed 16 Extra16L00V02A2B6F0V10A5B7F0.layout Extra16Slots0210.p Extra16Slots0210.r) := [
  ⟨Extra16L00V02A2B6F0V10A5B7F0.ref,Extra16L00V02A2B6F0V10A5B7F0.primal,Extra16L00V02A2B6F0V10A5B7F0.q,2048,Extra16L00V02A2B6F0V10A5B7F0.fits,Extra16L00V02A2B6F0V10A5B7F0.spectrum⟩,
  ⟨Extra16L00V02A2B6F0V10A5B7F1.ref,Extra16L00V02A2B6F0V10A5B7F1.primal,Extra16L00V02A2B6F0V10A5B7F1.q,2048,Extra16L00V02A2B6F0V10A5B7F1.fits,Extra16L00V02A2B6F0V10A5B7F1.spectrum⟩,
  ⟨Extra16L00V02A2B6F1V10A5B7F0.ref,Extra16L00V02A2B6F1V10A5B7F0.primal,Extra16L00V02A2B6F1V10A5B7F0.q,2048,Extra16L00V02A2B6F1V10A5B7F0.fits,Extra16L00V02A2B6F1V10A5B7F0.spectrum⟩,
  ⟨Extra16L00V02A2B6F1V10A5B7F1.ref,Extra16L00V02A2B6F1V10A5B7F1.primal,Extra16L00V02A2B6F1V10A5B7F1.q,2048,Extra16L00V02A2B6F1V10A5B7F1.fits,Extra16L00V02A2B6F1V10A5B7F1.spectrum⟩]

private theorem coverage : ∀ y : WordCode 11,
    (∀ i j,back (plan.slots i) = some j → y.val.testBit i.val = (Chart16.rep 3).val.testBit j.val) →
    bank.any (fun a=>a.ref==y) = true := by decide +kernel

def entry : Entry stencil Chart16.p Chart16.r (Chart16.rep 3) :=
  offer stencil shape Chart16.p Chart16.r Chart16.positions (Chart16.rep 3) Extra16L00V02A2B6F0V10A5B7F0.layout Extra16Slots0210.p Extra16Slots0210.r plan bank coverage

end Levine.RankSeven.Data.Core16Offer24
