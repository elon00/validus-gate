import LeanVerify.Invariants
namespace LeanVerify
theorem validus_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : validus_gateMint st amt val = none := by
  simp [validus_gateMint, hLock]

theorem validus_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * validus_gateUnitCostWei) : validus_gateMint st amt val = none := by
  unfold validus_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem validus_gate_zero_owner_rejected (st : ContractState) :
    validus_gateAcceptOwner st 0 = none := by
  simp [validus_gateAcceptOwner]
end LeanVerify
