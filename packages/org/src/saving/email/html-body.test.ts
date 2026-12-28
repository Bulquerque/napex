import { describe, expect, it } from 'vitest';
import { textOfHtml } from './html-body.ts';

describe('textOfHtml', () => {
  it('leaves unread the text of HTML forms no recording shows', () => {
    for (const html of ['<table><tr><td>a</td></tr></table>', '<p style="color: red">a</p>', 'a<br />b', '<!-- c -->a', 'a\tb', '&copy; a', '<p>a</p>\n  \n<p>b</p>']) {
      expect(textOfHtml(html), html).toHaveProperty('unread');
    }
  });
});
