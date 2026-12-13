'use client'

import {
  CLUSTER_CATALOG,
  COLOR_CATALOG,
  SIZE_CATALOG,
  type ClusterOptionId,
  type ColorOptionId,
  type SizeOptionId,
} from '@clok/astrolabe/catalog'
import { useGraphSettings, type GraphSettings } from './settings'

interface ControlledDisplayControlsProps {
  readonly settings: GraphSettings
  readonly onChange: (patch: Partial<GraphSettings>) => void
}

type ProjectDisplayControlsProps =
  | ControlledDisplayControlsProps
  | { readonly settings?: never; readonly onChange?: never }

const ATTRIBUTE_OPTIONS = [
  {
    label: 'Category',
    description: 'Use each declaration category.',
    color: 'sort',
    cluster: 'sort',
  },
  {
    label: 'Louvain communities',
    description: 'Use one deterministic Louvain partition for color and layout.',
    color: 'community',
    cluster: 'louvain',
  },
] as const

const QUANTITATIVE_OPTIONS = SIZE_CATALOG
  .filter((option) => !['uniform', 'importance'].includes(option.id))
  .map((option) => ({
    label: option.label,
    description: option.description,
    color: option.id as ColorOptionId,
    cluster: option.id as ClusterOptionId,
  }))

const SIZE_OPTIONS = [
  ...SIZE_CATALOG.filter((option) => option.id !== 'uniform'),
  SIZE_CATALOG.find((option) => option.id === 'uniform')!,
] satisfies readonly (typeof SIZE_CATALOG)[number][]

const IMPORTANCE_COLOR_OPTION = COLOR_CATALOG.find((option) => option.id === 'importance')!
const IMPORTANCE_CLUSTER_OPTION = CLUSTER_CATALOG.find((option) => option.id === 'importance')!

const COLOR_CLUSTER_OPTIONS = [
  ...ATTRIBUTE_OPTIONS,
  ...QUANTITATIVE_OPTIONS,
] satisfies readonly {
  label: string
  description: string
  color: ColorOptionId
  cluster: ClusterOptionId
}[]

const COLOR_OPTIONS = [
  IMPORTANCE_COLOR_OPTION,
  ...COLOR_CLUSTER_OPTIONS.map((option) => ({
    id: option.color,
    label: option.label,
    description: option.description,
  })),
] satisfies readonly { id: ColorOptionId; label: string; description: string }[]

const CLUSTER_OPTIONS = [
  IMPORTANCE_CLUSTER_OPTION,
  ...COLOR_CLUSTER_OPTIONS.map((option) => ({
    id: option.cluster,
    label: option.label,
    description: option.description,
  })),
] satisfies readonly { id: ClusterOptionId; label: string; description: string }[]

/** Compact controls for the only three choices that change graph semantics. */
export function ProjectDisplayControls(props: ProjectDisplayControlsProps) {
  if (props.settings && props.onChange) {
    return <DisplayControls settings={props.settings} onChange={props.onChange} />
  }
  return <StoredDisplayControls />
}

function StoredDisplayControls() {
  const settings = useGraphSettings()
  return <DisplayControls settings={settings} onChange={settings.update} />
}

function DisplayControls({ settings, onChange }: ControlledDisplayControlsProps) {
  const {
    sizeBy,
    colorBy,
    cluster,
    sizeSpread,
    colorBalance,
    colorSeparation,
  } = settings

  return (
    <section aria-label="Visual encodings" className="space-y-3 text-xs">
      <OptionGroup
        label="Size"
        options={SIZE_OPTIONS}
        value={sizeBy}
        onChange={(value) => onChange({ sizeBy: value as SizeOptionId })}
      />
      <OptionGroup
        label="Color"
        options={COLOR_OPTIONS}
        value={colorBy}
        onChange={(value) => onChange({ colorBy: value as ColorOptionId })}
      />
      <OptionGroup
        label="Cluster"
        options={CLUSTER_OPTIONS}
        value={cluster}
        onChange={(value) => onChange({ cluster: value as ClusterOptionId })}
      />
      <div className="space-y-2 border-t border-[var(--border-subtle)] pt-3">
        <TuningControl
          label="Size spread"
          value={sizeSpread}
          onChange={(value) => onChange({ sizeSpread: value })}
        />
        <TuningControl
          label="Color balance"
          value={colorBalance}
          onChange={(value) => onChange({ colorBalance: value })}
        />
        <TuningControl
          label="Color separation"
          value={colorSeparation}
          onChange={(value) => onChange({ colorSeparation: value })}
        />
      </div>
    </section>
  )
}

function TuningControl({
  label,
  value,
  onChange,
}: {
  label: string
  value: number
  onChange: (value: number) => void
}) {
  return (
    <label className="block">
      <span className="mb-1 flex items-center justify-between gap-3 text-[11px] text-[var(--text-tertiary)]">
        <span>{label}</span>
        <output className="font-mono tabular-nums">{value}</output>
      </span>
      <input
        type="range"
        min={0}
        max={100}
        value={value}
        aria-label={label}
        onChange={(event) => onChange(Number(event.currentTarget.value))}
        className="block h-4 w-full cursor-pointer accent-[var(--accent-primary)]"
      />
    </label>
  )
}

function OptionGroup({
  label,
  options,
  value,
  onChange,
}: {
  label: string
  options: readonly { readonly id: string; readonly label: string; readonly description: string }[]
  value: string
  onChange: (value: string) => void
}) {
  return (
    <div>
      <div className="mb-1 text-[11px] text-[var(--text-tertiary)]">{label}</div>
      <div role="radiogroup" aria-label={label} className="flex flex-wrap gap-1">
        {options.map((option) => {
          const selected = option.id === value
          return (
            <button
              key={option.id}
              type="button"
              role="radio"
              aria-checked={selected}
              title={option.description}
              onClick={() => {
                if (!selected) onChange(option.id)
              }}
              className={`min-h-7 rounded px-2 py-1 text-[11px] leading-4 transition-colors
                focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-[var(--focus-ring)] ${selected
                  ? 'bg-[var(--surface-selected)] text-[var(--text-primary)]'
                  : 'text-[var(--text-tertiary)] hover:bg-[var(--surface-hover)] hover:text-[var(--text-secondary)]'}`}
            >
              {option.label}
            </button>
          )
        })}
      </div>
    </div>
  )
}
