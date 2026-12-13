/** @type {import('next').NextConfig} */
// CloK-Website's configuration, less what belongs to the site alone (the Astrolabe viewer's rewrite, the site's old redirects).
const nextConfig = {
  outputFileTracingRoot: __dirname,
  distDir: process.env.NEXT_DIST_DIR || '.next',
  images: { unoptimized: true },
  // The compiled network is read at request time.
  outputFileTracingIncludes: { '/*': ['./.compiled/**/*'] },
  webpack: (config, { dev }) => {
    if (dev) config.watchOptions = { ...config.watchOptions, ignored: /node_modules/, poll: 1000, aggregateTimeout: 300 }
    return config
  },
}

module.exports = nextConfig
