#!/usr/bin/env python3

import hashlib

# The target hash extracted from the SSM-PIN2 JavaScript.
correct_hash = "724fbb027396e86ab68c116ad40fb9b6ebba09fb"

# The challenge uses a six-digit numerical PIN.
pin_length = 6

# Generate every possible six-digit PIN, including leading zeros.
for number in range(10 ** pin_length):

    # Convert the number into a six-character string.
    # Example: 42 becomes "000042".
    pin = str(number).zfill(pin_length)

    # Step 1: Calculate the MD5 hash of the PIN.
    md5_hash = hashlib.md5(pin.encode()).digest()

    # Step 2: Calculate SHA-1 of the MD5 result.
    sha1_hash = hashlib.sha1(md5_hash).hexdigest()

    # Compare the calculated hash with the target hash.
    if sha1_hash == correct_hash:

        # Display the discovered PIN.
        print(f"PIN found: {pin}")
        break

else:
    # This executes if no matching PIN was found.
    print("No matching PIN found.")

