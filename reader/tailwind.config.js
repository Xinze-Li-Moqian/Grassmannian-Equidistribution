/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    "./src/**/*.{js,ts,jsx,tsx,mdx}",
  ],
  theme: {
    extend: {
      // One set of stacks, owned by src/site/typography.css.
      fontFamily: {
        display: ['var(--font-display)'],
        sans: ['var(--font-ui)'],
        serif: ['var(--font-reading)'],
        mono: ['var(--font-code)'],
      },
    },
  },
  plugins: [],
};
