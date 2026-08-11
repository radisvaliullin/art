# The Mathematical Principals of Quantum Computer.
Computation Model Based on Multi-Dimensional Numeral System.

Radis R. Valiullin\
radisrower@gmail.com\
August 8, 2026 - version 1.0.0

## Abstract.
Current mainstream computers are binary.
In such computers the smallest unit of memory (cell) is a bit, a two-state object (`0` and `1`).
Logic-gates are also binary (input-output values are binary states).
If we have `2^N` numbers, then on a binary computer, we will need `N*2^N` bits to store them and at least `N*2^N` gates to make computation on them.
It is possible to build a computer with a multi-state memory unit cell.
At least on a math level, it can be an infinite-state cell (analog).
Using a "super" high-cardinality cell allows to encode `2^N` input data numbers in a relatively small number of `N` cells (in the ideal case it can be 1 cell), and do simultaneous computation on all `2^N` numbers.
In the theory of quantum computation that technique is called "quantum parallelism".
In a more generalized form, we can call it "high cardinality parallelism" (HCP).
The HCP can speed up computation by reducing the number of gates (cell transformations) exponentially by `2^N` (in the ideal case, it can reduce to a single gate), but at the same time it introduces extreme complexity in defining computational (transformation) rules of the gates.
One solution for building that type of computation system involves moving from positional numeral system to a numeral system where number is presented as a state in a multi-dimensional state space.

## Example of Task.

Given a list of numbers from `0` to `2^N-1`, where `N` is some integer number large enough to make practically impossible to do computation on binary computer (for example `N=256` or `N=4096`, size of a RSA key).
For each number `x` from `0, .., 2^N-1` range we need to apply computational function `f(x)`.
Output of `f(x)` can be `0` or `1`, and ideally there is only one `x` which gives `f(x)=1`, all other `x` returns `0`.
We want know which `x` return `f(x)=1`.
The function complexity should be polynomial (to be more precise, practically computable).

## Binary Computer approach.

Binary computer can be described as a two-component machine (Fig. 1): the first component is a memory unit Register built from sequence of `N` bits; the second one is a computational Circuit built from a collection of gates.
The size of the register `N` should be enough to store the largest number during computation.
Each cell should have at least one associated gate.
For simplicity, each cell has its own individual gate.
In reality, there can be gates connected to two cells simultaneously (to handle carry bit, for example).

![Fig.1](./imgs/mpqc_binary_computer.svg)
Fig. 1: Binary Computer.

To solve the example task we need to put one number at a time to register and for each number apply computational circuit to compute our function `f(x)`.
In this approach, we need `N` bits and `N` gates and `2^N` iterations to handle all numbers.
For example, when `N=256` we have `2^256` or `~10^77` iterations.
If we spend 1 picosecond (speed of transistor to change state in modern cpu) for one cycle of iterations we will need `2^N` or `~10^77` picoseconds.
`~4.35x10^29` picoseconds have passed since the Big Bang.
We need `10^48` more time to complete our task.
Beginning approximately from `N=21` (take ~100 years) it is practically impossible to solve the task using iterative approach on binary computer.

We can speed up computation on binary machine by parallelizing it (Fig. 2).
In parallel computer, we increase number of registers and associated gates.
To handle all numbers at once, we need `2^N` registers with `N*2^N` bits and at least `N*2^N` associated gates.

![Fig.2](./imgs/mpqc_binary_parallel_computer.svg)
Fig. 2: Binary Parallel Computer.

In such type of a computer we can solve task very quickly, as quickly as computing for one of `x`.
The problem is that starting from `N=256` the number of required bits or gates (`2^256` or `~10^77`) almost equal the number of atoms in the visible part of the universe (`~10^78`-`10^83`).

We either use non-parallel iterative approach reusing same gates or we use parallel approach with duplicated parallel gates.
All number of transformations of bits states will be the same `N*2^N`.
So our real limit is a number of required states transformations.

## Turing Machine. Everything is State and Transformation of state.

