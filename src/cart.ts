export interface LineItem {
  sku: string;
  price: number; // in cents
  qty: number;
}

export function subtotal(items: LineItem[]): number {
  return items.reduce((sum, item) => sum + item.price * item.qty, 0);
}

export function applyDiscount(total: number, percent: number): number {
  return Math.round(total - (total * percent) / 100);
}
// TODO: support coupon codes
