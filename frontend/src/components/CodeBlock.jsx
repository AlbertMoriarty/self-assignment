import { useState } from 'react'

export default function CodeBlock({ code }) {
  const [copied, setCopied] = useState(false)

  async function copy() {
    await navigator.clipboard.writeText(code)
    setCopied(true)
    setTimeout(() => setCopied(false), 1500)
  }

  return (
    <div className="code">
      <button type="button" onClick={copy}>{copied ? 'Хуулсан' : 'Хуулах'}</button>
      <pre><code>{code}</code></pre>
    </div>
  )
}
