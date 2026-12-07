# The supervisor (the program of the sandbox-vm process), and console-filter
# (./supervisor/console-filter), which filters the console of the VM. They use only the Go
# standard library, thus there is no vendor directory and no dependency hash.
{ lib, buildGoModule }:
buildGoModule {
  pname = "devenv-sandbox-vm-supervisor";
  version = "0";

  src = ./supervisor;
  vendorHash = null;

  # The tests that start programs in the sandbox of macOS (sandbox-exec) skip themselves
  # when the build cannot create a second sandbox. On macOS, Nix puts each build in a
  # sandbox, also with sandbox = false, thus these tests do not run here. `devenv test` in
  # this repo runs all the tests.
  #
  # Other tests listen on and connect to the loopback address. The sandbox of a Nix build
  # on macOS permits this only with this attribute.
  __darwinAllowLocalNetworking = true;

  meta = {
    description = "Creates and runs the VM of devenv-sandbox-vm";
    license = lib.licenses.asl20;
    mainProgram = "sandbox-vm";
  };
}
