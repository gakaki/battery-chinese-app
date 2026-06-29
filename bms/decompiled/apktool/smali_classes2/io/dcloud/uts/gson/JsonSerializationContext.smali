.class public interface abstract Lio/dcloud/uts/gson/JsonSerializationContext;
.super Ljava/lang/Object;
.source "JsonSerializationContext.java"


# virtual methods
.method public abstract serialize(Ljava/lang/Object;)Lio/dcloud/uts/gson/JsonElement;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "src"
        }
    .end annotation
.end method

.method public abstract serialize(Ljava/lang/Object;Ljava/lang/reflect/Type;)Lio/dcloud/uts/gson/JsonElement;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "src",
            "typeOfSrc"
        }
    .end annotation
.end method