From a Turing Machine perspective, computation is a state and a transformation of state based on transformation rules (Fig. 3).

![Fig.3](./imgs/mpqc_turing_machine.svg)
Fig. 3: Turing Machine.

A Head State of Turing Machine is equivalent to the Register of binary computer.
The register stores one of `2^N` unique states.
Same for the Head State.
At any given moment in time, the head state stores one of the states from a set of uniquely allowed states.
The size of the set (cardinality) can be `2^N` similar to the binary machine register.
We can map each state with a number.
From that point of view, numbers and states are interchangeable terms.

The computation process is handled by Head presented with the Transformation Rules Table and the sequence of states (operations) stored in Tape.
It is equivalent to computational circuit of binary machine.

By definition, a function is a set of rules for mapping inputs to outputs.
One way to implement rules is via a table just mapping one input state to another output state.
The table approach has two problems.
One is how to get (pre-compute) output values.
The second one is that the table must have size `2^N` (in one of the dimensions) to be able to handle all possible inputs (the second dimension is a list of functions supported by the machine).
Implementation of that table for large `N` will be practically impossible.
Using only the table approach can work in some limited cases.
For example, when a set of input values is small and pre-computation of outputs is trivial.
Both problems actually are sub-versions of the same problem.
To solve it we decompose the function `f(x)` into a list of more simple functions (operations) stored in tape.
The list is an algorithm.
First, we reduce the complex function into simple operations on numbers (arithmetic operations).
Then using the positional numeral system, we reduce operations on arbitrary numbers to sequence operations on each digit of number.
For support `2^N` input numbers we need just table `DxD` and tape size `N` (actually a little be more to handle carry), where `D` is a number of used digits (`base-D` notation), `N` is a number of positions for store number.

Let us consider some simple example `f(x)=x^2` where our operation is `^2` (power of two).
`x^2` reduces to `x*x` (first step) then multiplication reduces to positional multiplication (second step).
If use `base-2` notation, then we need just `2x2` size transformation (multiplication in this case) table and `N` operations (transformations) in tape.
If use `base-10` notation, then we need a larger `10x10` size table but less number of operations (`0.3N`) because we need less positions to represent number.
We can use `base-2^N` notation and we will need significantly a larger table `(2^N)x(2^N)` but just one position (one operation).

When we do decomposition, we must take the following into account: we must be able pre-compute table, both table and tape must have an appropriate size to be implementable.
A large tape size limits machine by time consumption.
So a good computer model should have a balance between size of transformation table and number of operations in tape.

Today's mainstream computers use `base-2`.
That is because the table size grows by the power of 2 from base but the number of positions decreases logarithmically from base and at the same time we do computation on relatively small numbers (64-bits).
If we take into account the total number of elements (cells, gates, wires, table elements) needed to build a machine, binary solution will have less elements.
As result, we will have a higher computation density for the same physical size (also implementation of binary elements will be much simpler).

## High Cardinality Parallelism (HCP) and Multi-Dimensional Numeral System.

Can we speed up a computer?

If we look for a parallel binary computer approach, all `2^N` registers with `N*2^N` bits is a state in very large set of `2^(N*2^N)` possible states (state space), and at the same time it is just a very large number.
So we can represent `2^N` parallel computations on `2^N` numbers as one single computation on the very large number (single state).
To represent that large number we can use relatively a small number of "super" high cardinality cells.
In other words, a "super" high value base notation.
In the limit it can be just one cell with cardinality `2^(N*2^N)` or it can be analog/infinite-state cell.
If we can exponentially reduce the number of cells we can also exponentially reduce the number of required transformations (gates) and as result exponentially speed up computation.
The question is can we in that case define a transformation rules table?
At least the people discovered some of them for a Quantum Computer.
We can call this technique "High Cardinality Parallelism".

In a binary (classic) computer, we translate the task to the problem of arithmetic operations on positional numbers and it is the bottleneck of that type of machine.
In HCP method, each cell has very large state space or very large number of digits.
If we use a positional system we will need an extremely large transformation table.

