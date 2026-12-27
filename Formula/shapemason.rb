class Shapemason < Formula
  desc "Bring vector art and mesh files into parametric CAD"
  homepage "https://shapemason.com/"

  # Prebuilt archives: the repository is private, so there is no source to build.
  if OS.mac?
    url "https://downloads.shapemason.com/cli/0.140.0/shapemason-0.140.0-universal-apple-darwin.tar.gz"
    sha256 "33f05031e999bfff0baf0572dc4f148e6b0c758bc8887f680bd7a5fd7964e8a2"
  elsif Hardware::CPU.arm?
    url "https://downloads.shapemason.com/cli/0.140.0/shapemason-0.140.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "456e863d40827528fa9882bee7cbb8c0cce07f05ce021d4a8f78c0fa4c655da8"
  else
    url "https://downloads.shapemason.com/cli/0.140.0/shapemason-0.140.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "f8bd3f9284045c4acf31ecfce2297095c312b887b11e72fc9ed3a1caa4074899"
  end

  def install
    bin.install "shapemason"
    # Printer plugins: programs of their own, looked for beside shapemason.
    bin.install Dir["shapemason-plugin-*"]
    prefix.install "plugin-licenses"
    # Homebrew's own runs of the CLI send no telemetry.
    with_env(SHAPEMASON_TELEMETRY: "0") do
      generate_completions_from_executable(bin/"shapemason", "completions")
    end
  end

  def caveats
    <<~EOS
      Shape Mason sends anonymous usage telemetry. To turn it off:
        shapemason telemetry off
    EOS
  end

  test do
    ENV["SHAPEMASON_TELEMETRY"] = "0"
    assert_match version.to_s, shell_output("#{bin}/shapemason --version")
    (testpath/"square.svg").write <<~SVG
      <svg xmlns="http://www.w3.org/2000/svg" width="10" height="10">
        <rect width="10" height="10"/>
      </svg>
    SVG
    system bin/"shapemason", "sketch", "square.svg", "--output", "square.dxf"
    assert_path_exists testpath/"square.dxf"
    assert_match "AGPL", shell_output("#{bin}/shapemason plugins")
  end
end
