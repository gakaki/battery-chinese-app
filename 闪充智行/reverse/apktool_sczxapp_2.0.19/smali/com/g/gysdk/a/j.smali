.class public Lcom/g/gysdk/a/j;
.super Ljava/lang/Object;


# direct methods
.method public static a(Landroid/content/Context;Lcom/g/gysdk/a/l;)Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/g/gysdk/a/l;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/g/gysdk/a/l;->a()Lcom/getui/gtc/dyc/b/b;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/getui/gtc/dyc/b/a;->a(Landroid/content/Context;Lcom/getui/gtc/dyc/b/b;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {p0, p1}, Lcom/getui/gtc/dyc/b/a;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method
