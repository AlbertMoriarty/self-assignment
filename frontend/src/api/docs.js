// All data access goes through this file.
// Now: reads the JSON exported from PostgreSQL.
// Later: replace the body with a fetch() to the backend, e.g.
//   return fetch('/api/chapters/').then((res) => res.json())
import chapters from '../data/docs.json'

export async function getChapters() {
  return chapters
}
