class PagesController < ApplicationController
  PUBLICATIONS = [
    { name: "DoAyni", url: "https://doayni.com",
      about: "Reports on civic and economic data: Census numbers, the Fed's Beige Book, startups per person. Plain analysis of what the data says." },
    { name: "Oluwadi", url: "https://oluwadi.com",
      about: "A public directory of companies, investors and universities across regions, with writing on who funds what." },
    { name: "Osparna", url: "https://osparna.com",
      about: "A decision-intelligence platform for venture and private equity investors. It maps companies, investors and deals so diligence starts from facts." },
    { name: "Parallex", url: "https://parallexllc.com",
      about: "A small AI, ML and data consultancy, started in 2009. Technical advisory for family offices." },
    { name: "Parallex Prints", url: "https://parallexprints.com",
      about: "A custom 3D printing shop." }
  ].freeze

  def home
    @posts = Post.published.limit(3)
    @publications = PUBLICATIONS
  end

  def about; end

  def publications
    @publications = PUBLICATIONS
  end
end
