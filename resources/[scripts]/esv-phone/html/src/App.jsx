import React, { useState } from 'react'
import '../../[core]/esv-ui/html/src/App.css'

export default function App({ data }) {
  const [activeApp, setActiveApp] = useState('home')
  const { contacts = [], messages = [] } = data || {}

  return (
    <div className="esv-app">
      <div className="esv-container" style={{ width: '400px', height: '700px' }}>
        <h1 className="esv-text">Handy</h1>
        <div style={{ marginTop: '20px' }}>
          <button className="esv-button" onClick={() => setActiveApp('contacts')} style={{ width: '100%', marginBottom: '10px' }}>
            Kontakte
          </button>
          <button className="esv-button" onClick={() => setActiveApp('messages')} style={{ width: '100%', marginBottom: '10px' }}>
            Nachrichten
          </button>
          <button className="esv-button" onClick={() => setActiveApp('calls')} style={{ width: '100%', marginBottom: '10px' }}>
            Anrufe
          </button>
        </div>
        <button className="esv-button" onClick={() => {
          fetch(`https://${GetParentResourceName()}/close`, { method: 'POST' })
        }} style={{ marginTop: '20px', width: '100%' }}>
          Schließen
        </button>
      </div>
    </div>
  )
}


