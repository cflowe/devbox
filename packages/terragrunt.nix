{
  terragrunt,
  fetchFromGitHub,
  lib,
  commit,
  srcHash,
  vendorHash,
  binary_suffix,
  version,
}:

terragrunt.overrideAttrs (_oldAttrs: {
  inherit version vendorHash;

  src = fetchFromGitHub {
    owner = "gruntwork-io";
    repo = "terragrunt";
    rev = commit;
    hash = srcHash;
  };

  ldflags = builtins.filter
      (flag: !(lib.hasPrefix "-X github.com/gruntwork-io/terragrunt/internal/version" flag))
      (_oldAttrs.ldflags or [])
    ++ [
      "-X github.com/gruntwork-io/terragrunt/internal/version.Version=${version}"
    ];

  postInstall = (_oldAttrs.postInstall or "") + ''
    mv $out/bin/terragrunt $out/bin/terragrunt-${binary_suffix}
  '';

  versionCheckProgram = "${placeholder "out"}/bin/terragrunt-${binary_suffix}";

  meta = _oldAttrs.meta // {
    mainProgram = "terragrunt-${binary_suffix}";
  };
})
