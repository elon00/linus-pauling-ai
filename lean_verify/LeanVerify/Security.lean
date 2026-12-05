import LeanVerify.Invariants
namespace LeanVerify
theorem linus_pauling_ai_curve_price_nonzero (supply : Nat) :
    linus_pauling_aiCurvePrice supply > 0 := by
  unfold linus_pauling_aiCurvePrice linus_pauling_aiInitialPrice
  omega

theorem linus_pauling_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : linus_pauling_aiDisburse st caller amt = none := by
  simp [linus_pauling_aiDisburse, hAuth]

theorem linus_pauling_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : linus_pauling_aiDisburse st caller amt = none := by
  unfold linus_pauling_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
