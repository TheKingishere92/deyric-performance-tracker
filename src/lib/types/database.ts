// ============================================================================
// Deyric Performance Tracker — Database Types
// All money stored as integer cents. All timestamps as ISO strings (TIMESTAMPTZ).
// ============================================================================

export type UserRole = "admin" | "setter" | "closer";
export type UserActiveStatus = "active" | "idle" | "break" | "offline";
export type PerformanceTier =
  | "elite"
  | "solid"
  | "underperforming"
  | "on_notice"
  | "unranked";
export type Market = "us" | "uk";
export type TargetMarket = "us_east" | "us_central" | "us_west" | "uk";

export interface User {
  id: string;
  email: string;
  full_name: string | null;
  hire_date: string | null;
  payment_method: string | null;
  payment_account: string | null;
  first_10_bonus_paid: boolean;
  first_10_deadline: string | null;
  country: string | null;
  timezone: string | null;
  phone: string | null;
  user_status: string | null;
  role: UserRole;
  closer_id: string | null;
  shift_id: string | null;
  last_heartbeat: string | null;
  last_active: string | null;
  clock_in_at: string | null;
  status: UserActiveStatus;
  performance_score: number;
  performance_tier: PerformanceTier;
  setter_rank: number | null;
  closer_rank: number | null;
  daily_lead_quota: number;
  cal_com_event_url: string | null;
  created_at: string;
  updated_at: string;
}

export interface Shift {
  id: string;
  name: string;
  target_market: TargetMarket;
  market_timezone: string;
  start_time: string; // HH:MM:SS
  end_time: string; // HH:MM:SS
  active_days: number[]; // 0–6, Sunday=0
  leads_per_setter: number;
  created_at: string;
  updated_at: string;
}

export type PerformanceEventType =
  | "appointment_booked"
  | "appointment_attended"
  | "appointment_unqualified"
  | "appointment_no_show"
  | "appointment_rescheduled"
  | "appointment_cancelled"
  | "close_signed"
  | "payment_collected"
  | "refund_processed"
  | "strike_issued"
  | "bonus_earned"
  | "prospect_dialed"
  | "prospect_no_answer"
  | "prospect_voicemail"
  | "prospect_callback"
  | "prospect_not_interested"
  | "prospect_wrong_number"
  | "prospect_dnc"
  | "lead_booked"
  | "lead_expired"
  | "clock_in"
  | "clock_out"
  | "heartbeat"
  | "status_change";

export interface PerformanceEvent {
  id: string;
  event_type: PerformanceEventType;
  setter_id: string | null;
  closer_id: string | null;
  service_id: string | null;
  booking_id: string | null;
  prospect_id: string | null;
  lead_id: string | null;
  amount_cents: number | null;
  meta: Record<string, unknown>;
  occurred_at: string;
}

export type ProspectPoolStatus =
  | "fresh"
  | "assigned"
  | "dialed"
  | "callback"
  | "booked"
  | "exhausted"
  | "dead"
  | "dnc";

export interface Prospect {
  id: string;
  business_name: string;
  phone: string;
  email: string | null;
  address: string | null;
  city: string | null;
  state: string | null;
  country: string | null;
  category: string | null;
  website: string | null;
  rating: number | null;
  reviews_count: number | null;
  market: Market;
  pool_status: ProspectPoolStatus;
  total_attempts: number;
  max_attempts: number;
  last_dialed_at: string | null;
  last_dialed_by: string | null;
  callback_date: string | null;
  callback_setter_id: string | null;
  qualifying_answers: Record<string, unknown> | null;
  import_batch_id: string | null;
  imported_at: string;
  created_at: string;
  updated_at: string;
}

export type ProspectDisposition =
  | "pending"
  | "no_answer"
  | "voicemail"
  | "callback"
  | "not_interested"
  | "wrong_number"
  | "dnc"
  | "booked";

export interface ProspectAssignment {
  id: string;
  prospect_id: string;
  setter_id: string;
  assigned_date: string; // DATE
  disposition: ProspectDisposition;
  dialed_at: string | null;
  notes: string | null;
  callback_date: string | null;
  created_at: string;
  updated_at: string;
}

export interface DailyStat {
  id: string;
  user_id: string;
  date: string; // DATE
  leads_assigned: number;
  leads_dialed: number;
  leads_untouched: number;
  calls_made: number;
  no_answers: number;
  voicemails: number;
  wrong_numbers: number;
  callbacks_set: number;
  leads_booked: number;
  qualified_shows: number;
  leads_received: number;
  leads_closed: number;
  leads_lost: number;
  leads_no_show: number;
  leads_unqualified: number;
  clock_in_at: string | null;
  clock_out_at: string | null;
  total_active_minutes: number;
  scheduled_minutes: number;
  late_minutes: number;
  calls_per_hour: number;
  booking_rate: number;
  close_rate: number;
  dial_through_rate: number;
  lead_quality_rate: number;
  attendance_pct: number;
  earnings_cents: number;
  created_at: string;
  updated_at: string;
}

export type LeadStatus =
  | "new"
  | "in_progress"
  | "closed_won"
  | "closed_lost"
  | "no_show"
  | "unqualified";

