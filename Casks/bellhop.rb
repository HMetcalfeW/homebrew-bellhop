cask "bellhop" do
  version "0.1.0,1"
  sha256 "0ec70752291c1d638eb1f6c4be14e5d6a02057fc641ce09d1bb5ef0041299ab4"

  url "https://github.com/HMetcalfeW/bellhop/releases/download/v#{version.csv.first}/Bellhop-#{version.csv.first}-#{version.csv.second}.zip"
  name "Bellhop"
  desc "Home for coding agents in the MacBook notch"
  homepage "https://github.com/HMetcalfeW/bellhop"

  depends_on macos: :sonoma

  app "Bellhop.app"
end
