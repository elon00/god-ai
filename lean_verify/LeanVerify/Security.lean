import LeanVerify.Invariants
namespace LeanVerify
theorem god_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : god_aiMint st amt val = none := by
  simp [god_aiMint, hLock]

theorem god_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * god_aiUnitCostWei) : god_aiMint st amt val = none := by
  unfold god_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem god_ai_zero_owner_rejected (st : ContractState) :
    god_aiAcceptOwner st 0 = none := by
  simp [god_aiAcceptOwner]
end LeanVerify
