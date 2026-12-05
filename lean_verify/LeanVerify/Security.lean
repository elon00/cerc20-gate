import LeanVerify.Invariants
namespace LeanVerify
theorem cerc20_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cerc20_gateMint st amt val = none := by
  simp [cerc20_gateMint, hLock]

theorem cerc20_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cerc20_gateUnitCostWei) : cerc20_gateMint st amt val = none := by
  unfold cerc20_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem cerc20_gate_zero_owner_rejected (st : ContractState) :
    cerc20_gateAcceptOwner st 0 = none := by
  simp [cerc20_gateAcceptOwner]
end LeanVerify
