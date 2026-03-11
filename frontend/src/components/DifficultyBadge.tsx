import type { Difficulty } from "@/lib/types";
import clsx from "clsx";

const styles: Record<Difficulty, string> = {
  EASY: "badge-easy",
  MEDIUM: "badge-medium",
  HARD: "badge-hard",
  EXPERT: "badge-expert",
};

export default function DifficultyBadge({ difficulty }: { difficulty: Difficulty }) {
  return <span className={clsx("badge", styles[difficulty])}>{difficulty}</span>;
}
