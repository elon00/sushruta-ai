import LeanVerify.Transitions
namespace LeanVerify
def sushruta_aiCurvePrice (supply : Nat) : Nat :=
  sushruta_aiInitialPrice + sushruta_aiSlope * supply
end LeanVerify
