ln -s /path/to/rattle third_party/rattle   # a checkout of anthropics/rattle, with build/rattle bootstrapped
bazel build //:bob                         # optimized, proofs skipped
bazel build //:bob_with_symbols            # with function names, for profilers
bazel build //:bob_proved                  # proves the kernel's contracts and the whole program safe