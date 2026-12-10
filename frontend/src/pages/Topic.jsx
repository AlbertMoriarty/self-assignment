import { useEffect } from 'react'
import { Link, useParams } from 'react-router-dom'
import Block from '../components/Block.jsx'

export default function Topic({ chapters }) {
  const { slug } = useParams()
  const topics = chapters.flatMap((c) => c.topics)
  const index = topics.findIndex((t) => t.slug === slug)

  useEffect(() => window.scrollTo(0, 0), [slug])

  if (index === -1) return <p>Сэдэв олдсонгүй.</p>

  const topic = topics[index]
  const prev = topics[index - 1]
  const next = topics[index + 1]

  return (
    <article>
      <h1>{topic.title}</h1>
      {topic.blocks.map((block, i) => (
        <Block key={`${slug}-${i}`} {...block} />
      ))}
      <div className="pager">
        {prev && <Link to={`/topic/${prev.slug}`}>← {prev.title}</Link>}
        {next && <Link to={`/topic/${next.slug}`} className="next">{next.title} →</Link>}
      </div>
    </article>
  )
}
