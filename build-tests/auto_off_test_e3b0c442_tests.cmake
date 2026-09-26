add_test([=[AutoOff.NotExpiredBeforeStart]=]  C:/Users/henri/Documents/Github/Gran-Ornament/build-tests/auto_off_test.exe [==[--gtest_filter=AutoOff.NotExpiredBeforeStart]==] --gtest_also_run_disabled_tests)
set_tests_properties([=[AutoOff.NotExpiredBeforeStart]=]
  PROPERTIES
    
    DEF_SOURCE_LINE [==[C:/Users/henri/Documents/Github/Gran-Ornament/firmware/tests/auto_off_test.cpp:6]==]
    WORKING_DIRECTORY [==[C:/Users/henri/Documents/Github/Gran-Ornament/build-tests]==]
    SKIP_REGULAR_EXPRESSION [==[\[  SKIPPED \]]==]
    
)
add_test([=[AutoOff.ExpiresExactlyAtFourHours]=]  C:/Users/henri/Documents/Github/Gran-Ornament/build-tests/auto_off_test.exe [==[--gtest_filter=AutoOff.ExpiresExactlyAtFourHours]==] --gtest_also_run_disabled_tests)
set_tests_properties([=[AutoOff.ExpiresExactlyAtFourHours]=]
  PROPERTIES
    
    DEF_SOURCE_LINE [==[C:/Users/henri/Documents/Github/Gran-Ornament/firmware/tests/auto_off_test.cpp:12]==]
    WORKING_DIRECTORY [==[C:/Users/henri/Documents/Github/Gran-Ornament/build-tests]==]
    SKIP_REGULAR_EXPRESSION [==[\[  SKIPPED \]]==]
    
)
add_test([=[AutoOff.SurvivesTickWraparound]=]  C:/Users/henri/Documents/Github/Gran-Ornament/build-tests/auto_off_test.exe [==[--gtest_filter=AutoOff.SurvivesTickWraparound]==] --gtest_also_run_disabled_tests)
set_tests_properties([=[AutoOff.SurvivesTickWraparound]=]
  PROPERTIES
    
    DEF_SOURCE_LINE [==[C:/Users/henri/Documents/Github/Gran-Ornament/firmware/tests/auto_off_test.cpp:19]==]
    WORKING_DIRECTORY [==[C:/Users/henri/Documents/Github/Gran-Ornament/build-tests]==]
    SKIP_REGULAR_EXPRESSION [==[\[  SKIPPED \]]==]
    
)
add_test([=[AutoOff.StopCancels]=]  C:/Users/henri/Documents/Github/Gran-Ornament/build-tests/auto_off_test.exe [==[--gtest_filter=AutoOff.StopCancels]==] --gtest_also_run_disabled_tests)
set_tests_properties([=[AutoOff.StopCancels]=]
  PROPERTIES
    
    DEF_SOURCE_LINE [==[C:/Users/henri/Documents/Github/Gran-Ornament/firmware/tests/auto_off_test.cpp:27]==]
    WORKING_DIRECTORY [==[C:/Users/henri/Documents/Github/Gran-Ornament/build-tests]==]
    SKIP_REGULAR_EXPRESSION [==[\[  SKIPPED \]]==]
    
)
set(auto_off_test_TESTS [==[AutoOff.NotExpiredBeforeStart]==] [==[AutoOff.ExpiresExactlyAtFourHours]==] [==[AutoOff.SurvivesTickWraparound]==] [==[AutoOff.StopCancels]==])
