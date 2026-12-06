import LeanVerify.Invariants
namespace LeanVerify
theorem mercury_speed_quic_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mercury_speed_quicMint st amt val = none := by
  simp [mercury_speed_quicMint, hLock]

theorem mercury_speed_quic_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mercury_speed_quicUnitCostWei) : mercury_speed_quicMint st amt val = none := by
  unfold mercury_speed_quicMint
  simp [Nat.not_le_of_lt hUnder]

theorem mercury_speed_quic_zero_owner_rejected (st : ContractState) :
    mercury_speed_quicAcceptOwner st 0 = none := by
  simp [mercury_speed_quicAcceptOwner]
end LeanVerify
