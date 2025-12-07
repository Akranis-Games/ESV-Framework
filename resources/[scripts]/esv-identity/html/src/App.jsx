import React, { useState } from 'react'
import '../../[core]/esv-ui/html/src/App.css'

export default function App() {
  const [formData, setFormData] = useState({
    firstname: '',
    lastname: '',
    dateofbirth: '',
    sex: 'male',
    height: 180
  })

  const handleSubmit = () => {
    fetch(`https://${GetParentResourceName()}/callback`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ action: 'identity:create', data: formData })
    })
  }

  return (
    <div className="esv-app">
      <div className="esv-container" style={{ width: '500px' }}>
        <h1 className="esv-text">Charakter erstellen</h1>
        <div style={{ marginTop: '20px' }}>
          <input
            className="esv-input"
            type="text"
            placeholder="Vorname"
            value={formData.firstname}
            onChange={(e) => setFormData({ ...formData, firstname: e.target.value })}
            style={{ width: '100%', marginBottom: '10px' }}
          />
          <input
            className="esv-input"
            type="text"
            placeholder="Nachname"
            value={formData.lastname}
            onChange={(e) => setFormData({ ...formData, lastname: e.target.value })}
            style={{ width: '100%', marginBottom: '10px' }}
          />
          <input
            className="esv-input"
            type="date"
            placeholder="Geburtsdatum"
            value={formData.dateofbirth}
            onChange={(e) => setFormData({ ...formData, dateofbirth: e.target.value })}
            style={{ width: '100%', marginBottom: '10px' }}
          />
          <select
            className="esv-input"
            value={formData.sex}
            onChange={(e) => setFormData({ ...formData, sex: e.target.value })}
            style={{ width: '100%', marginBottom: '10px' }}
          >
            <option value="male">Männlich</option>
            <option value="female">Weiblich</option>
          </select>
        </div>
        <button className="esv-button" onClick={handleSubmit} style={{ marginTop: '20px', width: '100%' }}>
          Erstellen
        </button>
      </div>
    </div>
  )
}


