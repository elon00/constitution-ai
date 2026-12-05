import LeanVerify.Invariants
namespace LeanVerify
theorem constitution_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : constitution_aiMint st amt val = none := by
  simp [constitution_aiMint, hLock]

theorem constitution_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * constitution_aiUnitCostWei) : constitution_aiMint st amt val = none := by
  unfold constitution_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem constitution_ai_zero_owner_rejected (st : ContractState) :
    constitution_aiAcceptOwner st 0 = none := by
  simp [constitution_aiAcceptOwner]
end LeanVerify