Let us look again to the definition of function.
We have at least three forms of representation of a function.
One form is a table function defining function as a table mapping inputs to outputs (for infinite inputs infinite table).
The second form is an analytical function describing transformation of inputs to outputs in an abstract way using abstract mathematical language (mathematic).
The second form does not provide a solution to compute particular output value to particular input value.
It describes general rules to map inputs to outputs.
The third form is an algorithmic function when we convert the second form to the particular algorithm (operations) to compute particular output value for particular input.
In most classical computations, the second form is translated to third form utilizing positional number arithmetic.
To do computation possible on HCP, we need to discover such type of analytical functions (analytical solution) that can be converted to new type of algorithms that are based on a non-positional number system.

Already discovered solutions are based on representation large number as state in "super" multi-dimensional state space (Hilbert).
`2^N` input data are stored as a state in `2^N` dimension space of `N` qubits.
In those discovered algorithms we need a non-exponential number of transformations to compute output value.
The computational power of using multi-dimensional numbers comes from the fact that, in a multi-dimensional state space, we can arrange all states much closer to each other than is possible in one dimension.
As a result, transforming from one state to another requires far fewer steps.
The limit of those solutions is that they are non-universal (Specialized Turing Machine).
They provide a solution to a particular problem with particular input values.

Can we discover a universal solution (Universal Turing Machine) using multi-dimensional space approach or using other approaches allowing to make efficient computation for any arbitrary function `f(x)` on any arbitrary state in appropriate amount of transformations on large numbers like the input data of our task?
If we can not find general solution, can we find specialized solutions for any particular problem, Specialized Turing Machine for any specific task?

HCP model of computation can not be implemented in a written way or using any existing machine because it requires storing an extremely large number (state space).
Such form computation requires a special type of machines be build.
One proposed implementation is a Quantum Computer (QC).

## Everything is computer. Physical implementation complexity.

When we try to build a real (non abstract) computer, we have several additional challenges.
We need to figure out how to set input values, how to implement physically transformation rules and how to extract a result (Fig. 4).

![Fig.4](./imgs/mpqc_everything_is_computer.svg)
Fig. 4: Everything is Computer.

Input of our computer is another machine storing input data of our task.
But we know the "classic" computer can not store `2^N` numbers.
So does an input computer have to be also QC and input of input computer also QC and etc?
We have the same problem with a transformation table.
A Gate implementing an operation is a machine that should operate with large state space.
Should gate itself be a quantum machine?
And should components of that machine also be a quantum computer and etc?
The output result is a value located in large state space and to extract it do we need QC?
Do we have a problem that quantum computer can interact only with quantum computers?

One way to break that vicious circle is to find a way for mapping small and large state spaces.
The input can be a number from a small state space (as on ordinary computer).
After set input as state in small state space, our machine can unwrap it to a required state in large state space (as we do on QC by setting input as `N` zeros and after applying `N` Hadamard gates we obtain state in large state space storing all `2^N` values).
For output we do same.
Output result should be stored in base states accessible on measurement as number with size `2^N` requiring output machine with `N` bits.
For gates the problem is more difficult.
Transformations in large state space should be mapped to transformations in small state space.
One part of the solution is called Quantum Error Correction algorithms.

## Quantum Computer.

Summarizing.
A Quantum computer implements an HCP machine via using quantum objects mathematically described as qubits, where a qubit implements a 4-dimension infinite state cell.
To store and handle `2^N` numbers we need `N` qubits (actually more for storing a intermediate computations and error corrections).
That `N` qubits gives us `2^N` dimension infinite state space.
For this particular problem, we analytically figure out a way to store input data as state in that space and present computation as transformation of that state.
That requires exponentially less modifications of state than on any known binary (positional) machines.

## P vs NP.

In HCP machines, we speed up computation by reducing the number of operations on tape by complicating implementation of transformation rules table.
If we can figure out a way to define those rules for any arbitrary function `f(x)`, will it mean that `NP` equals `P`?
