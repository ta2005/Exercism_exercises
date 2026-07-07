#!/bin/bash
# Exercism: All Your Base
# Converts a list of digits in one base to another base safely.

# set -x # Uncomment for debugging

ORG_BASE="$1"
TARGET_BASE="$3"
IN_10="0"

# 1. Validation: Ensure we received exactly 3 arguments
if (( $# != 3 )); then
    echo "Error: Missing arguments. Usage: $0 <org_base> <digits> <target_base>" >&2
    exit 1
fi

# 2. Validation: Base bounds must be >= 2
if (( ORG_BASE < 2 )); then
    echo "Error: Original base must be >= 2" >&2
    exit 1
fi

if (( TARGET_BASE < 2 )); then
    echo "Error: Target base must be >= 2" >&2
    exit 1
fi


# 4. Conversion: Base-X to Base-10
for d in $2; do 
    # Ensure digits are positive and strictly less than the base
    if (( d < 0 || d >= ORG_BASE )); then 
        echo "Error: Invalid digit '$d' for base $ORG_BASE" >&2
        exit 1
    fi
    (( IN_10 = IN_10 * ORG_BASE + d ))
done 

# 5. Handle the zero edge case
if (( IN_10 == 0 )); then 
    echo 0
    exit 0
fi 

# 6. Conversion: Base-10 to Target Base
(( MOD = IN_10 % TARGET_BASE ))
RES="$MOD"
(( IN_10 = IN_10 / TARGET_BASE ))

while (( IN_10 != 0 )); do 
    (( MOD = IN_10 % TARGET_BASE ))
    RES="$MOD $RES"
    (( IN_10 = IN_10 / TARGET_BASE ))
done 

# Output the final string representation
echo "$RES"