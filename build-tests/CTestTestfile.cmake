# CMake generated Testfile for 
# Source directory: C:/Users/henri/Documents/Github/Gran-Ornament/firmware/tests
# Build directory: C:/Users/henri/Documents/Github/Gran-Ornament/build-tests
# 
# This file includes the relevant testing commands required for 
# testing this directory and lists subdirectories to be tested as well.
include("C:/Users/henri/Documents/Github/Gran-Ornament/build-tests/auto_off_test_e3b0c442_include.cmake")
add_test("blink" "C:/Users/henri/Documents/Github/Gran-Ornament/build-tests/test_blink.exe")
set_tests_properties("blink" PROPERTIES  _BACKTRACE_TRIPLES "C:/Users/henri/Documents/Github/Gran-Ornament/firmware/tests/CMakeLists.txt;23;add_test;C:/Users/henri/Documents/Github/Gran-Ornament/firmware/tests/CMakeLists.txt;0;")
subdirs("_deps/googletest-build")
