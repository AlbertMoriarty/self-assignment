import CodeBlock from './CodeBlock.jsx'

export default function Block({ kind, content }) {
  if (kind === 'heading') return <h2>{content}</h2>
  if (kind === 'code') return <CodeBlock code={content} />
  return <p className="text">{content}</p>
}
