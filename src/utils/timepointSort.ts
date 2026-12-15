export const getTimepointValueInMinutes = (timepoint: string): number => {
  const normalizedTimepoint = timepoint.trim().toUpperCase();
  if (normalizedTimepoint === 'T0') return 0;
  if (normalizedTimepoint === 'T IMMEDIAT') return 0.5;
  if (normalizedTimepoint === 'T IMM') return 0.75;

  // Negative day timepoints (T-3, T-20): before baseline, keep day order
  const negativeDayMatch = normalizedTimepoint.match(/^T-(\d+)$/);
  if (negativeDayMatch) {
    return -parseInt(negativeDayMatch[1]) * 24 * 60 - 0.5;
  }

  // Remove the 'T' prefix and work with uppercase for consistency
  const value = normalizedTimepoint.substring(1);

  // Check for minutes (MIN or M)
  if (value.endsWith('MIN')) {
    return parseInt(value);
  }
  if (value.match(/^\d+M$/)) {
    return parseInt(value);
  }

  // Check for hours (H)
  if (value.endsWith('H')) {
    return parseInt(value) * 60;
  }

  // Otherwise, it's days - convert to minutes
  const num = parseInt(value);
  return num * 24 * 60;
};

export const sortTimepoints = (timepoints: string[]): string[] =>
  [...timepoints].sort(
    (a, b) => getTimepointValueInMinutes(a) - getTimepointValueInMinutes(b)
  );
