import { useState } from 'react'
import { Field } from '@astryxdesign/core/Field'

export default function FormField({
  id,
  label,
  error,
  hint,
  required = false,
  as: Tag = 'input',
  type,
  name,
  value,
  onChange,
  className = '',
  disabled = false,
  readOnly = false,
  ...inputProps
}) {
  const [showPassword, setShowPassword] = useState(false)
  const isPassword = Tag === 'input' && type === 'password'
  const resolvedType = isPassword ? (showPassword ? 'text' : 'password') : type

  const status = error ? { type: 'error', message: error } : undefined

  return (
    <Field
      inputID={id}
      label={label}
      isRequired={required}
      description={hint}
      isDisabled={disabled}
      status={status}
      statusVariant="detached"
      className={`ktg-field ${className}`}
    >
      {isPassword ? (
        <div className="ktg-input-wrap">
          <input
            id={id}
            name={name}
            type={resolvedType}
            value={value}
            onChange={onChange}
            disabled={disabled}
            readOnly={readOnly}
            aria-invalid={Boolean(error)}
            {...inputProps}
          />
          <button
            type="button"
            className="ktg-pw-toggle"
            aria-label={showPassword ? 'Hide password' : 'Show password'}
            onClick={() => setShowPassword((prev) => !prev)}
          >
            <i className={`bi ${showPassword ? 'bi-eye-slash' : 'bi-eye'}`} aria-hidden="true" />
          </button>
        </div>
      ) : (
        <Tag
          id={id}
          name={name}
          type={type}
          value={value}
          onChange={onChange}
          disabled={disabled}
          readOnly={readOnly}
          aria-invalid={Boolean(error)}
          {...inputProps}
        />
      )}
    </Field>
  )
}
