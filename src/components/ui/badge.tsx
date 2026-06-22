import * as React from "react";
import { cva, type VariantProps } from "class-variance-authority";
import { cn } from "@/lib/utils/cn";

const badgeVariants = cva(
  "inline-flex items-center rounded-md border px-2 py-0.5 text-xs font-medium transition-colors",
  {
    variants: {
      variant: {
        default: "border-transparent bg-[#D4A020] text-black",
        secondary: "border-transparent bg-white/5 text-[#E8E8EC]",
        destructive: "border-transparent bg-[#EF4444] text-white",
        success: "border-transparent bg-[#10B981] text-white",
        info: "border-transparent bg-[#3B82F6] text-white",
        purple: "border-transparent bg-[#8B5CF6] text-white",
        outline:
          "border-[rgba(255,255,255,0.06)] bg-transparent text-[#E8E8EC]",
      },
    },
    defaultVariants: {
      variant: "default",
    },
  },
);

export interface BadgeProps
  extends React.HTMLAttributes<HTMLDivElement>,
    VariantProps<typeof badgeVariants> {}

function Badge({ className, variant, ...props }: BadgeProps) {
  return (
    <div className={cn(badgeVariants({ variant }), className)} {...props} />
  );
}

export { Badge, badgeVariants };
