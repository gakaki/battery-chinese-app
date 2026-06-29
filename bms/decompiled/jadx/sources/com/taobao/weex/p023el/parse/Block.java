package com.taobao.weex.p023el.parse;

import com.alibaba.fastjson.JSONArray;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
class Block extends Token {
    private List<Token> tokens;

    public Block(List<Token> list, int i) {
        super("", i);
        this.tokens = list;
    }

    @Override // com.taobao.weex.p023el.parse.Token
    public Object execute(Object obj) {
        if (getType() != 7) {
            List<Token> list = this.tokens;
            if (list == null || list.size() == 0) {
                return null;
            }
            return this.tokens.get(0).execute(obj);
        }
        List<Token> list2 = this.tokens;
        if (list2 == null || list2.size() == 0) {
            return new JSONArray(4);
        }
        JSONArray jSONArray = new JSONArray(this.tokens.size());
        for (int i = 0; i < this.tokens.size(); i++) {
            Token token = this.tokens.get(i);
            if (token == null) {
                jSONArray.add(null);
            } else {
                jSONArray.add(token.execute(obj));
            }
        }
        return jSONArray;
    }

    @Override // com.taobao.weex.p023el.parse.Token
    public String toString() {
        StringBuilder sb;
        Object obj;
        if (getType() == 7) {
            sb = new StringBuilder("");
            sb.append(this.tokens);
            sb.append("");
        } else {
            List<Token> list = this.tokens;
            if (list == null || list.size() != 1) {
                sb = new StringBuilder(Operators.BLOCK_START_STR);
                obj = this.tokens;
            } else {
                sb = new StringBuilder(Operators.BLOCK_START_STR);
                obj = this.tokens.get(0);
            }
            sb.append(obj);
            sb.append(Operators.BLOCK_END);
        }
        return sb.toString();
    }
}
