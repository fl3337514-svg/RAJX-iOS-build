steps:
  - name: Checkout
    uses: actions/checkout@v4

  - name: Build Library
    run: swift build -c release

  - name: Find Library
    run: |
      mkdir -p dist
      find .build -name "libRajDylib.dylib" -exec cp {} dist/ \;

  - name: Upload Library
    uses: actions/upload-artifact@v4
    with:
      name: RajDylib
      path: dist/
