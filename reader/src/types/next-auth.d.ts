// The one field this site adds to a session: the GitHub handle.
//
// `name` and `email` are what someone chose to display; `login` is what
// addresses them on GitHub and what a repository's permissions are checked
// against. Every question the site will eventually ask — may you publish this,
// may you update it, is this entry yours — is asked about the handle.
import 'next-auth'
import 'next-auth/jwt'

declare module 'next-auth' {
  interface Session {
    user: {
      login?: string
      name?: string | null
      email?: string | null
      image?: string | null
    }
  }

  interface Profile {
    login?: string
  }
}

declare module 'next-auth/jwt' {
  interface JWT {
    login?: string
    /**
     * The provider's access token, for asking GitHub what access this person
     * has to a repository they are submitting. Deliberately NOT on the
     * session: the browser never needs it, and a token that reaches the client
     * is a token in every page's JavaScript.
     */
    access?: string
  }
}
