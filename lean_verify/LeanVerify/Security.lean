import LeanVerify.Invariants
namespace LeanVerify
theorem geoloc_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : geoloc_gateMint st amt val = none := by
  simp [geoloc_gateMint, hLock]

theorem geoloc_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * geoloc_gateUnitCostWei) : geoloc_gateMint st amt val = none := by
  unfold geoloc_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem geoloc_gate_zero_owner_rejected (st : ContractState) :
    geoloc_gateAcceptOwner st 0 = none := by
  simp [geoloc_gateAcceptOwner]
end LeanVerify
