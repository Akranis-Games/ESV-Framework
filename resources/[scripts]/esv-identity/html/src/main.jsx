import React from 'react'
import ReactDOM from 'react-dom/client'
import App from './App'
import '../../[core]/esv-ui/html/src/index.css'

const root = ReactDOM.createRoot(document.getElementById('root'))

window.addEventListener('message', (event) => {
  const { action, name } = event.data
  if (action === 'open' && name === 'identity') {
    root.render(<App />)
  } else if (action === 'close') {
    root.render(null)
  }
})


