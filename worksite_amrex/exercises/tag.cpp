#include <AMReX.H>

#include "tag.hpp"

void exercise_tag() {

    // Coarse box and geometry
    amrex::IntVect lo(0, 0, 0);
    amrex::IntVect hi(63, 63, 63);
    amrex::Box bx0(lo, hi, amrex::IndexType::TheCellType());
    amrex::BoxArray ba0(bx0);
    amrex::DistributionMapping dm0(ba0); 
    amrex::RealBox rbox0({0.0, 0.0, 0.0}, {1.0, 1.0, 1.0});
    amrex::Geometry geom(bx0, &rbox0, 0); 
    amrex::GpuArray<amrex::Real, AMREX_SPACEDIM> const dx = geom.CellSizeArray();


    amrex::Print() << "Zero-box initialized: " << bx0 << std::endl;
    amrex::Print() << "Cell size x: " << dx[0] << std::endl;

    // MultiFab
    int ncomp = 1;
    int ngrow = 1;  // ghost
    amrex::MultiFab mf(ba0, dm0, ncomp, ngrow); 
    amrex::TagBoxArray tags(ba0, dm0);

    // Diagonal wave and tagging
    for (amrex::MFIter mfi(mf); mfi.isValid(); ++mfi) {
        amrex::Box const box = mfi.validbox();    // actual box without ghost cells growth
        amrex::Array4<amrex::Real> const &fab_array = mf.array(mfi);
        amrex::Array4<char> const &tag_array = tags.array(mfi);

        amrex::ParallelFor(box, [=] AMREX_GPU_DEVICE (int i, int j, int k) noexcept {
            fab_array(i, j, k, 0) = (i + j + k > 48) ? 1.0 : 0.0;

            // Tag the cell of the MultiFab with value 1
            tag_array(i, j, k) = (fab_array(i, j, k, 0) == 1.0) ? amrex::TagBox::SET : amrex::TagBox::CLEAR;

            }); // end amrex::ParallelFor

        } // end for amrex::MFIter

    mf.FillBoundary(geom.periodicity());
}




// Esercizio 1: Il Tagging Manuale e l'effetto di max_grid_size e
// blocking_factorObiettivo: Capire come l'algoritmo di Berger-Rigoutsos 
// reagisce ai vincoli geometrici quando rileva celle da raffinare.
// Cosa fare:Inizializza un dominio 2D di 64 × 64 celle (Livello 0)
// usando Geometry e un BoxArray iniziale contenente un unico grande Box.
// Crea una struttura dati per simulare una variabile di stato 
// (es. un MultiFab con 1 componente) e riempila simulando un fronte 
// d'onda diagonale: assegna valore 1.0 se x + y > 48, altrimenti 
// 0.0.Scrivi un ciclo che scorre questo MultiFab e, usando una struttura 
// TagBoxArray, contrassegna (tagga) come TagBox::SET tutte le celle dove 
// il valore è 1.0.Usa la funzione di AMReX amrex::make_new_grids
// (o l'equivalente operazione di clustering della classe BoxArray) 
// per generare il BoxArray del livello 1 basato sulle celle taggate.Il test: 
// Stampa a schermo la lista dei Box generati al livello 1 in tre casi diversi
// modificando i parametri nel codice (o tramite ParmParse):Caso A: 
// max_grid_size = 64, blocking_factor = 2Caso B: max_grid_size = 16, 
// blocking_factor = 2Caso C: max_grid_size = 16, blocking_factor = 8
// Cosa devi osservare: Come cambia il numero totale di Box e la loro 
// dimensione nei tre casi, e come blocking_factor = 8 costringa AMReX 
// a includere nel raffinamento anche celle che non erano state taggate,
//  pur di rispettare la divisibilità.
