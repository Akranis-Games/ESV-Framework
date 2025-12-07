import React, { useState } from 'react'
import '../../[core]/esv-ui/html/src/App.css'

export default function App({ shop }) {
  const [items] = useState(shop?.items || [])

  const buyItem = (itemName, count = 1) => {
    fetch(`https://${GetParentResourceName()}/callback`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ action: 'shops:buyItem', data: { shopName: shop.name, itemName, count } })
    })
  }

  return (
    <div className="esv-app">
      <div className="esv-container" style={{ width: '600px' }}>
        <h1 className="esv-text">{shop?.label || 'Shop'}</h1>
        <div style={{ marginTop: '20px' }}>
          {items.map((item, index) => (
            <div key={index} className="esv-card" style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
              <div>
                <div className="esv-text">{item.name}</div>
                <div className="esv-text-secondary">{item.price}$</div>
              </div>
              <button className="esv-button" onClick={() => buyItem(item.name, 1)}>
                Kaufen
              </button>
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


