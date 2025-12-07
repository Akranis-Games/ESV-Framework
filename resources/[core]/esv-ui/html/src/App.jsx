import React, { useState, useEffect } from 'react'
import './App.css'

function App() {
  const [uiState, setUiState] = useState({
    open: false,
    name: null,
    data: {}
  })

  useEffect(() => {
    // Listen for NUI messages
    window.addEventListener('message', (event) => {
      const { action, name, data } = event.data

      if (action === 'open') {
        setUiState({
          open: true,
          name: name,
          data: data || {}
        })
      } else if (action === 'close') {
        setUiState({
          open: false,
          name: null,
          data: {}
        })
      } else if (action === 'update') {
        setUiState(prev => ({
          ...prev,
          data: { ...prev.data, ...data }
        }))
      }
    })

    // Listen for ESC key
    const handleKeyDown = (event) => {
      if (event.key === 'Escape' && uiState.open) {
        closeUI()
      }
    }

    window.addEventListener('keydown', handleKeyDown)

    return () => {
      window.removeEventListener('keydown', handleKeyDown)
    }
  }, [uiState.open])

  const closeUI = () => {
    fetch(`https://${GetParentResourceName()}/close`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json'
      },
      body: JSON.stringify({
        name: uiState.name
      })
    })
    setUiState({
      open: false,
      name: null,
      data: {}
    })
  }

  const sendCallback = (action, data) => {
    fetch(`https://${GetParentResourceName()}/callback`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json'
      },
      body: JSON.stringify({
        action: action,
        data: data
      })
    })
  }

  if (!uiState.open) {
    return null
  }

  return (
    <div className="esv-app">
      <div className="esv-container">
        <h1 className="esv-text">ESV UI Framework</h1>
        <p className="esv-text-secondary">UI Name: {uiState.name}</p>
        <button className="esv-button" onClick={closeUI}>
          Schließen
        </button>
      </div>
    </div>
  )
}

export default App


