package io.dcloud.uts.gson;

import io.dcloud.uts.UTSNumber;
import io.dcloud.uts.gson.stream.JsonReader;
import io.dcloud.uts.gson.stream.MalformedJsonException;
import java.io.IOException;
import java.math.BigDecimal;

/* JADX INFO: loaded from: classes2.dex */
public enum ToNumberPolicy implements ToNumberStrategy {
    DOUBLE { // from class: io.dcloud.uts.gson.ToNumberPolicy.1
        @Override // io.dcloud.uts.gson.ToNumberStrategy
        public Double readNumber(JsonReader in) throws IOException {
            return Double.valueOf(in.nextDouble());
        }
    },
    LAZILY_PARSED_NUMBER { // from class: io.dcloud.uts.gson.ToNumberPolicy.2
        @Override // io.dcloud.uts.gson.ToNumberStrategy
        public Number readNumber(JsonReader in) throws IOException {
            return new UTSNumber(in.nextString());
        }
    },
    LONG_OR_DOUBLE { // from class: io.dcloud.uts.gson.ToNumberPolicy.3
        @Override // io.dcloud.uts.gson.ToNumberStrategy
        public Number readNumber(JsonReader in) throws JsonParseException, IOException {
            String strNextString = in.nextString();
            try {
                try {
                    return Long.valueOf(Long.parseLong(strNextString));
                } catch (NumberFormatException unused) {
                    Double dValueOf = Double.valueOf(strNextString);
                    if ((!dValueOf.isInfinite() && !dValueOf.isNaN()) || in.isLenient()) {
                        return dValueOf;
                    }
                    throw new MalformedJsonException("JSON forbids NaN and infinities: " + dValueOf + "; at path " + in.getPath());
                }
            } catch (NumberFormatException e) {
                throw new JsonParseException("Cannot parse " + strNextString + "; at path " + in.getPath(), e);
            }
        }
    },
    UTS_Number { // from class: io.dcloud.uts.gson.ToNumberPolicy.4
        @Override // io.dcloud.uts.gson.ToNumberStrategy
        public Number readNumber(JsonReader in) throws JsonParseException, IOException {
            String strNextString = in.nextString();
            UTSNumber uTSNumber = new UTSNumber(strNextString);
            if (in.isLenient() || (!UTSNumber.INSTANCE.isNaN(uTSNumber) && UTSNumber.INSTANCE.isFinite(uTSNumber))) {
                return uTSNumber;
            }
            throw new MalformedJsonException("JSON forbids NaN and infinities: " + strNextString + "; at path " + in.getPath());
        }
    },
    BIG_DECIMAL { // from class: io.dcloud.uts.gson.ToNumberPolicy.5
        @Override // io.dcloud.uts.gson.ToNumberStrategy
        public BigDecimal readNumber(JsonReader in) throws IOException {
            String strNextString = in.nextString();
            try {
                return new BigDecimal(strNextString);
            } catch (NumberFormatException e) {
                throw new JsonParseException("Cannot parse " + strNextString + "; at path " + in.getPath(), e);
            }
        }
    }
}
