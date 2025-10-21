import React from 'react'
import { Loader2, Image as ImageIcon } from 'lucide-react'

interface ImageDisplayProps {
  pngUrl: string
  loading: boolean
}

const ImageDisplay: React.FC<ImageDisplayProps> = ({ pngUrl, loading }) => {
  if (loading) {
    return (
      <div className="h-[600px] border rounded-lg flex items-center justify-center bg-muted/20">
        <div className="text-center">
          <Loader2 className="w-8 h-8 animate-spin mx-auto mb-2 text-muted-foreground" />
          <p className="text-muted-foreground">Converting markdown to PNG...</p>
        </div>
      </div>
    )
  }

  if (!pngUrl) {
    return (
      <div className="h-[600px] border rounded-lg flex items-center justify-center bg-muted/20">
        <div className="text-center">
          <ImageIcon className="w-12 h-12 mx-auto mb-2 text-muted-foreground" />
          <p className="text-muted-foreground">PNG preview will appear here</p>
          <p className="text-sm text-muted-foreground mt-1">
            Write some markdown and click "Convert to PNG"
          </p>
        </div>
      </div>
    )
  }

  return (
    <div className="h-[600px] border rounded-lg overflow-auto bg-muted/20">
      <div className="p-4">
        <img
          src={pngUrl}
          alt="Markdown as PNG"
          className="max-w-full h-auto shadow-lg rounded"
          style={{ maxHeight: '550px' }}
        />
      </div>
    </div>
  )
}

export default ImageDisplay