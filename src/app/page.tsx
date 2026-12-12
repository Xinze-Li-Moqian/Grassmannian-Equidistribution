import { redirect } from 'next/navigation'

// This folder holds one network: the root opens it.
export default function Home() {
  redirect('/network/grassmannian-equidistribution')
}
