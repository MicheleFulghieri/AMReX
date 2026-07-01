#include <AMReX.H>

#include "coord.hpp"


void exercise_coord() {
    amrex::IntVect lo(0, 0, 0);
    amrex::IntVect hi(63, 63, 63);
    amrex::Box domain(lo, hi, amrex::IndexType::TheCellType());

    // Physical limits
    amrex::RealBox real_box({0.0, 0.0, 0.0}, {100.0, 100.0, 100.0});   // Mpc

    // Geometry
    amrex::Vector<int> is_periodic{1, 1, 1};
    amrex::Geometry geom(domain, &real_box, amrex::CoordSys::cartesian, is_periodic.data());

    // Resolution
    amrex::RealVect dx = geom.CellSizeArray();
    amrex::Print() << "\nResolution (x,y,z): (" << dx[0] << ", " << dx[1] << ", " << dx[2] << ") Mpc" << std::endl;

    // Indices of (2.5, 50.0, 75.0) Mpc
    amrex::Real x = 2.5;
    amrex::Real y = 50.0;
    amrex::Real z = 75.0;
    int i = (x / dx[0]) - 0.5 - (lo[0] / dx[0]);
    int j = (y / dx[1]) - 0.5 - (lo[1] / dx[1]);
    int k = (z / dx[2]) - 0.5 - (lo[2] / dx[2]);
    amrex::Print() << "\n(i, j, k): (" << i << ", " << j << ", " << k << ")" << std::endl;

}


