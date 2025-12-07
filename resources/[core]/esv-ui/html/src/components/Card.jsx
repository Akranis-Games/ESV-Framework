import React from 'react'
import './Card.css'

export default function Card({ children, title, ...props }) {
  return (
    <div className="esv-card" {...props}>
      {title && <h3 className="esv-card-title">{title}</h3>}
      <div className="esv-card-content">
        {children}
      </div>
    </div>
  )
}


