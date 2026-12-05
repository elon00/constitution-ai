import LeanVerify.Correctness
namespace LeanVerify
def constitution_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (constitution_aiMint constitution_aiInit 2 (2 * constitution_aiUnitCostWei)).isSome = true := by decide
example : constitution_aiMint { constitution_aiInit with locked := 2 } 1 constitution_aiUnitCostWei = none := by decide
example : constitution_aiAcceptOwner constitution_aiInit 0 = none := by decide
end LeanVerify
