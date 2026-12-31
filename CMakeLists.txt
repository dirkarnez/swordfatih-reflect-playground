cmake_minimum_required(VERSION 3.18)

# set(CMAKE_FIND_DEBUG_MODE TRUE)
# set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

project("swordfatih-reflect-playground") # ${PROJECT_NAME}

find_package(reflect REQUIRED)

if(reflect_FOUND)
    message(STATUS "YES")
else()
    message(STATUS "NO")
endif()


add_executable("${PROJECT_NAME}"
    "src/main.cpp"
)


target_link_libraries("${PROJECT_NAME}" reflect::reflect)
target_link_options("${PROJECT_NAME}" PRIVATE "-static")