export interface Lead {
  id: string;
  prospect_id: string | null;
  prospect_name: string;
  prospect_company: string | null;
  prospect_phone: string | null;
  prospect_email: string | null;
  market: Market;
  setter_id: string;
  closer_id: string | null;
  cal_com_booking_uid: string | null;
  status: LeadStatus;
  qualified: boolean | null;
  qualification_notes: string | null;
  closer_notes: string | null;
  deal_value_cents: number | null;
  booked_at: string;
  received_at: string | null;
  worked_at: string | null;
  dispositioned_at: string | null;
  qualified_at: string | null;
  unqualified_deadline: string | null;
  expires_at: string | null;
  created_at: string;
  updated_at: string;
}

export type PayoutStatus =
  | "pending_approval"
  | "approved"
  | "paid"
  | "disputed"
  | "cancelled";

export interface Payout {
  id: string;
  user_id: string;
  period_start: string; // DATE
  period_end: string; // DATE
  base_amount_cents: number;
  bonus_amount_cents: number;
  commission_amount_cents: number;
  deductions_cents: number;
  total_cents: number;
  status: PayoutStatus;
  payment_method: string | null;
  payment_reference: string | null;
  approved_by: string | null;
  approved_at: string | null;
  paid_at: string | null;
  breakdown: Record<string, unknown> | null;
  created_at: string;
}

export interface Strike {
  id: string;
  user_id: string;
  reason: string;
  booking_id: string | null;
  lead_id: string | null;
  issued_by: string;
  notes: string | null;
  deduction_cents: number;
  occurred_at: string;
}

export type QAReviewStatus =
  | "pending"
  | "approved"
  | "flagged_fraud"
  | "flagged_low_quality";

export interface QAReview {
  id: string;
  booking_id: string | null;
  lead_id: string | null;
  setter_id: string;
  reviewer_id: string | null;
  status: QAReviewStatus;
  notes: string | null;
  call_recording_url: string | null;
  created_at: string;
  reviewed_at: string | null;
}

export type BlacklistReason = "dnc_request" | "wrong_number" | "legal" | "manual";

export interface Blacklist {
  id: string;
  phone: string;
  reason: BlacklistReason;
  reported_by: string | null;
  created_at: string;
}

export interface ImportBatch {
  id: string;
  filename: string;
  market: Market;
  total_rows: number;
  imported: number;
  duplicates_skipped: number;
  blacklisted_skipped: number;
  invalid_skipped: number;
  imported_by: string;
  created_at: string;
}

export type NotificationType =
  | "lead_booked"
  | "lead_closed_won"
  | "lead_closed_lost"
  | "lead_no_show"
  | "lead_unqualified"
  | "lead_expiring"
  | "lead_escalated"
  | "shift_reminder"
  | "performance_update"
  | "new_daily_list"
  | "callback_due"
  | "payout_ready"
  | "payout_approved"
  | "payout_paid"
  | "strike_warning"
  | "strike_issued"
  | "status_terminated"
  | "bonus_earned"
  | "first_10_progress"
  | "qa_flagged";

export interface Notification {
  id: string;
  recipient_id: string;
  type: NotificationType;
  title: string;
  body: string | null;
  lead_id: string | null;
  read: boolean;
  created_at: string;
}

export interface PoolHealthSnapshot {
  id: string;
  date: string; // DATE
  market: Market;
  total_fresh: number;
  total_callback: number;
  total_assigned: number;
  total_exhausted: number;
  total_dead: number;
  total_dnc: number;
  total_booked: number;
  daily_burn_rate: number;
  days_remaining: number;
  created_at: string;
}

// ============================================================================
// Supabase Database type (for createClient generic)
// ============================================================================
export interface Database {
  public: {
    Tables: {
      users: { Row: User; Insert: Partial<User>; Update: Partial<User> };
      shifts: { Row: Shift; Insert: Partial<Shift>; Update: Partial<Shift> };
      performance_events: {
        Row: PerformanceEvent;
        Insert: Partial<PerformanceEvent>;
        Update: Partial<PerformanceEvent>;
      };
      prospects: {
        Row: Prospect;
        Insert: Partial<Prospect>;
        Update: Partial<Prospect>;
      };
      prospect_assignments: {
        Row: ProspectAssignment;
        Insert: Partial<ProspectAssignment>;
        Update: Partial<ProspectAssignment>;
      };
      daily_stats: {
        Row: DailyStat;
        Insert: Partial<DailyStat>;
        Update: Partial<DailyStat>;
      };
      leads: { Row: Lead; Insert: Partial<Lead>; Update: Partial<Lead> };
      payouts: { Row: Payout; Insert: Partial<Payout>; Update: Partial<Payout> };
      strikes: { Row: Strike; Insert: Partial<Strike>; Update: Partial<Strike> };
      qa_reviews: {
        Row: QAReview;
        Insert: Partial<QAReview>;
        Update: Partial<QAReview>;
      };
      blacklist: {
        Row: Blacklist;
        Insert: Partial<Blacklist>;
        Update: Partial<Blacklist>;
      };
      import_batches: {
        Row: ImportBatch;
        Insert: Partial<ImportBatch>;
        Update: Partial<ImportBatch>;
      };
      notifications: {
        Row: Notification;
        Insert: Partial<Notification>;
        Update: Partial<Notification>;
      };
      pool_health_snapshots: {
        Row: PoolHealthSnapshot;
        Insert: Partial<PoolHealthSnapshot>;
        Update: Partial<PoolHealthSnapshot>;
      };
    };
  };
}
