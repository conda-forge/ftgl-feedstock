:: CMAKE_POLICY_VERSION_MINIMUM: upstream asks for CMake 2.8, which CMake 4 rejects
cmake %CMAKE_ARGS% -GNinja ^
      -DCMAKE_INSTALL_PREFIX:PATH="%LIBRARY_PREFIX%" ^
      -DCMAKE_PREFIX_PATH:PATH="%LIBRARY_PREFIX%" ^
      -DCMAKE_BUILD_TYPE:STRING=Release ^
      -DCMAKE_POLICY_VERSION_MINIMUM=3.5 ^
      -DBUILD_SHARED_LIBS=ON ^
      -S . -B build
if errorlevel 1 exit 1

cmake --build build
if errorlevel 1 exit 1

cmake --install build
if errorlevel 1 exit 1
