import React, { useState } from 'react'
import '../../[core]/esv-ui/html/src/App.css'

export default function App({ data }) {
  const [amount, setAmount] = useState('')
  const { balance = 0 } = data || {}

  const deposit = () => {
    if (amount) {
      fetch(`https://${GetParentResourceName()}/callback`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ action: 'bank:deposit', data: { amount: parseInt(amount) } })
      })
      setAmount('')
    }
  }

  const withdraw = () => {
    if (amount) {
      fetch(`https://${GetParentResourceName()}/callback`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ action: 'bank:withdraw', data: { amount: parseInt(amount) } })
      })
      setAmount('')
    }
  }

  return (
    <div className="esv-app">
      <div className="esv-container" style={{ width: '500px' }}>
        <h1 className="esv-text">Bank</h1>
        <div className="esv-card">
          <div className="esv-text">Kontostand: {balance}$</div>
        </div>
        <div style={{ marginTop: '20px' }}>
          <input
            className="esv-input"
            type="number"
            placeholder="Betrag"
            value={amount}
            onChange={(e) => setAmount(e.target.value)}
            style={{ width: '100%', marginBottom: '10px' }}
          />
          <div style={{ display: 'flex', gap: '10px' }}>
            <button className="esv-button" onClick={deposit} style={{ flex: 1 }}>
              Einzahlen
            </button>
            <button className="esv-button" onClick={withdraw} style={{ flex: 1 }}>
              Abheben
            </button>
          </div>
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


