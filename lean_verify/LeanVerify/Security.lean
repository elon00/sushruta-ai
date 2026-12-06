import LeanVerify.Invariants
namespace LeanVerify
theorem sushruta_ai_curve_price_nonzero (supply : Nat) :
    sushruta_aiCurvePrice supply > 0 := by
  unfold sushruta_aiCurvePrice sushruta_aiInitialPrice
  omega

theorem sushruta_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : sushruta_aiDisburse st caller amt = none := by
  simp [sushruta_aiDisburse, hAuth]

theorem sushruta_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : sushruta_aiDisburse st caller amt = none := by
  unfold sushruta_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
