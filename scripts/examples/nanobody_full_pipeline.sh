#!/bin/bash

# ============================================================================
# Nanobody design pipeline (CogniChem fork — RFdiffusion + ProteinMPNN only)
# ============================================================================
# Antibody RF2 (RF2_ab.pt) is excluded (non-commercial). TCR RF2 uses separate weights.
#
# Usage: bash scripts/examples/nanobody_full_pipeline.sh
# ============================================================================

set -e

TARGET_PDB="scripts/examples/example_inputs/flu_HA.pdb"
FRAMEWORK_PDB="scripts/examples/example_inputs/h-NbBCII10.pdb"
OUTPUT_DIR="scripts/examples/example_outputs/nb_ha_pipeline"

NUM_DESIGNS=1000
DESIGN_LOOPS="H1:7,H2:6,H3:5-13"
HOTSPOTS="B146,B170,B177"
DIFFUSER_T=50
NUM_SEQS=4
SAMPLING_TEMP=0.2

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
cd "$PROJECT_ROOT"

mkdir -p "$OUTPUT_DIR"

DIFFUSION_OUTPUT="$OUTPUT_DIR/1_rfdiffusion.qv"
MPNN_OUTPUT="$OUTPUT_DIR/2_proteinmpnn.qv"

echo "=============================================="
echo "Nanobody Design Pipeline (2-stage)"
echo "=============================================="

echo ""
echo "[Step 1/2] Running RFdiffusion..."
uv run rfdiffusion \
    --target "$TARGET_PDB" \
    --framework "$FRAMEWORK_PDB" \
    --output-quiver "$DIFFUSION_OUTPUT" \
    --num-designs "$NUM_DESIGNS" \
    --design-loops "$DESIGN_LOOPS" \
    --hotspots "$HOTSPOTS" \
    --diffuser-t "$DIFFUSER_T" \
    --deterministic

echo ""
echo "[Step 2/2] Running ProteinMPNN..."
uv run proteinmpnn \
    --input-quiver "$DIFFUSION_OUTPUT" \
    --output-quiver "$MPNN_OUTPUT" \
    --seqs-per-struct "$NUM_SEQS" \
    --temperature "$SAMPLING_TEMP"

echo ""
echo "Pipeline complete. Outputs:"
echo "  $DIFFUSION_OUTPUT"
echo "  $MPNN_OUTPUT"
