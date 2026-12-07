class Shapemason < Formula
  desc "Bring vector art and mesh files into parametric CAD"
  homepage "https://shapemason.com/"

  # Prebuilt archives: the repository is private, so there is no source to build.
  if OS.mac?
    url "https://downloads.shapemason.com/0.139.0/shapemason-0.139.0-universal-apple-darwin.tar.gz"
    sha256 "fad5e3a200aa6a8adca50435a8a41fb82c03373bfff73f866a341359071e5e22"
  elsif Hardware::CPU.arm?
    url "https://downloads.shapemason.com/0.139.0/shapemason-0.139.0-aarch64-unknown-linux-gnu.tar.gz"
    sha256 "7b72832b91b6574e0bad0bd954b9f16ed6d34cf13df7a6c44fdae750efaa8ba7"
  else
    url "https://downloads.shapemason.com/0.139.0/shapemason-0.139.0-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "de81bcc6e06041771893c7245bd680735ba2312dfe31ba157ac36b92885617da"
  end

  def install
    bin.install "shapemason"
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
  end
end
