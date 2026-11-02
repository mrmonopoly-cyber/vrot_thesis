Open problem: Testing of heterogeneous embedded systems.

## Why is this a problem?
Current state embedded testing practice can be divided in the following categories:
- **real simulation**: each board is simulated completely. This is very expensive, complex and not always the board your need is available. Porting a new board takes a lot of time and in a situation where we are considering a lot of different boards with potentially different ISA it's possible that at least one board is not implemented in the simulator. So although this is a very optimal solution is not always practible
- **Hardware In the Loop (HIL)**: extremely expensive and even less doable then the real simulation, it requires potentially a rack for each board or for each couple of boards. Extremely accurate testing but very costly and requires the hardware together with expensive and delicate tools.
- **Software In the Loop (SIL)**: There can be two different type:
	- Symulink: the code is generated from a generator which assures that from the simulation specification the generated code is equivalent for any target selected. Problematic with many different boards.
	- HAL based: through a middleware the firmware is cross compiled on two architecture. With this you can test the software two different places. The software have to be prepared accordingly.