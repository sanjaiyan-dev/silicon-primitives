
# Entity: s2p 
- **File**: s2p.sv

## Diagram
![Diagram](s2p.svg "Diagram")
## Generics

| Generic name | Type | Value | Description |
| ------------ | ---- | ----- | ----------- |
| N            |      | 8     |             |

## Ports

| Port name | Direction | Type    | Description |
| --------- | --------- | ------- | ----------- |
| clk       | input     |         |             |
| rstn      |           |         |             |
| ser_data  |           |         |             |
| ser_valid |           |         |             |
| par_ready |           |         |             |
| ser_ready | output    |         |             |
| par_valid |           |         |             |
| par_data  | output    | [N-1:0] |             |

## Signals

| Name       | Type               | Description |
| ---------- | ------------------ | ----------- |
| next_state | e                  |             |
| state      | e                  |             |
| count      | logic [N_BITS-1:0] |             |
| shift_reg  | logic [     N-1:0] |             |

## Constants

| Name   | Type | Value | Description |
| ------ | ---- | ----- | ----------- |
| N_BITS |      | (N)   |             |

## Processes
- unnamed: (  )
  - **Type:** always_comb
- unnamed: ( @(posedge clk or negedge rstn) )
  - **Type:** always_ff
- unnamed: ( @(posedge clk or negedge rstn) )
  - **Type:** always_ff
