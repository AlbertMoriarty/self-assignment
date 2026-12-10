import { Link } from 'react-router-dom'

export default function Home({ chapters }) {
  return (
    <article>
      <h1>Python хэлийг монголоор сур</h1>
      <p>Сэдвээ сонгоод жишээ кодтой нь уншаарай.</p>
      {chapters.map((chapter) => (
        <section key={chapter.title}>
          <h2>{chapter.title}</h2>
          <div className="cards">
            {chapter.topics.map((topic) => (
              <Link key={topic.slug} to={`/topic/${topic.slug}`} className="card">
                {topic.title}
              </Link>
            ))}
          </div>
        </section>
      ))}
    </article>
  )
}
