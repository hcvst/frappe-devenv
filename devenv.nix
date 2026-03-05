{ pkgs, lib, config, inputs, ... }:

{
  # https://devenv.sh/basics/
  # env.GREET = "devenv";

  # https://devenv.sh/packages/
  packages = [ 
    pkgs.git 
    pkgs.gh
    pkgs.libmysqlclient
    pkgs.pkg-config
    pkgs.wkhtmltopdf
  ];

  # https://devenv.sh/languages/
  # languages.rust.enable = true;
  languages.python.enable = true;
  languages.python.version = "3.14";
  languages.python.uv.enable = true;
  languages.python.venv.enable = true;
  languages.javascript.enable = true;
  languages.javascript.package = pkgs.nodejs-slim_24;
  languages.javascript.yarn.enable = true;

  # https://devenv.sh/processes/
  # processes.dev.exec = "${lib.getExe pkgs.watchexec} -n -- ls -la";

  # https://devenv.sh/services/
  # services.postgres.enable = true;
  services.redis.enable = true;
  services.mysql.enable = true;
  services.mysql.package = pkgs.mariadb_118;

  # https://devenv.sh/scripts/
  # scripts.hello.exec = ''
  #   echo hello from $GREET
  # '';

  # https://devenv.sh/basics/
  enterShell = ''
    uv pip install frappe-bench
    echo
    echo "🌟 Frappe Development Environment"
    echo "   bench $(bench --version)"
    echo 
    echo "   devenv up -d to launch Redis and MariaDB"
    echo 
  '';

  # https://devenv.sh/tasks/
  # tasks = {
  #   "myproj:setup".exec = "mytool build";
  #   "devenv:enterShell".after = [ "myproj:setup" ];
  # };

  # https://devenv.sh/tests/
  enterTest = ''
    echo "Running tests"
    git --version | grep --color=auto "${pkgs.git.version}"
  '';

  # https://devenv.sh/git-hooks/
  # git-hooks.hooks.shellcheck.enable = true;

  # See full reference at https://devenv.sh/reference/options/
}
