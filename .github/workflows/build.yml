name: build
on: [push, workflow_dispatch]
jobs:
  dylib:
    runs-on: macos-latest
    steps:
      - uses: actions/checkout@v6
      - run: xcrun --sdk iphoneos clang -arch arm64 -dynamiclib -miphoneos-version-min=15.0 -framework Foundation -install_name @rpath/libHello.dylib hello.m -o libHello.dylib
      - uses: actions/upload-artifact@v6
        with:
          name: libHello
          path: libHello.dylib
