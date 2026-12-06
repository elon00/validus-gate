import LeanVerify.Correctness
namespace LeanVerify
def validus_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (validus_gateMint validus_gateInit 2 (2 * validus_gateUnitCostWei)).isSome = true := by decide
example : validus_gateMint { validus_gateInit with locked := 2 } 1 validus_gateUnitCostWei = none := by decide
example : validus_gateAcceptOwner validus_gateInit 0 = none := by decide
end LeanVerify
