The system is composed of three elements:
- pe_lib: common lib for the Peripherals
- bus_lib: common lib for the VBus
- sim_lib: the simulator itself to run a simulation you use this library to code a simulation


The main library is sim_lib and every interaction the user does to create the simulation passes through this library. All the other are used to create new peripherals and new VBus for the simulations.

The system work around Wasm with Wamr as execution environment. 