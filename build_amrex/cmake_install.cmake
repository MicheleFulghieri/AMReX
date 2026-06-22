# Install script for directory: /data/mfulghieri/amrex_project/amrex

# Set the install prefix
if(NOT DEFINED CMAKE_INSTALL_PREFIX)
  set(CMAKE_INSTALL_PREFIX "/data/mfulghieri/amrex_project/install_amrex")
endif()
string(REGEX REPLACE "/$" "" CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}")

# Set the install configuration name.
if(NOT DEFINED CMAKE_INSTALL_CONFIG_NAME)
  if(BUILD_TYPE)
    string(REGEX REPLACE "^[^A-Za-z0-9_]+" ""
           CMAKE_INSTALL_CONFIG_NAME "${BUILD_TYPE}")
  else()
    set(CMAKE_INSTALL_CONFIG_NAME "Release")
  endif()
  message(STATUS "Install configuration: \"${CMAKE_INSTALL_CONFIG_NAME}\"")
endif()

# Set the component getting installed.
if(NOT CMAKE_INSTALL_COMPONENT)
  if(COMPONENT)
    message(STATUS "Install component: \"${COMPONENT}\"")
    set(CMAKE_INSTALL_COMPONENT "${COMPONENT}")
  else()
    set(CMAKE_INSTALL_COMPONENT)
  endif()
endif()

# Install shared libraries without execute permission?
if(NOT DEFINED CMAKE_INSTALL_SO_NO_EXE)
  set(CMAKE_INSTALL_SO_NO_EXE "1")
endif()

# Is this installation the result of a crosscompile?
if(NOT DEFINED CMAKE_CROSSCOMPILING)
  set(CMAKE_CROSSCOMPILING "FALSE")
endif()

# Set default install directory permissions.
if(NOT DEFINED CMAKE_OBJDUMP)
  set(CMAKE_OBJDUMP "/usr/bin/objdump")
endif()

