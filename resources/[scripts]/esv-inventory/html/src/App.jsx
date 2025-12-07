import React from 'react'
import '../core/esv-ui/html/src/App.css'

export default function App({ data }) {
  const { inventory = [], weight = 0, maxWeight = 10000 } = data || {}

  const useItem = (itemName) => {
    fetch(`https://${GetParentResourceName()}/callback`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ action: 'inventory:useItem', data: { itemName } })
    })
  }

  return (
    <div className="esv-app">
      <div className="esv-container" style={{ width: '800px', maxHeight: '600px', overflow: 'auto' }}>
        <h1 className="esv-text">Inventar</h1>
        <p className="esv-text-secondary">
          Gewicht: {weight}g / {maxWeight}g
        </p>
        <div style={{ display: 'grid', gridTemplateColumns: 'repeat(5, 1fr)', gap: '10px', marginTop: '20px' }}>
          {inventory.map((item, index) => (
            <div key={index} className="esv-card" style={{ cursor: 'pointer' }} onClick={() => useItem(item.name)}>
              <div className="esv-text">{item.label || item.name}</div>
              <div className="esv-text-secondary">x{item.count}</div>
            </div>
          ))}
        </div>
        <button className="esv-button" onClick={() => {
          fetch(`https://${GetParentResourceName()}/close`, { method: 'POST' })
        }}>
          Schließen
        </button>
      </div>
    </div>
  )
}


