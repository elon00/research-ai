import LeanVerify.Invariants
namespace LeanVerify
theorem research_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : research_aiMint st amt val = none := by
  simp [research_aiMint, hLock]

theorem research_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * research_aiUnitCostWei) : research_aiMint st amt val = none := by
  unfold research_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem research_ai_zero_owner_rejected (st : ContractState) :
    research_aiAcceptOwner st 0 = none := by
  simp [research_aiAcceptOwner]
end LeanVerify
