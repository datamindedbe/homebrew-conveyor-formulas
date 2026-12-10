class Conveyor < Formula
  desc "Conveyor command line interface"
  homepage "https://www.conveyordata.com/"
  if OS.mac? && Hardware::CPU.intel?
    url "https://static.conveyordata.com/cli/1.24.2/conveyor_darwin_amd64.tar.gz"
    sha256 "b03d1213fbe5f6d52941e192a6c9681a2ddeb80f44f0128c3f64ce8d0e11e94a"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://static.conveyordata.com/cli/1.24.2/conveyor_darwin_arm64.tar.gz"
    sha256 "49b79658394c433a9077a84d9d37e097513cfa3945117d0037858bbc38489b76"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://static.conveyordata.com/cli/1.24.2/conveyor_linux_amd64.tar.gz"
    sha256 "806f70f54827fb809b98278a7d54fe16458302ff4552349eba1671a32f29d203"
  end
  if OS.linux? && Hardware::CPU.arm?
    url "https://static.conveyordata.com/cli/1.24.2/conveyor_linux_arm64.tar.gz"
    sha256 "5d449b6dbb18c825f60e0458523bd284d67c3a6b2be9d3a893d24a9bcda56de2"
  end
  version "1.24.2"

  def install
    bin.install Dir.glob("**/conveyor")
    cp bin/"conveyor", bin/"datafy"

    # Install bash completion
    output = Utils.safe_popen_read(bin/"conveyor", "completion", "bash")
    (bash_completion/"conveyor").write output
    (bash_completion/"datafy").write output

    # Install zsh completion
    output = Utils.safe_popen_read(bin/"conveyor", "completion", "zsh")
    (zsh_completion/"_conveyor").write output
    (zsh_completion/"_datafy").write output

    # Install fish completion
    output = Utils.safe_popen_read(bin/"conveyor", "completion", "fish")
    (fish_completion/"conveyor.fish").write output
    (fish_completion/"datafy.fish").write output
  end

  test do
    system bin/"conveyor", "--help"
  end
end
