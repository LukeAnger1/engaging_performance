# Background

This repo is to share tools for faster testing for 6.1060 performance engineering

Currently the telerun servers are quite slow especially when close to deadlines

It doesnt help that not all architectures support intrensics causing more traffic on the telerun servers

It also doesnt help when there are time limits and file size limits for testing things like memory leaks and race conditions

To fix this, we have bash scripts to make testing on engaging ([here](https://engaging-ood.mit.edu/pun/sys/dashboard)) which has a compatible architecture

# Setup

The setup is outlined in this piazza post [here](https://piazza.com/class/mkvki2wzqh86i8/post/926). All credit to them on how to setup the environment. Their containerized setup is below

Engaging and Singularity Containers
The primary difficulty with running the 6.106 student software installation on the Engaging Cluster is that regular users do not have sudo access and hence can not run the install.sh script. To circumvent this issue, we can use singularity container which provide a layer of virtualization, allowing us to install necessary packages.

General Steps
1. Set Up Engaging
Access the engaging cluster through one of the methods described in their documentation. Configure git, and then clone student-software.

2. Start a Singularity Container
In a directory you prefer on engaging, run these commands

```
$ module load apptainer/1.4.2 

$ singularity build --sandbox 6106-image docker://ubuntu:noble 

$ singularity shell --writable --fakeroot 6106-image
```

These commands builds a singularity container from the ubuntu base image and opens a shell in that container.

3. Set Up 6.106 Software
Now we can run the student software install script and set up telerun:

```
$ cd student_software
$ ./install
$ authorize-telerun
```

4. Fix Clang pathing
In my setup, the Makefile in student\_software detected the wrong clang to use. We can fix this by running the following commands in student_software:

```
mkdir -p ~/bin  
ln -s $(which clang-6106) ~/bin/clang  
ln -s $(which clang++-6106) ~/bin/clang++ 
export PATH=~/bin:$PATH
```

5. Install needed dependencies for other things

```
apt-get update
apt-get install -y --no-install-recommends \
    openjdk-17-jre \
    openjdk-17-jdk \
    python3 \
    python3-dev \
    python3-pip \
    python3-setuptools \
    python3-wheel \
    tcl
```

To simplify container opening everytime you SSH into, you can modify the ~/.bashrc file with

```
module load apptainer/1.4.2 
singularity shell --writable --fakeroot 6106-image
```

# Hardware

With this setup you can run code with the static linking library to perform ASAN and CILKSAN checks

Some useful commands to run outside of this container for extra hardware resources are

```
salloc --gres=gpu:1 -N 1 -n 1 -p mit\_normal\_gpu --time=1:00:00
```

To request a GPU

```
srun --partition=mit_normal --cpus-per-task=16 --mem=32G --time=02:00:00 --pty bash
```

To request more cores

# Compiling

Depending on your setup you may want to compile locally and then run your binaries on engaging

This is what was performed for [project2](https://github.com/LukeAnger1/engaging_performance/tree/main/project2)

You can also compile on engaging (although this is significantly slower than my local compiling)
