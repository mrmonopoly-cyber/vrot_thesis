## Modern expectations:
Nowaday Software's Systems, also embedded, is inherently distributed and the testing methodology needs to take this into an account. But the embedded software grew a lot in size and in number of abstractions/layers in it due to the increasing capacity of Flash memory of computing power of the embedded boards. Because of this there exists a lot of bugs in such embedded systems that are not dependent on the hardware. 
## Open problem:
Testing of heterogeneous distributed embedded systems is notoriously complex. Although there are a lot of different tools a lot of them requires in various form to have the hardware or dramatically impact the development process or the software architecture. Most of the time this is acceptable and desirable but sometimes, especially with low quality or legacy software this is not possible.

## Why is this a problem?
Current state embedded testing practice can be divided in the following categories:
- **real simulation**: each board is simulated completely. This is very expensive, complex and not always the board your need is available. Porting a new board takes a lot of time and in a situation where we are considering a lot of different boards with potentially different #ISA it's possible that at least one board is not implemented in the simulator. So although this is a very optimal solution is not always fesible.
- **Hardware In the Loop (HIL)**: extremely expensive and even less doable then the real simulation, it requires potentially a rack for each board or for each couple of boards. Extremely accurate testing but very costly and requires the hardware together with expensive and delicate tools.
- **Software In the Loop (SIL)**: There can be two different type:
	- **Symulink**: the code is generated from a generator which assures that from the simulation specification the generated code is equivalent for any target selected. Problematic with many different boards.
	- **Hardware Abstraction Layer ( #HAL )**: through a middleware the firmware is cross compiled on two architecture. With this you can test the software two different places. The software have to be prepared accordingly.
- **Hybrid simulation**: Rehosting.  Rehost the firmware to test on a different cheaper hardware with the same #ISA. In case of distributed systems use the network to create a communication between the simulations [Halucinator](https://www.usenix.org/conference/usenixsecurity20/presentation/clements). Although this approach is very good there are a few caveats:
	- the rehosting is based on the #HAL of the vendor which typically exists but not always.
	- in case of many boards with different #ISA a network infrastructure is required which may be not obvious and complex.

## Research gap:
Most of the testing procedures for embedded are based on the hardware and they are designed to find bugs related to the hardware which is correct but it's kinda overkill for bugs that are much simpler and software only related.

## What this thesis does:
The intent of this document is to question if an alternative practice for testing embedded distributed software without relying on the hardware and without assuming a particular software architecture is feasible starting only from the source code of the firmware.

## Objective
- define a procedure to "execute" an embedded software on Linux x86_64 without altering the code or assuming a particular #ISA except for being a 32-bit board.
- define a procedure to simulate different hardware components of an embedded board
- define a procedure to simulate the communication between different simulated hardware component
- define a procedure to analyze the state of the simulation

## What this thesis does not:
This thesis does not tell how to alter external tools that may be required for the job. This is important since, as is going to be explained in the following chapters on of the major problems are the inline assembly instructions inside a code of a firmware. The goal of the document is explain a procedure to generate a simulation. Even if the details on how modify external tools that may be required for the simulation is not provided, an abstract procedure on how do patch the tool is provided.
The thesis focus only on super loop based firmware, although the guide could work also for **Real Time System** ( #FreeRTOS, #Zephyr, ... ) they are outside of the document since they require additional considerations which would go outside of the scope of the document. Also **embedded_linux** is not cover for the same reason.
Also this document does not cover multi-core board completely, although most of the things are also valid in this case.