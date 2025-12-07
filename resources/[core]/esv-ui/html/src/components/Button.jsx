import React from 'react'
import './Button.css'

export default function Button({ children, onClick, variant = 'primary', ...props }) {
  const className = `esv-button esv-button-${variant}`
  
  return (
    <button className={className} onClick={onClick} {...props}>
      {children}
    </button>
  )
}


