import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_synthetics_engine_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_synthetics_engineMint st amt val = none := by
  simp [qmoosa_synthetics_engineMint, hLock]

theorem qmoosa_synthetics_engine_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_synthetics_engineUnitCostWei) : qmoosa_synthetics_engineMint st amt val = none := by
  unfold qmoosa_synthetics_engineMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_synthetics_engine_zero_owner_rejected (st : ContractState) :
    qmoosa_synthetics_engineAcceptOwner st 0 = none := by
  simp [qmoosa_synthetics_engineAcceptOwner]
end LeanVerify
