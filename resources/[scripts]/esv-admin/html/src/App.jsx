import React from 'react'
import '../../[core]/esv-ui/html/src/App.css'

export default function App({ data }) {
  const { players = [] } = data || {}

  const kickPlayer = (targetId) => {
    fetch(`https://${GetParentResourceName()}/callback`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ action: 'admin:kickPlayer', data: { targetId, reason: 'Gekickt' } })
    })
  }

  return (
    <div className="esv-app">
      <div className="esv-container" style={{ width: '700px', maxHeight: '600px', overflow: 'auto' }}>
        <h1 className="esv-text">Admin Panel</h1>
        <div style={{ marginTop: '20px' }}>
          {players.map((player, index) => (
            <div key={index} className="esv-card" style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
              <div>
                <div className="esv-text">{player.name}</div>
                <div className="esv-text-secondary">ID: {player.source}</div>
              </div>
              <button className="esv-button" onClick={() => kickPlayer(player.source)}>
                Kicken
              </button>
            </div>
          ))}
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


