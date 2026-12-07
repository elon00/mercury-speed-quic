-- Grounded in mercury-speed-quic (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def mercury_speed_quicUnitCostWei : Nat := 100000
def mercury_speed_quicMaxCap : Nat := 10000
def mercury_speed_quicDecimals : Nat := 18
inductive MercurySpeedQuicErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