if(NOT CMAKE_INSTALL_LOCAL_ONLY)
  # Include the install script for the subdirectory.
  include("/data/mfulghieri/amrex_project/build_amrex/Src/cmake_install.cmake")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/cmake/AMReX" TYPE FILE FILES
    "/data/mfulghieri/amrex_project/build_amrex/lib/cmake/AMReX/AMReXConfig.cmake"
    "/data/mfulghieri/amrex_project/build_amrex/lib/cmake/AMReX/AMReXConfigVersion.cmake"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib" TYPE STATIC_LIBRARY FILES "/data/mfulghieri/amrex_project/build_amrex/Src/libamrex_3d.a")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/include" TYPE FILE FILES
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_ccse-mpi.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Math.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Algorithm.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Any.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Array.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_BlockMutex.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Enum.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuComplex.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Order.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_SmallMatrix.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_ConstexprFor.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Vector.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_TableData.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Tuple.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_TypeList.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Demangle.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Exception.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Extension.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_PODVector.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_ParmParse.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Functional.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Stack.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_String.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Utility.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_FileSystem.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_ValLocPair.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Reduce.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Scan.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Partition.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Morton.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Random.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_RandomEngine.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_BLassert.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_ArrayLim.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_REAL.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_INT.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_CONSTANTS.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_SPACE.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_DistributionMapping.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_ParallelDescriptor.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_OpenMP.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_ParallelReduce.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_ForkJoin.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_ParallelContext.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_VisMFBuffer.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_VisMF.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_AsyncOut.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_BackgroundThread.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Arena.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_BArena.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_CArena.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_PArena.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_SArena.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_DataAllocator.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_BLProfiler.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_BLBackTrace.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_BLFort.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_NFiles.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_parstream.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_ANSIEscCode.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_FabConv.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_FPC.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_VectorIO.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Print.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_IntConv.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_IOFormat.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Box.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_BoxIterator.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Dim3.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_IntVect.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_IndexType.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Loop.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Loop.nolint.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Orientation.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Periodicity.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_RealBox.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_RealVect.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_BoxList.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_BoxArray.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_BoxDomain.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_FArrayBox.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_IArrayBox.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_BaseFab.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Array4.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_MakeType.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_TypeTraits.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_FabDataType.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_FabFactory.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_BaseFabUtility.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_MultiFab.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_MFCopyDescriptor.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_iMultiFab.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_FabArrayBase.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_MFIter.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_FabArray.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_FACopyDescriptor.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_FabArrayCommI.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_FBI.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_PCI.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_FabArrayUtility.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_LayoutData.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_CoordSys.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_COORDSYS_3D_C.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_COORDSYS_C.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Geometry.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_MultiFabUtil.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_MultiFabUtilI.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_MultiFabUtil_3D_C.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_MultiFabUtil_nd_C.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_MultiFabUtil_C.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_BCRec.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_PhysBCFunct.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_BCUtil.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_BC_TYPES.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_FilCC_3D_C.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_FilCC_C.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_FilFC_3D_C.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_FilFC_C.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_FilND_C.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_NonLocalBC.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_NonLocalBCImpl.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_PlotFileUtil.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_PlotFileDataImpl.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_FEIntegrator.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_IntegratorBase.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_RKIntegrator.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_TimeIntegrator.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_RungeKutta.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Gpu.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuQualifiers.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuKernelInfo.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuPrint.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuAssert.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuTypes.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuControl.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuLaunch.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuLaunch.nolint.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuLaunchGlobal.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuLaunchMacrosG.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuLaunchMacrosG.nolint.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuLaunchMacrosC.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuLaunchMacrosC.nolint.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuLaunchFunctsG.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuLaunchFunctsC.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuLaunchFunctsSIMD.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuError.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuDevice.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuBuffer.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuAtomic.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuUtility.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuAsyncArray.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuElixir.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuMemory.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuRange.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuReduce.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuAllocators.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_GpuContainers.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_TrackedVector.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_MFParallelFor.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_MFParallelForC.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_MFParallelForG.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_SIMD.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_TagParallelFor.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_CTOParallelForImpl.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_ParReduce.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_CudaGraph.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Machine.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_MemPool.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/Parser/AMReX_Parser.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/Parser/AMReX_Parser_Exe.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/Parser/AMReX_Parser_Y.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/Parser/amrex_parser.lex.nolint.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/Parser/amrex_parser.tab.nolint.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/Parser/AMReX_IParser.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/Parser/AMReX_IParser_Exe.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/Parser/AMReX_IParser_Y.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/Parser/amrex_iparser.lex.nolint.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/Parser/amrex_iparser.tab.nolint.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_LUSolver.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_Slopes_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_BaseFwd.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Base/AMReX_MPMD.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Boundary/AMReX_FabSet.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Boundary/AMReX_BndryRegister.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Boundary/AMReX_Mask.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Boundary/AMReX_MultiMask.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Boundary/AMReX_BndryData.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Boundary/AMReX_BoundCond.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Boundary/AMReX_InterpBndryData.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Boundary/AMReX_LO_BCTYPES.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Boundary/AMReX_InterpBndryData_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Boundary/AMReX_InterpBndryData_3D_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Boundary/AMReX_LOUtil_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Boundary/AMReX_YAFluxRegister.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Boundary/AMReX_YAFluxRegister_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Boundary/AMReX_YAFluxRegister_3D_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Boundary/AMReX_BoundaryFwd.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Boundary/AMReX_EdgeFluxRegister.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_AmrCore.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_Cluster.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_ErrorList.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_FillPatchUtil.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_FillPatchUtil_I.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_FillPatcher.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_FluxRegister.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_InterpBase.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_MFInterpolater.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_Interpolater.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_TagBox.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_AmrMesh.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_FluxReg_3D_C.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_FluxReg_C.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_Interp_C.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_Interp_3D_C.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_MFInterp_C.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_MFInterp_3D_C.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_InterpFaceRegister.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_InterpFaceReg_C.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_InterpFaceReg_3D_C.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_AmrCoreFwd.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_AmrParGDB.H"
    "/data/mfulghieri/amrex_project/amrex/Src/AmrCore/AMReX_AmrParticles.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Amr/AMReX_LevelBld.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Amr/AMReX_Amr.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Amr/AMReX_AmrLevel.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Amr/AMReX_Derive.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Amr/AMReX_StateData.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Amr/AMReX_PROB_AMR_F.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Amr/AMReX_StateDescriptor.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Amr/AMReX_AuxBoundaryData.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Amr/AMReX_Extrapolater.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Amr/AMReX_extrapolater_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Amr/AMReX_extrapolater_3D_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Amr/AMReX_AmrFwd.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLMG.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLMG_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLMG_3D_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLMGBndry.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLLinOp.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLLinOp_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLCellLinOp.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLNodeLinOp.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLNodeLinOp_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLNodeLinOp_3D_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLCellABecLap.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLCellABecLap_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLCellABecLap_3D_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLCGSolver.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_PCGSolver.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLABecLaplacian.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLABecLap_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLABecLap_3D_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLALaplacian.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLALap_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLALap_3D_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLPoisson.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLPoisson_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLPoisson_3D_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/AMReX_GMRES.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/AMReX_GMRES_MLMG.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/AMReX_GMRES_MV.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/AMReX_Smoother_MV.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/AMReX_Algebra.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/AMReX_AlgPartition.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/AMReX_AlgVector.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/AMReX_AlgVecUtil.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/AMReX_CSR.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/AMReX_SpMatrix.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/AMReX_SpMatUtil.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/AMReX_SpMV.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLMG_2D_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLPoisson_2D_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLALap_2D_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLCurlCurl.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLCurlCurl_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLEBNodeFDLaplacian.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLEBNodeFDLap_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLEBNodeFDLap_3D_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLNodeTensorLaplacian.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLNodeTensorLap_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLNodeTensorLap_3D_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLNodeABecLaplacian.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLNodeABecLap_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLNodeABecLap_3D_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLNodeLaplacian.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLNodeLap_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLNodeLap_3D_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLTensorOp.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLTensor_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/MLMG/AMReX_MLTensor_3D_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/OpenBC/AMReX_OpenBC.H"
    "/data/mfulghieri/amrex_project/amrex/Src/LinearSolvers/OpenBC/AMReX_OpenBC_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_Particles.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_ParticleContainer.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_SparseBins.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_ParGDB.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_Particle_mod_K.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_TracerParticles.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_NeighborParticles.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_NeighborParticlesI.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_NeighborList.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_Particle.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_ParticleInit.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_ParticleContainerI.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_ParIter.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_ParticleMPIUtil.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_ParticleUtil.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_StructOfArrays.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_ArrayOfStructs.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_ParticleTile.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_ParticleTileRT.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_MakeParticle.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_NeighborParticlesCPUImpl.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_NeighborParticlesGPUImpl.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_ParticleBufferMap.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_ParticleCommunication.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_ParticleInterpolators.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_ParticleReduce.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_ParticleMesh.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_ParticleLocator.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_ParticleIO.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_DenseBins.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_BinIterator.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_ParticleTransformation.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_WriteBinaryParticleData.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_ParticleContainerBase.H"
    "/data/mfulghieri/amrex_project/amrex/Src/Particle/AMReX_ParticleArray.H"
    )
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  if(EXISTS "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/lib/cmake/AMReX/AMReXTargets.cmake")
    file(DIFFERENT EXPORT_FILE_CHANGED FILES
         "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/lib/cmake/AMReX/AMReXTargets.cmake"
         "/data/mfulghieri/amrex_project/build_amrex/CMakeFiles/Export/lib/cmake/AMReX/AMReXTargets.cmake")
    if(EXPORT_FILE_CHANGED)
      file(GLOB OLD_CONFIG_FILES "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/lib/cmake/AMReX/AMReXTargets-*.cmake")
      if(OLD_CONFIG_FILES)
        message(STATUS "Old export file \"$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/lib/cmake/AMReX/AMReXTargets.cmake\" will be replaced.  Removing files [${OLD_CONFIG_FILES}].")
        file(REMOVE ${OLD_CONFIG_FILES})
      endif()
    endif()
  endif()
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/cmake/AMReX" TYPE FILE FILES "/data/mfulghieri/amrex_project/build_amrex/CMakeFiles/Export/lib/cmake/AMReX/AMReXTargets.cmake")
  if("${CMAKE_INSTALL_CONFIG_NAME}" MATCHES "^([Rr][Ee][Ll][Ee][Aa][Ss][Ee])$")
    file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/cmake/AMReX" TYPE FILE FILES "/data/mfulghieri/amrex_project/build_amrex/CMakeFiles/Export/lib/cmake/AMReX/AMReXTargets-release.cmake")
  endif()
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  
           file(TO_CMAKE_PATH "$ENV{DESTDIR}${CMAKE_INSTALL_PREFIX}/lib" ABS_INSTALL_LIB_DIR)
           set(symlink_name
               "${ABS_INSTALL_LIB_DIR}/libamrex.a")
           set(symlink_manifest_name
               "${CMAKE_INSTALL_PREFIX}/lib/libamrex.a")

           file(CREATE_LINK
                libamrex_3d.a
                "${symlink_name}"
                COPY_ON_ERROR SYMBOLIC)
           list(APPEND CMAKE_INSTALL_MANIFEST_FILES "${symlink_manifest_name}")
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/share/amrex" TYPE DIRECTORY FILES
    "/data/mfulghieri/amrex_project/amrex/Tools/C_scripts"
    "/data/mfulghieri/amrex_project/amrex/Tools/typechecker"
    USE_SOURCE_PERMISSIONS)
endif()

if("x${CMAKE_INSTALL_COMPONENT}x" STREQUAL "xUnspecifiedx" OR NOT CMAKE_INSTALL_COMPONENT)
  file(INSTALL DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/cmake/AMReX/AMReXCMakeModules" TYPE DIRECTORY FILES "/data/mfulghieri/amrex_project/amrex/Tools/CMake/" USE_SOURCE_PERMISSIONS)
endif()

if(CMAKE_INSTALL_COMPONENT)
  set(CMAKE_INSTALL_MANIFEST "install_manifest_${CMAKE_INSTALL_COMPONENT}.txt")
else()
  set(CMAKE_INSTALL_MANIFEST "install_manifest.txt")
endif()

string(REPLACE ";" "\n" CMAKE_INSTALL_MANIFEST_CONTENT
       "${CMAKE_INSTALL_MANIFEST_FILES}")
file(WRITE "/data/mfulghieri/amrex_project/build_amrex/${CMAKE_INSTALL_MANIFEST}"
     "${CMAKE_INSTALL_MANIFEST_CONTENT}")
