import React from 'react'
import ReactDOM from 'react-dom/client'
import App from './App'
import '../../[core]/esv-ui/html/src/index.css'

const root = ReactDOM.createRoot(document.getElementById('root'))

window.addEventListener('message', (event) => {
  const { action, name, data } = event.data
  if (action === 'open' && name === 'shop') {
    root.render(<App shop={data.shop} />)
  } else if (action === 'close') {
    root.render(null)
  }
})


