# XXI: System Toolkit by livingSatire

### NOTE: XXI is in a pre-alpha state. Most of the project is unfinished or placeholders.

## About
XXI is a system toolkit to create and maintain Linux systems. It is NOT a distro, but a collection of tools to build and maintain your own Linux system. When finished, XXI will allow you to build a system from source code and a host system. XXI will also provide the toolset to maintain that system. XXI's package installer will also be able to install packages on some non-XXI systems.

## Why XXI:

Imagine a world where you install a distro. You get used to it, and you build all your tooling around it. One day, the distro is no longer maintained. We have seen distros come and go. XXI is meant to solve this. It has no requirement to rely on the distro maintainers, because XXI by its very nature is a toolset instead of a distro. It is you, simple tools, and source code. If one day, the project gets dropped, you or your company can pick up easily where XXI left off. It also has the benefit of being easily forkable for the same reasons. (If the author, livingSatire, goes nuts with power... ahem... Manjaro... cough...)  Part of the goal of being easy to maintain yourself is simple source code. The project tries to write all of its code in very simple POSIX shell scripts.

## Dependencies
### XXI dependencies
- POSIX shell
- Mostly* POSIX-compliant userspace utilities (BusyBox, Toybox, GNU Utils)
- A `tar` implementation
- util-linux
- (Full dependencies are not yet documented)

### Building/Installation Host system dependencies for Ubuntu
- A Turing-complete computer with Linux kernel support
- wget
- bc
- binutils
- bison
- dwarves
- flex
- gcc
- git
- gnupg2
- gzip
- libelf-dev
- libncurses5-dev
- libssl-dev
- make 
- openssl
- pahole
- perl-base
- rsync
- tar
- xz-utils
- autoconf
- gperf
- autopoint
- texinfo
- texi2html
- gettext
- gawk
- bzip2
- libtool

Todo
- [x] Build package compilation and installation system
- [ ] Have .xxi files choose where to install (Needed for installation, and useful for other tasks like chroot installs)
- [ ] Write system installation guide
- [ ] Write XXI system setup script (XXI user setup, package system setup, etc)
- [X] Document .xxi package file
- [ ] Write .xxi files for needed apps
- [ ] Write Linux kernel management toolset
- Many more

## Star History

<a href="https://www.star-history.com/?repos=livingsatire%2Fxxi&type=date&legend=top-left">
 <picture>
   <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/chart?repos=livingsatire/xxi&type=date&theme=dark&legend=top-left" />
   <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/chart?repos=livingsatire/xxi&type=date&legend=top-left" />
   <img alt="Star History Chart" src="https://api.star-history.com/chart?repos=livingsatire/xxi&type=date&legend=top-left" />
 </picture>
</a>
