import React from 'react'
import './Input.css'

export default function Input({ label, type = 'text', value, onChange, ...props }) {
  return (
    <div className="esv-input-group">
      {label && <label className="esv-label">{label}</label>}
      <input
        className="esv-input"
        type={type}
        value={value}
        onChange={onChange}
        {...props}
      />
    </div>
  )
}


