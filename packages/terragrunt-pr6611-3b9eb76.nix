{
  terragrunt,
  fetchFromGitHub,
  lib,
}:

let
  commit  = "3b9eb76958599ea4fd12a73679c23d6d073e9eec";
  version_suffix = "pr6611-${builtins.substring 0 7 commit}";
  version = "git-${version_suffix}";
in

terragrunt.overrideAttrs (_oldAttrs: {
  inherit version;

  src = fetchFromGitHub {
    owner = "gruntwork-io";
    repo = "terragrunt";
    rev = commit;
    hash = "sha256-YwNE7C4lp34xgYyAkVpM2+ERn/XZW07fb0NI0KTEyC4=";
  };

  vendorHash = "sha256-H6NF/V0wzPSusq606+BvORYxJFdMSFGoD8bl++WdoFM=";

  ldflags = builtins.filter
      (flag: !(lib.hasPrefix "-X github.com/gruntwork-io/terragrunt/internal/version" flag))
      (_oldAttrs.ldflags or [])
    ++ [
      "-X github.com/gruntwork-io/terragrunt/internal/version.Version=${version}"
    ];

  postInstall = (_oldAttrs.postInstall or "") + ''
    mv $out/bin/terragrunt $out/bin/terragrunt-${version_suffix}
  '';

  versionCheckProgram = "${placeholder "out"}/bin/terragrunt-${version_suffix}";

  meta = _oldAttrs.meta // {
    mainProgram = "terragrunt-${version_suffix}";
  };
})
