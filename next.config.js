/** @type {import('next').NextConfig} */
const nextConfig = {
  outputFileTracingRoot: __dirname,
  // a second build can run beside the dev server: NEXT_DIST_DIR=.next-check npm run build
  distDir: process.env.NEXT_DIST_DIR || '.next',
  // the compiled network is read at request time
  outputFileTracingIncludes: { '/*': ['./.compiled/**/*'] },
}

module.exports = nextConfig
