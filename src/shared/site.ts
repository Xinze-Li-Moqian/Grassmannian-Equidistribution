const mission = 'CloK is a research community studying the structure and evolution of mathematical knowledge as AI writes more of it than anyone can read.'

/** Public identity shared by the website and its GitHub submission services. */
export const SITE = {
  name: 'CloK',
  fullName: 'Closure of Knowledge',
  mission,
  /** The homepage's one line under the name; `mission` stays the full statement, for descriptions. */
  tagline: 'Mathematics is growing faster than anyone can read.',
  description: mission,
  url: 'https://www.clok.tech/',
  huggingFaceUrl: 'https://huggingface.co/CloK-Lab',
  researchEmail: 'clok.research@gmail.com',
  repository: {
    owner: 'CloK-Lab',
    name: 'CloK-Website',
  },
} as const
