import { useState } from 'react'
import { NavLink } from 'react-router-dom'

function matches(topic, query) {
  const text = [topic.title, ...topic.blocks.map((b) => b.content)].join('\n')
  return text.toLowerCase().includes(query.toLowerCase())
}

export default function Sidebar({ chapters }) {
  const [query, setQuery] = useState('')
  const filtered = chapters
    .map((c) => ({ ...c, topics: c.topics.filter((t) => matches(t, query)) }))
    .filter((c) => c.topics.length > 0)

  return (
    <nav className="sidebar">
      <input
        type="search"
        className="search"
        placeholder="Хайх... (жишээ нь: split)"
        aria-label="Хайх"
        value={query}
        onChange={(e) => setQuery(e.target.value)}
      />
      {filtered.length === 0 && <p className="empty">Илэрц олдсонгүй.</p>}
      {filtered.map((chapter) => (
        <section key={chapter.title}>
          <h2>{chapter.title}</h2>
          <ul>
            {chapter.topics.map((topic) => (
              <li key={topic.slug}>
                <NavLink to={`/topic/${topic.slug}`}>{topic.title}</NavLink>
              </li>
            ))}
          </ul>
        </section>
      ))}
    </nav>
  )
}
