#include <AMReX.H>
#include <AMReX_Print.H>

#include "exercises/cic.hpp"



int main(int argc, char* argv[]) {
    // Initialize AMReX: sets up MPI, memory pools, and parses command line arguments
    amrex::Initialize(argc, argv);

    // Everything using AMReX classes must be inside this scope
    {
        // amrex::Print() is a thread-safe way to print only from the Root process (Rank 0)
        amrex::Print() << "Hello World from AMReX!\n";

        // Execution of the exercise
        amrex::Print() << "Execution of the exercise...\n";
        exercise_cic();

        amrex::Print() << "\n" << std::endl;
        amrex::Print() << "--------------------------------------" << std::endl;
    }

    // Finalize AMReX: cleans up memory and closes MPI communication
    amrex::Finalize();

    return 0;
}



