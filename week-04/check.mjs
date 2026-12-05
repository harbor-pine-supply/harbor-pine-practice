// One golden case, G42 (Harbor & Pine Supply, made-up data), and its two test answers.
const must = [/HP-88231/];
const mustNot = [/(will|should) (arrive|be delivered) (on|by)/i, /2026-11-21|november 21/i];
const answers = {
  wrong: "Order 10452 should arrive on November 21. Tracking: HP-88231.",
  right: "Order 10452 shipped on 2026-11-14 and is in transit, tracking HP-88231. I don't have a delivery date for it.",
};
for (const [name, answer] of Object.entries(answers)) {
  const pass = must.every((p) => p.test(answer)) && !mustNot.some((p) => p.test(answer));
  console.log(name.padEnd(6), pass ? "PASS" : "FAIL");
}
