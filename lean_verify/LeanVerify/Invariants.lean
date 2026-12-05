import LeanVerify.Transitions
namespace LeanVerify
def linus_pauling_aiCurvePrice (supply : Nat) : Nat :=
  linus_pauling_aiInitialPrice + linus_pauling_aiSlope * supply
end LeanVerify
