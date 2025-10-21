import { useState } from 'react'
import MarkdownEditor from './components/MarkdownEditor'
import ImageDisplay from './components/ImageDisplay'
import { Button } from './components/ui/button'
import { Download, RefreshCw } from 'lucide-react'

function App() {
  const [markdown, setMarkdown] = useState(`# Welcome to MD2PNG

## Features
- **Real-time** markdown editing
- **Syntax highlighting**
- **PNG export**
- **Mobile responsive**

### Code Example
\`\`\`javascript
const hello = "world";
console.log(hello);
\`\`\`

### Lists
1. First item
2. Second item
3. Third item

> **Tip:** Start editing to see the magic!`)

  const [pngUrl, setPngUrl] = useState<string>('')
  const [loading, setLoading] = useState(false)

  const handleConvert = async () => {
    setLoading(true)
    try {
      const response = await fetch(`${import.meta.env.VITE_API_URL}/api/convert`, {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({ markdown }),
      })

      if (response.ok) {
        const blob = await response.blob()
        const url = URL.createObjectURL(blob)
        // Revoke previous URL to avoid memory leaks
        if (pngUrl) {
          URL.revokeObjectURL(pngUrl)
        }
        setPngUrl(url)
      } else {
        console.error('Conversion failed with status:', response.status)
      }
    } catch (error) {
      console.error('Error converting markdown:', error)
    } finally {
      setLoading(false)
    }
  }

  const handleDownload = () => {
    if (pngUrl) {
      const a = document.createElement('a')
      a.href = pngUrl
      a.download = 'markdown.png'
      document.body.appendChild(a)
      a.click()
      document.body.removeChild(a)
    }
  }

  return (
    <div className="min-h-screen bg-background">
      <header className="border-b">
        <div className="container mx-auto px-4 py-4">
          <div className="flex items-center justify-between">
            <h1 className="text-2xl font-bold">MD2PNG Converter</h1>
            <div className="flex gap-2">
              <Button
                onClick={handleConvert}
                disabled={loading || !markdown.trim()}
                className="flex items-center gap-2"
              >
                {loading ? (
                  <>
                    <RefreshCw className="w-4 h-4 animate-spin" />
                    Converting...
                  </>
                ) : (
                  'Convert to PNG'
                )}
              </Button>
              {pngUrl && (
                <Button
                  onClick={handleDownload}
                  variant="outline"
                  className="flex items-center gap-2"
                >
                  <Download className="w-4 h-4" />
                  Download
                </Button>
              )}
            </div>
          </div>
        </div>
      </header>

      <main className="container mx-auto px-4 py-6">
        <div className="grid lg:grid-cols-2 gap-6">
          <div className="space-y-4">
            <h2 className="text-lg font-semibold">Markdown Editor</h2>
            <MarkdownEditor
              value={markdown}
              onChange={setMarkdown}
            />
          </div>

          <div className="space-y-4">
            <h2 className="text-lg font-semibold">PNG Preview</h2>
            <ImageDisplay pngUrl={pngUrl} loading={loading} />
          </div>
        </div>
      </main>
    </div>
  )
}

export default App
