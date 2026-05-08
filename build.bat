# RUN THIS IN VS2017 DEVELOPER COMMAND PROMPT!!!!
# You can remove `-DWITH_CRT_DLL=ON` if you want something that will just run as is on XP without needing VC++ 2019 installed, but it will be a little larger, but only by a few hundred kilobytes.
set CFLAGS=-D_WIN32_WINNT=0x0501 -O2 -Ob2ity- -GS- -GFAT -Qpar -Qfast_transcendentals
set CPPFLAGS=-D_WIN32_WINNT=0x0501 -O2 -Ob2ity- -GS- -GFAT -Qpar -Qfast_transcendentals
set CXXFLAGS=-D_WIN32_WINNT=0x0501 -O2 -Ob2ity- -GS- -GFAT -Qpar -Qfast_transcendentals
set LDFLAGS=/SUBSYSTEM:CONSOLE,5.1 /opt:REF,ICF
cmake -G Ninja -S . -B build -DENABLE_SHARED=OFF -DENABLE_STATIC=ON -DCMAKE_BUILD_TYPE=Release -DWITH_CRT_DLL=ON
cmake --build build --config Release --parallel
