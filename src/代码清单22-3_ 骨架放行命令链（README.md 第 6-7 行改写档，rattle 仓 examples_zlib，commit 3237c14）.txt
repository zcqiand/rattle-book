bazel build //examples/zlib:programs --define=variant=lean-zip
echo hello | bazel-bin/examples/zlib/compress/compress | bazel-bin/examples/zlib/decompress/decompress