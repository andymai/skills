<!-- expect: line 9: paragraph has 7 sentences -->
<!-- expect: line 11: paragraph has 8 sentences -->
<!-- expect: line 13: paragraph has 9 sentences -->
<!-- expect: line 15: paragraph has 7 sentences -->
<!-- expect: line 17: paragraph has 8 sentences -->
<!-- reject: words (max -->
# An address that ends a sentence, with a parenthesis, wide spaces, bold, or italics

The shop is on Main St.  The shop opens at nine. We buy bread. We buy milk. We buy tea. We go home. We eat.

The shop is on **Main** St. The shop opens at nine. The bank is on _Maple_ Dr. We buy bread. We buy milk. We buy tea. We go home. We eat.

We know the shop (it is on Main St. The shop opens at nine). We know the bank (Oak St. The bank opens at ten). We buy bread. We buy milk. We buy tea. We go home. We eat.

We moved last year. (Oak St. The shop is open.) We buy bread. We buy milk. We buy tea. We go home.

We moved last year. Oak St. The shop is open. The bus goes to St. Therese. We buy bread. We buy milk. We buy tea. We go home.
