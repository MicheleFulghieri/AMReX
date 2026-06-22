// Creates the cell-centered 3D box of the exercise, converts it to
// face-centered (along the X-axis) and finally to node-centered, 
// printing its vertex coordinates and the total number of elements.

#include <AMReX.H>

#include "box.hpp"


// // Function to convert cc box in fc box
// inline auto cc_to_fc(amrex::Box cc_bx) {

// }

void exercise_box() {
    amrex::IntVect lo(0,0,0);
    amrex::IntVect hi(3,4,5);

    // ---- CC BOX ----
    amrex::Box cc_box(lo, hi, amrex::IndexType::TheCellType());  // CC box
    amrex::Print() << "\nBox: " << cc_box << std::endl;
    
    amrex::Print() << "\n=== 1. CELL-CENTERED BOX ==="  << std::endl;
    amrex::Print() << "prob_lo =" << lo << "  prob_hi = " << hi << std::endl; 
    amrex::Print() << "Small End: " << cc_box.smallEnd() << " Big End: " << cc_box.bigEnd() << std::endl;
    amrex::Print() << "Total number of cells: " << cc_box.numPts() << std::endl;

    // ---- FC BOX ----
    amrex::Print() << "\n=== 2. FACE-CENTERED BOX ==="  << std::endl;
    amrex::Box fc_box = amrex::surroundingNodes(cc_box, 0);  // centered in y and z but node on x -> fc on x
    amrex::Print() << "Small End: " << fc_box.smallEnd() << " Big End: " << fc_box.bigEnd() << std::endl;
    amrex::Print() << "Total number of X-faces: " << fc_box.numPts() << std::endl;


    // ---- NC BOX ----
    amrex::Print() << "\n=== 3. NODE-CENTERED ===" << std::endl;
    amrex::Box nc_box = amrex::surroundingNodes(cc_box);
    amrex::Print() << "Small End: " << nc_box.smallEnd() << " Big End: " << nc_box.bigEnd() << std::endl;
    amrex::Print() << "Total number of nodes: " << nc_box.numPts() << std::endl;

}

