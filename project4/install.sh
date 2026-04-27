#!/usr/bin/env bash

set -e

# This is a bash script to install the necessary dependencies for cilksan and asan.
# CREDIT: https://piazza.com/class/mkvki2wzqh86i8/post/926

# These commands builds a singularity container from the ubuntu base image and opens a shell in that container.
module load apptainer/1.4.2
singularity build --sandbox 6106-image docker://ubuntu:noble
singularity shell --writable --fakeroot 6106-image

# Set Up 6.106 Software
# NOTE: The student software repo may change, essentially install clang
git clone git@github.com:6106-spring26/student_software.git
cd student_software
./install
authorize-telerun

# Fix Clang path
mkdir -p ~/bin  
ln -s $(which clang-6106) ~/bin/clang  
ln -s $(which clang++-6106) ~/bin/clang++ 
export PATH=~/bin:$PATH

# Add the below to your bashrc to make the clang path permanent
# module load apptainer/1.4.2 
# singularity shell --writable --fakeroot 6106-image