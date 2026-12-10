import { useEffect, useState } from 'react'
import { Route, Routes } from 'react-router-dom'
import { getChapters } from './api/docs.js'
import Header from './components/Header.jsx'
import Sidebar from './components/Sidebar.jsx'
import Home from './pages/Home.jsx'
import Topic from './pages/Topic.jsx'

export default function App() {
  const [chapters, setChapters] = useState(null)
  const [error, setError] = useState(false)

  useEffect(() => {
    getChapters().then(setChapters).catch(() => setError(true))
  }, [])

  if (error) return <p className="status">Мэдээлэл ачаалж чадсангүй.</p>
  if (!chapters) return <p className="status">Ачаалж байна...</p>

  return (
    <>
      <Header />
      <div className="layout">
        <Sidebar chapters={chapters} />
        <main className="main">
          <Routes>
            <Route path="/" element={<Home chapters={chapters} />} />
            <Route path="/topic/:slug" element={<Topic chapters={chapters} />} />
            <Route path="*" element={<p>Хуудас олдсонгүй.</p>} />
          </Routes>
        </main>
      </div>
    </>
  )
}
