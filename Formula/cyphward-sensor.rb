class CyphwardSensor < Formula
  desc "Cyphward internal network and Active Directory exposure sensor"
  homepage "https://cyphward.com/network-scanner"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/Yoosuph/cyphward/releases/download/sensor-v0.2.0/cyphward-sensor-darwin-arm64", using: :nounzip
      sha256 "bf78b4f05263b2774a81b27a998dbf847166a7c786718e6d2f274de0a1df95b8"
    end
    on_intel do
      url "https://github.com/Yoosuph/cyphward/releases/download/sensor-v0.2.0/cyphward-sensor-darwin-amd64", using: :nounzip
      sha256 "f6e9dc41e2b9d36de11f3e1be661c11c5f96b37817bcdb97ee59180e77128f64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Yoosuph/cyphward/releases/download/sensor-v0.2.0/cyphward-sensor-linux-arm64", using: :nounzip
      sha256 "3ff668ee77b67808b852317f9963825ee2e8973e156163748ce57124c69baff1"
    end
    on_intel do
      url "https://github.com/Yoosuph/cyphward/releases/download/sensor-v0.2.0/cyphward-sensor-linux-amd64", using: :nounzip
      sha256 "1feff4ced3711add5a2423f903938d067122450267773f7cbef04530521eaadb"
    end
  end

  def install
    if OS.mac?
      bin.install (Hardware::CPU.arm? ? "cyphward-sensor-darwin-arm64" : "cyphward-sensor-darwin-amd64") => "cyphward-sensor"
    else
      bin.install (Hardware::CPU.arm? ? "cyphward-sensor-linux-arm64" : "cyphward-sensor-linux-amd64") => "cyphward-sensor"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cyphward-sensor version")
  end
end
