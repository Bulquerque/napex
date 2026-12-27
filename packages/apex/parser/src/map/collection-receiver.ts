// Mapper: collection-receiver — `List.size()`, `Map.get(x)`: the org reads List and Map as the class a method is called on, the grammar only as the start of a type, so there they are read as names (cases compile/142, 145).

import { ApexLexer, type ApexParser } from '@apexdevtools/apex-parser';

export function nameCollectionReceivers(parser: ApexParser): void {
  const stream = parser.getTokenStream() as unknown as { fill(): void; tokens: { type: number; channel: number }[] };
  stream.fill();
  const tokens = stream.tokens.filter((t) => t.channel === 0);
  tokens.forEach((t, i) => {
    if ((t.type !== ApexLexer.LIST && t.type !== ApexLexer.MAP) || tokens[i - 1]?.type === ApexLexer.DOT) return;
    if (tokens[i + 1]?.type === ApexLexer.DOT && tokens[i + 3]?.type === ApexLexer.LPAREN) t.type = ApexLexer.Identifier;
  });
}
