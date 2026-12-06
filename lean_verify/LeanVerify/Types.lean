-- Grounded in samavesh-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def samavesh_aiQuotaCap : Nat := 10000
def samavesh_aiEpochUnit : Nat := 100000
inductive SamaveshAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
