#include <AMReX.H>

#include "dm.hpp"


void exercise_dm() {

    // Domain box
    amrex::IntVect prob_lo(0,0,0);
    amrex::IntVect prob_hi(127, 127, 127);
    amrex::Box domain_box(prob_lo, prob_hi, amrex::IndexType::TheCellType());

    // BoxArray creation 
    amrex::BoxArray ba(domain_box);
    ba.maxSize(64);
    amrex::Print() << "\nBox Array: " << ba << std::endl;
    amrex::Print() << "Total number of cells: " << ba.numPts() << std::endl;
    amrex::Print() << "Size:  " << ba.size() << std::endl;

    // DM creation for 4 processors
    amrex::DistributionMapping dm(ba, 4);
    for(int i = 0; i < ba.size(); i++) {
        amrex::Print() << "Box " << i << " assigned to processor " << dm[i] << std::endl;
    }

}

