import { RECEIPTS_BUCKET } from './fees'
import { today } from './format'
import { supabase } from './supabase'

/** Downloads a JSON file (personal data export for the data subject). */
export function downloadJson(filename: string, data: unknown) {
  const blob = new Blob([JSON.stringify(data, null, 2)], { type: 'application/json' })
  const url = URL.createObjectURL(blob)
  const link = document.createElement('a')
  link.href = url
  link.download = filename
  document.body.appendChild(link)
  link.click()
  link.remove()
  URL.revokeObjectURL(url)
}

export async function exportPersonalData(kind: 'member' | 'contact', id: string, number: number) {
  const { data, error } =
    kind === 'member'
      ? await supabase.rpc('export_member_data', { p_member_id: id })
      : await supabase.rpc('export_contact_data', { p_contact_id: id })
  if (error) throw error
  downloadJson(`${kind}-${number}-personal-data-${today()}.json`, data)
}

/** Erases (anonymises) a member or deletes a contact, and removes the member's receipts from storage. */
export async function erasePersonalData(kind: 'member' | 'contact', id: string, requestId?: string) {
  if (kind === 'member') {
    const { data, error } = await supabase.rpc('erase_member', { p_member_id: id, p_request_id: requestId ?? null })
    if (error) throw error
    const receipts = (data as string[] | null) ?? []
    if (receipts.length) await supabase.storage.from(RECEIPTS_BUCKET).remove(receipts)
  } else {
    const { error } = await supabase.rpc('erase_contact', { p_contact_id: id, p_request_id: requestId ?? null })
    if (error) throw error
  }
}
