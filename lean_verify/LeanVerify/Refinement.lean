import LeanVerify.Correctness
namespace LeanVerify
def mercury_speed_quicInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (mercury_speed_quicMint mercury_speed_quicInit 2 (2 * mercury_speed_quicUnitCostWei)).isSome = true := by decide
example : mercury_speed_quicMint { mercury_speed_quicInit with locked := 2 } 1 mercury_speed_quicUnitCostWei = none := by decide
example : mercury_speed_quicAcceptOwner mercury_speed_quicInit 0 = none := by decide
end LeanVerify
