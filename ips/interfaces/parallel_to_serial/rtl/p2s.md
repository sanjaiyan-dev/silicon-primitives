
# Entity: p2s 
- **File**: p2s.sv

## Diagram
![Diagram](p2s.svg "Diagram")
## Generics

| Generic name | Type | Value | Description |
| ------------ | ---- | ----- | ----------- |
| N            |      | 8     |             |

## Ports

| Port name | Direction | Type    | Description |
| --------- | --------- | ------- | ----------- |
| clk       | input     |         |             |
| rstn      |           |         |             |
| ser_ready |           |         |             |
| par_valid |           |         |             |
| par_data  | input     | [N-1:0] |             |
| par_ready | output    |         |             |
| ser_data  |           |         |             |
| ser_valid |           |         |             |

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
