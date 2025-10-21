import React from 'react'
import MDEditor from '@uiw/react-md-editor'

interface MarkdownEditorProps {
  value: string
  onChange: (value: string) => void
}

const MarkdownEditor: React.FC<MarkdownEditorProps> = ({ value, onChange }) => {
  return (
    <div className="h-[600px] border rounded-lg overflow-hidden">
      <MDEditor
        value={value}
        onChange={(val) => onChange(val || '')}
        height={600}
        preview="live"
        hideToolbar={false}
        visibleDragbar={false}
        data-color-mode="light"
      />
    </div>
  )
}

export default MarkdownEditor