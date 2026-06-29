package com.taobao.weex.p023el.parse;

import com.taobao.weex.WXEnvironment;
import com.taobao.weex.utils.WXLogUtils;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public class Parser {
    private String code;
    private int position = 0;
    private ArrayStack<Token> stacks = new ArrayStack<>();
    private ArrayStack<Symbol> operators = new ArrayStack<>();

    public Parser(String str) {
        this.code = str;
    }

    private final void doStackOperators(int i) {
        while (this.operators.size() > i) {
            doOperator(this.operators.pop());
        }
    }

    public static Token parse(String str) {
        try {
            return new Parser(str).parse();
        } catch (Exception e) {
            if (WXEnvironment.isApkDebugable()) {
                WXLogUtils.m5039e("code " + str, e);
            }
            return new Block(null, 6);
        }
    }

    void doOperator(Symbol symbol) {
        String str = symbol.f4654op;
        if (Operators.BRACKET_START_STR.equals(str) || Operators.BLOCK_START_STR.equals(symbol.f4654op) || Operators.ARRAY_START_STR.equals(symbol.f4654op) || Operators.DOLLAR_STR.equals(symbol.f4654op) || Operators.BLOCK_START_STR.equals(symbol.f4654op)) {
            return;
        }
        int i = symbol.pos;
        int iMax = Math.max(i - 1, 0);
        if (!this.operators.isEmpty()) {
            iMax = Math.max(iMax, this.operators.peek().pos);
        }
        Operator operator = new Operator(str, 5);
        if (Operators.AND_NOT.equals(str)) {
            if (this.stacks.size() > i) {
                operator.self = this.stacks.remove(i);
                this.stacks.add(i, operator);
                return;
            }
            return;
        }
        if (this.stacks.size() > i) {
            operator.second = this.stacks.remove(i);
            if (this.stacks.size() > iMax) {
                operator.first = this.stacks.remove(iMax);
            } else if (operator.second == null) {
                return;
            }
            this.stacks.add(iMax, operator);
        }
    }

    final boolean hasNext() {
        return this.position < this.code.length();
    }

    final boolean hasNextToken() {
        while (hasNext()) {
            if (this.code.charAt(this.position) != ' ') {
                return true;
            }
            this.position++;
        }
        return false;
    }

    final char nextToken() {
        char cCharAt = this.code.charAt(this.position);
        while (cCharAt == ' ') {
            this.position++;
            int length = this.code.length();
            int i = this.position;
            if (length <= i) {
                break;
            }
            cCharAt = this.code.charAt(i);
        }
        return cCharAt;
    }

    public final Token parse() {
        while (hasNextToken()) {
            scanNextToken();
        }
        while (!this.operators.isEmpty()) {
            doOperator(this.operators.pop());
        }
        return this.stacks.size() == 1 ? this.stacks.pop() : new Block(this.stacks.getList(), 6);
    }

    final void scanArray() {
        int size = this.stacks.size();
        int size2 = this.operators.size();
        int i = this.position - 1;
        int i2 = (i < 0 || !Character.isJavaIdentifierPart(this.code.charAt(i))) ? 7 : 0;
        this.operators.push(new Symbol(Operators.ARRAY_START_STR, this.stacks.size()));
        this.position++;
        while (hasNextToken() && scanNextToken() != ']') {
        }
        if (this.stacks.size() <= size) {
            while (this.operators.size() > size2) {
                this.operators.pop();
            }
            return;
        }
        while (this.operators.size() > size2) {
            Symbol symbolPop = this.operators.pop();
            if (this.stacks.size() > size) {
                doOperator(symbolPop);
            }
        }
        ArrayList arrayList = new ArrayList(4);
        for (int i3 = size; i3 < this.stacks.size(); i3++) {
            arrayList.add(this.stacks.get(i3));
        }
        while (this.stacks.size() > size) {
            this.stacks.pop();
        }
        if (i2 == 7 || this.stacks.size() == 0) {
            this.stacks.push(new Block(arrayList, 7));
            return;
        }
        Token tokenPop = this.stacks.pop();
        Token block = arrayList.size() == 1 ? (Token) arrayList.get(0) : new Block(arrayList, 6);
        Operator operator = new Operator(Operators.DOT_STR, i2);
        operator.first = tokenPop;
        operator.second = block;
        this.stacks.push(operator);
    }

    void scanBracket() {
        int size = this.stacks.size();
        int size2 = this.operators.size();
        if (this.code.charAt(this.position) == '{') {
            this.operators.push(new Symbol(Operators.BLOCK_START_STR, this.stacks.size()));
            this.position++;
            while (hasNextToken() && scanNextToken() != '}') {
            }
        } else {
            this.operators.push(new Symbol(Operators.BRACKET_START_STR, this.stacks.size()));
            this.position++;
            while (hasNextToken() && scanNextToken() != ')') {
            }
        }
        if (this.stacks.size() <= size) {
            while (this.operators.size() > size2) {
                this.operators.pop();
            }
            return;
        }
        while (this.operators.size() > size2) {
            Symbol symbolPop = this.operators.pop();
            if (this.stacks.size() > size) {
                doOperator(symbolPop);
            }
        }
        ArrayList arrayList = new ArrayList(4);
        for (int i = size; i < this.stacks.size(); i++) {
            arrayList.add(this.stacks.get(i));
        }
        while (this.stacks.size() > size) {
            this.stacks.pop();
        }
        if (arrayList.size() == 1) {
            this.stacks.push((Token) arrayList.get(0));
        } else {
            this.stacks.push(new Block(arrayList, 6));
        }
    }

    final void scanIdentifier() {
        int i = this.position;
        int i2 = i + 1;
        while (true) {
            this.position = i2;
            if (!hasNext() || !Character.isJavaIdentifierPart(this.code.charAt(this.position))) {
                break;
            } else {
                i2 = this.position + 1;
            }
        }
        String strSubstring = this.code.substring(i, this.position);
        if (strSubstring.startsWith(Operators.DOLLAR_STR)) {
            if (strSubstring.length() == 1) {
                return;
            } else {
                strSubstring = strSubstring.substring(1);
            }
        }
        this.stacks.push(new Token(strSubstring, (!Operators.KEYWORDS.containsKey(strSubstring) || (!this.operators.isEmpty() && Operators.isDot(this.operators.peek().f4654op))) ? 0 : 4));
    }

    void scanIf() {
        Operator operator = new Operator(Operators.CONDITION_IF_STRING, 5);
        doStackOperators(0);
        if (this.stacks.size() > (this.operators.size() > 0 ? Math.max(this.operators.peek().pos, 0) : 0)) {
            operator.self = this.stacks.pop();
        }
        int size = this.stacks.size();
        int size2 = this.operators.size();
        this.position++;
        while (hasNextToken() && scanNextToken() != ':') {
        }
        while (this.operators.size() > size2) {
            doOperator(this.operators.pop());
        }
        while (this.stacks.size() > size) {
            operator.first = this.stacks.pop();
        }
        int size3 = this.operators.size();
        while (hasNextToken()) {
            scanNextToken();
            if (hasNextToken()) {
                scanNextToken();
            }
            if (this.operators.size() <= size3) {
                break;
            }
        }
        doStackOperators(size3);
        while (this.stacks.size() > size) {
            operator.second = this.stacks.pop();
        }
        this.stacks.push(operator);
    }

    final char scanNextToken() {
        char cNextToken = nextToken();
        if (cNextToken != '$') {
            if (Character.isJavaIdentifierStart(cNextToken)) {
                scanIdentifier();
            } else if (cNextToken == '(' || cNextToken == '{') {
                scanBracket();
            } else if (cNextToken == '[') {
                scanArray();
            } else if (cNextToken == '\"' || cNextToken == '\'') {
                scanString();
            } else if ((cNextToken == '.' && Character.isDigit(this.code.charAt(this.position + 1))) || Character.isDigit(cNextToken)) {
                scanNumber();
            } else if (cNextToken == '?') {
                scanIf();
            } else if (cNextToken != ':' && cNextToken != ')' && cNextToken != '}' && cNextToken != ' ' && cNextToken != ']') {
                scanOperator();
            }
            return cNextToken;
        }
        this.position++;
        return cNextToken;
    }

    /* JADX WARN: Removed duplicated region for block: B:12:0x002a  */
    /* JADX WARN: Removed duplicated region for block: B:30:0x0041 A[EDGE_INSN: B:30:0x0041->B:19:0x0041 BREAK  A[LOOP:0: B:10:0x001f->B:33:?], SYNTHETIC] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:9:0x001e -> B:10:0x001f). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    final void scanNumber() {
        /*
            r8 = this;
            int r0 = r8.position
            java.lang.String r1 = r8.code
            char r1 = r1.charAt(r0)
            r2 = 46
            r3 = 1
            r4 = 101(0x65, float:1.42E-43)
            if (r1 == r4) goto L1d
            java.lang.String r1 = r8.code
            int r5 = r8.position
            char r1 = r1.charAt(r5)
            if (r1 != r2) goto L1a
            goto L1d
        L1a:
            r5 = 1
            r1 = r8
            goto L1f
        L1d:
            r1 = r8
        L1e:
            r5 = 0
        L1f:
            int r6 = r1.position
            int r6 = r6 + r3
            r1.position = r6
            boolean r6 = r1.hasNext()
            if (r6 == 0) goto L41
            java.lang.String r6 = r1.code
            int r7 = r1.position
            char r6 = r6.charAt(r7)
            boolean r7 = java.lang.Character.isDigit(r6)
            if (r7 != 0) goto L3c
            if (r6 == r2) goto L3c
            if (r6 != r4) goto L41
        L3c:
            if (r6 == r4) goto L1e
            if (r6 != r2) goto L1f
            goto L1e
        L41:
            java.lang.String r2 = r1.code
            int r4 = r1.position
            java.lang.String r0 = r2.substring(r0, r4)
            java.lang.String r2 = "."
            boolean r2 = r2.equals(r0)
            if (r2 == 0) goto L52
            return
        L52:
            com.taobao.weex.el.parse.Token r2 = new com.taobao.weex.el.parse.Token
            if (r5 == 0) goto L5a
            r2.<init>(r0, r3)
            goto L5e
        L5a:
            r3 = 2
            r2.<init>(r0, r3)
        L5e:
            com.taobao.weex.el.parse.ArrayStack<com.taobao.weex.el.parse.Token> r0 = r1.stacks
            r0.push(r2)
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: com.taobao.weex.p023el.parse.Parser.scanNumber():void");
    }

    void scanOperator() {
        int i = this.position;
        String strSubstring = this.code.substring(this.position, Math.min(i + 3, this.code.length()));
        if (strSubstring.length() >= 3 && !Operators.OPERATORS_PRIORITY.containsKey(strSubstring)) {
            strSubstring = strSubstring.substring(0, 2);
        }
        if (strSubstring.length() >= 2 && !Operators.OPERATORS_PRIORITY.containsKey(strSubstring)) {
            strSubstring = strSubstring.substring(0, 1);
        }
        if (Operators.OPERATORS_PRIORITY.containsKey(strSubstring)) {
            if (!this.operators.isEmpty() && this.operators.peek() != null) {
                if (Operators.OPERATORS_PRIORITY.get(this.operators.peek().f4654op).intValue() >= Operators.OPERATORS_PRIORITY.get(strSubstring).intValue()) {
                    doOperator(this.operators.pop());
                }
            }
            if (!Operators.isOpEnd(strSubstring)) {
                this.operators.push(new Symbol(strSubstring, this.stacks.size()));
            }
        } else {
            WXLogUtils.m5039e("weex", new IllegalArgumentException(this.code.substring(0, Math.min(i + 1, this.code.length())) + " illegal code operator" + strSubstring));
        }
        this.position += strSubstring.length();
    }

    final void scanString() {
        int i = this.position;
        ArrayStack arrayStack = new ArrayStack();
        char cCharAt = this.code.charAt(i);
        arrayStack.push(Character.valueOf(cCharAt));
        StringBuilder sb = new StringBuilder();
        while (true) {
            this.position = i + 1;
            if (this.position >= this.code.length()) {
                break;
            }
            char cCharAt2 = this.code.charAt(this.position);
            if (cCharAt2 != cCharAt) {
                sb.append(cCharAt2);
            } else if (this.code.charAt(this.position - 1) != '\\') {
                arrayStack.pop();
                if (arrayStack.size() == 0) {
                    this.position++;
                    break;
                }
            } else {
                sb.deleteCharAt(sb.length() - 1);
                sb.append(cCharAt2);
            }
            i = this.position;
        }
        this.stacks.push(new Token(sb.toString(), 3));
    }
}
