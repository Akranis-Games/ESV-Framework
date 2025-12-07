import React from 'react'
import '../../[core]/esv-ui/html/src/App.css'

export default function App({ data }) {
  const saveOutfit = () => {
    fetch(`https://${GetParentResourceName()}/callback`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ action: 'clothing:save', data: { outfit: {} } })
    })
  }

  return (
    <div className="esv-app">
      <div className="esv-container" style={{ width: '500px' }}>
        <h1 className="esv-text">Kleidung</h1>
        <div className="esv-card">
          <p className="esv-text-secondary">Kleidungs-Editor</p>
        </div>
        <button className="esv-button" onClick={saveOutfit} style={{ marginTop: '20px', width: '100%' }}>
          Outfit speichern
        </button>
        <button className="esv-button" onClick={() => {
          fetch(`https://${GetParentResourceName()}/close`, { method: 'POST' })
        }} style={{ marginTop: '10px', width: '100%' }}>
          Schließen
        </button>
      </div>
    </div>
  )
}


