cmake_minimum_required(VERSION 3.22)
project(AMReXProject LANGUAGES CXX C)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(AMReX REQUIRED)   # look for the AMReX library on the system

add_executable(executable main.cpp exercises/coord.cpp)  # generate the executable executable from the main

target_link_libraries(executable PRIVATE AMReX::amrex) # paste the AMReX linbrary to the executable