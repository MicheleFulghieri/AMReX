#ifndef MY_AMR_CORE_HPP
#define MY_AMR_CORE_HPP

#include <AMReX.H>
#include <AMReX_AmrCore.H>

class MyAmrCore : public amrex::AmrCore {
    public:
        MyAmrCore();                   // constructor
        virtual ~MyAmrCore() override; // distructor

    protected:

    // Tag the cells for the refinement
    virtual void ErrorEst (int lev, amrex::TagBoxArray& tags, amrex::Real time, int ngrow) override;
    
    // Create a level from scratch at the beginnig of the simulation

    
    ////////////////////////////////////////////////////////////////
    // LE 5 FUNZIONI VIRTUALI PURE DI AMRCORE (Da implementare nel .cpp)
    /////////////////////////////////////////////////////////////////

    // 1. Tagga le celle per il raffinamento
    virtual void ErrorEst (int lev, amrex::TagBoxArray& tags, amrex::Real time, int ngrow) override;

    // 2. Crea un livello da zero all'inizio della simulazione
    virtual void MakeNewLevelFromScratch (int lev, amrex::Real time, 
                                          const amrex::BoxArray& ba, 
                                          const amrex::DistributionMapping& dm) override;

    // 3. Crea un livello fine interpolando i dati dal livello coarse
    virtual void MakeNewLevelFromCoarse (int lev, amrex::Real time, 
                                         const amrex::BoxArray& ba, 
                                         \
                                         const amrex::DistributionMapping& dm) override;

    // 4. Ricalcola le griglie di un livello esistente e sposta i dati vecchi
    virtual void RemakeLevel (int lev, amrex::Real time, 
                              const amrex::BoxArray& ba, 
                              const amrex::DistributionMapping& dm) override;

    // 5. Cancella i dati di un livello quando viene rimosso
    virtual void ClearLevel (int lev) override;

private:
    // Il vettore di MultiFab: conterrà una MultiFab per ogni livello di raffinamento!
    // È il concetto di cui parlava la guida ("an array of MultiFabs, one for each level")
    amrex::Vector<amrex::MultiFab> physical_data;

    // Parametri della simulazione
    int ncomp = 1;
    int ngrow = 1;

    protected:





};


# endif