## Modern Expectations:
- Many different way to build a software in embedded
- Test requires hardware which may not always be available
- Systems are composed of many different boards which needs to be tested together
- Embedded software are increasing in size due to the increasing Flash memory's capacity
- Each embedded device does a lot of things and it's software may be quite big for this reason.
- Simulate the interaction of different boards is quite challenging

A lot of real world product are composed of multiple single embedded boards. 
Each of then has to be tested but one thing that is very complex is testing the interactions between them. The reason of such complexity comes from the fact that the boards are linked with different medium and that, a lot of time, the boards are very different between one and another.

In particular it's very complex when the development process of each board is different. For example, one is developed using through a manual implementation,
without configuring a cross compilation while all the others have a middleware but it's different for each board.
Another code may derive from a code generator like symulink. 
Because of this those boards cannot interact between except by using the hardware itself.

Nowadays, Software's Systems, also embedded, is inherently distributed and the testing methodology needs to take this into an account. But the embedded software grew a lot in size and in number of abstractions/layers in it due to the increasing capacity of Flash memory of computing power of the embedded boards. Because of this there exists a lot of bugs in such embedded systems that are not dependent on the hardware. 
## Open Problem:
Since software is so different there is no common way to test one or more different embedded firmware together without altering at least one of them.
The problem I would like to answer with this paper is the following:
It's possible to create a system that is able, in theory to simulate any embedded ecosystem regardless of all the #ISA in it?
All of this without emulating every hardware detail of each physical board in the system?

Testing of heterogeneous distributed embedded systems is notoriously complex. Although there are a lot of different tools a lot of them requires in various form to have the hardware or dramatically impact the development process or the software architecture. Most of the time this is acceptable and desirable but sometimes, especially with low quality or legacy software this is not possible.

## Why Is This a Problem?
Current state embedded testing practice can be divided in the following categories:
- **real simulation**: each board is simulated completely. This is very expensive, complex and not always the board your need is available. Porting a new board takes a lot of time and in a situation where we are considering a lot of different boards with potentially different #ISA it's possible that at least one board is not implemented in the simulator. So although this is a very optimal solution is not always feasible.
- **Hardware In the Loop (HIL)**: extremely expensive and even less doable than the real simulation, it requires potentially a rack for each board or for each couple of boards. Extremely accurate testing but very costly and requires the hardware together with expensive and delicate tools.
- **Software In the Loop (SIL)**: There can be two different type:
	- **Symulink**: the code is generated from a generator which assures that from the simulation specification the generated code is equivalent for any target selected. Problematic with many different boards.
	- **Hardware Abstraction Layer ( #HAL )**: through middleware the firmware is cross compiled on two architecture. With this you can test the software in two different architectures. The software have to be prepared accordingly.
- **Hybrid simulation**: Rehosting. Rehost the firmware to test on a different cheaper hardware with the same #ISA. In case of distributed systems use the network to create a communication between the simulations [Halucinator](https://www.usenix.org/conference/usenixsecurity20/presentation/clements). Although this approach may be excellent there are a few caveats:
	- The rehosting is based on the #HAL of the vendor which typically exists but not always.
	- In case of many boards with different #ISA a network infrastructure is required which may be not obvious and complex.

## Research Gap:
Most of the testing procedures for embedded are based on the hardware and they are designed to find bugs related to the hardware which is correct but it's kinda overkill for bugs that are much simpler and software only related.

## What This Thesis Does:
The intent of this document is to question if an alternative practice for testing embedded distributed software without relying on the hardware and without assuming a particular software architecture is feasible starting only from the source code of the firmware.

## Objective
- Define a procedure to "execute" an embedded software on Linux x86_64 without altering the code or assuming a particular #ISA except for being a 32-bit board.
- Define a procedure to simulate different hardware components of an embedded board
- Define a procedure to simulate the communication between different simulated hardware component
- Define a procedure to analyze the state of the simulation

## What This Thesis Does Not:
This thesis does not tell how to alter external tools that may be required for the job. This is important since, as is going to be explained in the following chapters one of the major problems are the inline assembly instructions inside the code of firmware. The goal of the document is to explain a procedure to generate a simulation. Even if the details on how to modify external tools that may be required for the simulation is not provided, an abstract procedure on how, ideally, to patch the tool is provided.
The thesis focus only on super loop based firmware, although the guide could work also for **Real Time System** ( #FreeRTOS, #Zephyr, ... ) they are outside of the document since they require additional considerations which would go outside of the scope of the document. Also **embedded_linux** is not cover for the same reason.
Also this document does not cover multicore board completely, although most of the things are also valid in this case.
One last important consideration is that these system can only test quality based aspects of the firmware, which means that any test cannot be dependent on time. 
This is obvious since the systems "executes" the firmware in an #ISA different from the original and so it cannot guaranteed temporal invariant. Symulink or other system allows that because they enforce a specific development workflow to guarantee their invariant. In my case I consider an already existing source code of firmware, regardless on how it has been developed.
The thesis does not cover 64-bit boards because the extra address space is not presentable in the memory model used in this document and the document aims to question the feasibility rather than create a complete working tool.