import LeanVerify.Correctness
namespace LeanVerify
def titanmInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (titanmMint titanmInit 2 (2 * titanmUnitCostWei)).isSome = true := by decide
example : titanmMint { titanmInit with locked := 2 } 1 titanmUnitCostWei = none := by decide
example : titanmAcceptOwner titanmInit 0 = none := by decide
end LeanVerify
