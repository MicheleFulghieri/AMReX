cmake_minimum_required(VERSION 3.22)
project(AMReXProject LANGUAGES CXX C)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(AMReX REQUIRED)   # look for the AMReX library on the system

add_executable(executable)     # prepare the target executable, initially empty
target_sources(executable PRIVATE main.cpp exercises/cic.cpp) # associates the files to the executable
target_link_libraries(executable PRIVATE AMReX::amrex) # link the AMReX linbrary to the executable

# save the executable in the dedicated the directory
set_target_properties(executable PROPERTIES RUNTIME_OUTPUT_DIRECTORY "${CMAKE_SOURCE_DIR}/bin")
