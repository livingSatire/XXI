# Package_Spec_1.md

## XXI Package Description
A package in XXI is a .xxi file that provides var's and functions needed to build and install a package in a XXI or non-XXI system. It does not track depends. It does not provide a method to uninstall a package automatically. Both of those "features" require abstractions and assumptions that take away flexibility from the user while bloating up the source code, making it that much harder to fully understand your system. 

## XXI Package Variables
### Package_state
Package_state is to show what state a package is in. If a package is ready to be installed and somewhat well tested (not every edge case can be covered in testing.) A package's Package_state should be set to `Stable`. If it was stable and the version has been updated recently or a minor change has been added recently, a package is moved to `unstable`. This shows that it should work, but has been made `unstable`. If a package is not being actively developed, and has not been tested, it is marked `untested`. If a package is currently being developed, and will probably not work at all, it is marked `in_dev`. 
Package_state can be Stable, unstable, untested, in_dev

### xxi_build_file_type
The .xxi format is not set in stone, the xxi_build_file_type var allows us to check what format the .xxi is written in before using it so that we do not get errors when using it. 

## XXI Package Functions
`check_depends()`
The function's name is misleading. It simply checks if the commands that the .xxi file requires to run are installed on the system. 
`fetch_code()`
This function fetches the source code for the package. 
`build()`
When build is called, XXI uses `make` or a similar program to build and compile the package. 
`install()`
The install function installs the built XXI program into the XXI system.