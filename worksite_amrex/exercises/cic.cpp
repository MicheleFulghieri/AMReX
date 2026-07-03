#include <AMReX.H>

#include "cic.hpp"

void exercise_cic() {
    // Domain and geometry
    amrex::IntVect lo{AMREX_D_DECL(0, 0, 0)};
    amrex::IntVect hi {AMREX_D_DECL(31, 31, 31)};
    amrex::Box bx(lo, hi, amrex::IndexType::TheCellType());
    amrex::BoxArray ba(bx);
    amrex::DistributionMapping dm(ba);
    amrex::RealBox rb({AMREX_D_DECL(0.0, 0.0, 0.0)}, {AMREX_D_DECL( 1.0, 1.0, 1.0)});
    amrex::Array<int, AMREX_SPACEDIM> is_periodic = {AMREX_D_DECL(1, 1, 1)};
    int coord = 1; // cartesian coordinates
    amrex::Geometry geom(bx, rb, coord, is_periodic);

    amrex::Print() << "\nDomain initialization..." << std::endl;
    amrex::Print() << "\nBox: " << bx << "    Physical domain: " << rb <<std::endl;

    // Particles initialization
    constexpr int NAoSReal{0};
    constexpr int NAosInt{0};
    constexpr int NSoAReal{1};  // real variables stored separately inside the SoA vectors
    constexpr int NSoAInt{1};

    // Type definition and instantiation of the object
    using MyParticleContainer = amrex::ParticleContainer<NAoSReal, NAosInt, NSoAReal, NSoAInt>; 
    MyParticleContainer pc(geom, dm, ba);
    int lev = 0;

    amrex::Print() << "\nParticle Container initialization..." << std::endl;
    amrex::Print() << "Real comp (SoA): " << NSoAReal << "    Int comp (SoA): " << NSoAInt <<std::endl;
    amrex::Print() << "Number of tiles in the map: " << pc.GetParticles(lev).size() << std::endl;

    // Popoulation of the particle container
    for (amrex::MFIter mfi = pc.MakeMFIter(lev); mfi.isValid(); ++mfi) {
        auto& particles = pc.GetParticles(lev)[std::make_pair(mfi.index(), mfi.LocalTileIndex())];
        amrex::Print() << "\n--- Enter in the box [" << mfi.index() << "], Local tile [" << mfi.LocalTileIndex() << "] ---" << std::endl;

        // SoA attributes
        amrex::Array<amrex::Real, NSoAReal> real_attrs;
        amrex::Array<int, NSoAInt> int_attrs;
        real_attrs[0] = 7.0;
        int_attrs[0]  = 1;
        amrex::Real x = (geom.ProbHi(0) - geom.ProbLo(0)) / 2;
        amrex::Real y = (geom.ProbHi(1) - geom.ProbLo(1)) / 2;
        amrex::Real z = (geom.ProbHi(2) - geom.ProbLo(2)) / 2;

        MyParticleContainer::ParticleType p;
        p.id() = MyParticleContainer::ParticleType::NextID();
        p.cpu() = amrex::ParallelDescriptor::MyProc();
        p.pos(0) = x;
        p.pos(1) = y;
        p.pos(2) = z;
        particles.push_back(p);
        particles.push_back_real(real_attrs);
        particles.push_back_int(int_attrs);

        amrex::Print() << "   > Inserted particle: " << p.id() << " in position (" << p.pos(0) << ", " << p.pos(1) << ", " << p.pos(2) << ")" << std::endl;
    }  // end for mfiter

    amrex::Long num_bef = pc.TotalNumberOfParticles();
    amrex::Print() << "Particles before redistribution: " << num_bef << std::endl;
    pc.Redistribute();   
    amrex::Long num_aft = pc.TotalNumberOfParticles();
    amrex::Print() << "Particles after redistribution: " << num_aft << std::endl;

    // Save plotfile
    std::string save_path = "../outputs/particles";
    std::string plotfile_name = "plt_particles";
    amrex::Vector<std::string> real_comp_names{"rsoa"};   // vector with the real SoA component
    amrex::Vector<std::string> int_comp_names{"isoa"};
    pc.WritePlotFile(save_path, plotfile_name, real_comp_names, int_comp_names);

    amrex::Print() << "Plotfiles saved in " << save_path << std::endl;
    
}






// poi provare inputs tolm https://amrex-codes.github.io/amrex/docs_html/Basics.html