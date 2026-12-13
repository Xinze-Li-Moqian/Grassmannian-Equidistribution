'use client'

import { memo } from 'react'
import { ProjectDisplayControls } from './ProjectDisplayControls'
import type { GraphSettings } from './settings'

type ProjectGraphSettingsProps =
  | {
      readonly settings: GraphSettings
      readonly onChange: (patch: Partial<GraphSettings>) => void
    }
  | { readonly settings?: never; readonly onChange?: never }

/** The graph exposes only its three renderer-neutral presentation channels. */
export const ProjectGraphSettings = memo(function ProjectGraphSettings(props: ProjectGraphSettingsProps) {
  return <ProjectDisplayControls {...props} />
})
