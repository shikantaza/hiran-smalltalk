# About

Hiran Smalltalk is an attempt at building a Smalltalk system by repurposing the [pLisp](https://github.com/shikantaza/pLisp/) infrastructure. Most of the features expected in a Smalltalk system have been built, except for the class library, which is a work-in-progress.

# Features

* Transcript, Workspace, System Browser
* Debugger that supports the various language features related to exceptions
* Object Inspector
* Loading and saving images
* Syntax highlighting and autocomplete
* File Browser
* Top-level variables
* Hierarchical package/namespace system

The documentation is sparse at this point. The target platform is x86_64 Linux for the first version.

# Prerequisites

* Flex
* Bison
* autoconf
* libtool
* libgc-dev
* libncurses-dev
* [LLVM/Clang](https://github.com/llvm/llvm-project/releases/download/llvmorg-11.0.0/clang+llvm-11.0.0-x86_64-linux-gnu-ubuntu-20.04.tar.xz)
* gcc
* g++
* libgtk-3-dev
* libgtksourceview-3.0-dev
* libffi-dev
* libzip-dev
    
# Build Instructions

Navigate to the directory where the project has been cloned and run these commands:

1. sh ./autogen.sh
2. ./configure LLVMDIR=<clang 11.0 directory>
3. make
4. sudo make install

This will create an executable called 'hiran' in /usr/local/bin.

There is also a deb file in the 'downloads/linux' folder that can be used for the installation (*note: this has not been tested yet as my development machine runs Manjaro*).
