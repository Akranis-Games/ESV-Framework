import React from 'react'
import ReactDOM from 'react-dom/client'
import App from './App'
import '../../[core]/esv-ui/html/src/index.css'

const root = ReactDOM.createRoot(document.getElementById('root'))
let appData = { balance: 0 }

window.addEventListener('message', (event) => {
  const { action, name, data } = event.data
  if (action === 'open' && name === 'bank') {
    root.render(<App data={appData} />)
  } else if (action === 'update' && name === 'bank') {
    appData = { ...appData, ...data }
    root.render(<App data={appData} />)
  } else if (action === 'close') {
    root.render(null)
  }
})


