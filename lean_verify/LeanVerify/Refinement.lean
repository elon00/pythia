import LeanVerify.Correctness
namespace LeanVerify
def pythiaInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pythiaMint pythiaInit 2 (2 * pythiaUnitCostWei)).isSome = true := by decide
example : pythiaMint { pythiaInit with locked := 2 } 1 pythiaUnitCostWei = none := by decide
example : pythiaAcceptOwner pythiaInit 0 = none := by decide
end LeanVerify
