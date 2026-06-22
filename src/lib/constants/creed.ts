export const CREED = [
  "WE EXIST TO INCREASE HUMAN CAPABILITY.",
  "IF IT DOESN'T INCREASE HUMANS WE DON'T BUILD IT.",
  "WE PIONEER WHAT WORKS NEXT — NOT WHAT'S POPULAR NOW.",
  "IF WE CAUSE IT, WE OWN IT.",
  "EXECUTION MATTERS MORE THAN TALK.",
];

export const TIER_MESSAGES = {
  elite: "Execution matters more than talk. You proved it.",
  solid: "You're increasing human capability. Keep building.",
  underperforming: "We pioneer what works next. Time to step up.",
  on_notice: "If we cause it, we own it. Own your numbers.",
  unranked: "Your journey starts now.",
} as const;

export type TierMessageKey = keyof typeof TIER_MESSAGES;
