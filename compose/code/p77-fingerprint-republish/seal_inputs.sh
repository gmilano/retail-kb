#!/usr/bin/env bash
# Pass 77 seal-time census. ZERO network calls. Reads ONLY files committed at or before pass-76 HEAD.
# Asserts the two inputs are byte-identical to the blobs the bar was written against, and exits 1 if not.
set -u
REF="${1:-HEAD}"
NF=compose/code/p73-ellipsis-class/norm_final.tsv
RC=compose/code/p76-title-bound/recensus.tsv
NF_BLOB_EXPECT=45a45e7653de9482d6cd2bfafe33de48c50c0179
RC_BLOB_EXPECT=bb6cbee3cf347bf7b83bbf33e0441b337e2b93dd

nf=$(git rev-parse "$REF:$NF") || exit 1
rc=$(git rev-parse "$REF:$RC") || exit 1
echo "norm_final blob  = $nf"
echo "recensus  blob   = $rc"
[ "$nf" = "$NF_BLOB_EXPECT" ] || { echo "FAIL: norm_final blob moved"; exit 1; }
[ "$rc" = "$RC_BLOB_EXPECT" ] || { echo "FAIL: recensus blob moved"; exit 1; }
echo "BLOB ASSERTION: both inputs byte-identical to the blobs the transcribed bar was written against."

echo "--- structural ---"
echo "norm_final data rows = $(wc -l < $NF)   [unit = bodies]"
echo "recensus lines       = $(wc -l < $RC)   [unit = lines, incl. 1 header]"
echo "recensus data rows   = $(( $(wc -l < $RC) - 1 ))   [unit = bodies]"
echo "norm_final columns   = $(head -1 $NF | awk -F'\t' '{print NF}')"
echo "recensus columns     = $(head -1 $RC | awk -F'\t' '{print NF}')"

echo "--- slug-set agreement between the two inputs (join key integrity) ---"
cut -f1,2,3 "$NF" | sort > /tmp/.nf_keys.$$
tail -n +2 "$RC" | cut -f1,2,3 | sort > /tmp/.rc_keys.$$
echo "keys only in norm_final = $(comm -23 /tmp/.nf_keys.$$ /tmp/.rc_keys.$$ | wc -l)   [unit = bodies]"
echo "keys only in recensus   = $(comm -13 /tmp/.nf_keys.$$ /tmp/.rc_keys.$$ | wc -l)   [unit = bodies]"
echo "keys in both            = $(comm -12 /tmp/.nf_keys.$$ /tmp/.rc_keys.$$ | wc -l)   [unit = bodies]"
rm -f /tmp/.nf_keys.$$ /tmp/.rc_keys.$$

echo "--- recensus control column (pass 76's own arm-A control) ---"
tail -n +2 "$RC" | awk -F'\t' '{print $15}' | sort | uniq -c | sort -rn

echo "--- PRE-PATCH side only (orig_fp). The post-patch aggregate is NOT read at seal time. ---"
tail -n +2 "$RC" | awk -F'\t' '{print $5}' | sort | uniq -c | sort -rn > /tmp/.orig_classes.$$
echo "orig distinct fingerprints = $(wc -l < /tmp/.orig_classes.$$)   [unit = fingerprints]"
echo "orig largest class size    = $(head -1 /tmp/.orig_classes.$$ | awk '{print $1}')   [unit = bodies]"
echo "orig largest class fp      = $(head -1 /tmp/.orig_classes.$$ | awk '{print $2}')"
echo "orig top 6 classes:"
head -6 /tmp/.orig_classes.$$
rm -f /tmp/.orig_classes.$$
