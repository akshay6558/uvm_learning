# Concept 5: AXI Burst Transactions

## What is a Burst Transaction?

In AXI, a burst transaction is a single request (one address phase) that transfers multiple pieces of data (multiple data phases, or "beats").

### Key Parameters

1. **AWLEN / ARLEN (Burst Length)**
   - Defines the exact number of data transfers (beats) that occur within the burst.
   - Formula: `Length = AxLEN + 1`
   - Example: `AxLEN = 3` means 4 beats.
   - Note: Max length depends on burst type (INCR supports up to 256 beats).

2. **AWSIZE / ARSIZE (Burst Size)**
   - Defines the maximum number of bytes transferred in each data beat.
   - Encoded as `2^AxSIZE` bytes.
   - Example: `AxSIZE = 2` means 4 bytes per beat.
   - Note: The size cannot exceed the data bus width.

3. **AWBURST / ARBURST (Burst Type)**
   - Determines how the address is calculated for each subsequent beat in the burst.

### Burst Types

1. **FIXED (`2'b00`)**
   - The address remains the **same** for every beat in the burst.
   - Useful for: Loading/emptying a FIFO where all data goes to/comes from the same memory location.

2. **INCR (`2'b01`)**
   - The address for each beat is an **increment** of the previous beat's address.
   - The increment value is determined by the burst size (`AxSIZE`).
   - Example: Start Address = `0x1000`, Size = `4 bytes`.
     - Beat 0: `0x1000`
     - Beat 1: `0x1004`
     - Beat 2: `0x1008`
   - Useful for: Normal sequential memory accesses (like reading a cache line or block of data).

3. **WRAP (`2'b10`)**
   - Similar to INCR, but the address **wraps around** when it reaches an upper address boundary (wrap boundary).
   - Wrap Boundary = `(Start Address / (Number of Bytes in Burst)) * (Number of Bytes in Burst)`
   - Number of Bytes in Burst = `(AxLEN + 1) * (2^AxSIZE)`
   - Requirements: Start address must be aligned to the size of each beat, and the length must be 2, 4, 8, or 16.
   - Useful for: Cache line fills where the processor needs a specific word first (critical word first) and then wraps around to get the rest of the cache line.

## Notes Section (Fill as you learn):

### Questions I had:
1.

### Ah-ha moments:
1.

### Things to remember:
1.
