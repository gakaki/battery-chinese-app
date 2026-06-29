.class abstract enum Lcom/bumptech/glide/repackaged/com/google/common/collect/Maps$EntryFunction;
.super Ljava/lang/Enum;
.source "Maps.java"

# interfaces
.implements Lcom/bumptech/glide/repackaged/com/google/common/base/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bumptech/glide/repackaged/com/google/common/collect/Maps;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x440a
    name = "EntryFunction"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bumptech/glide/repackaged/com/google/common/collect/Maps$EntryFunction;",
        ">;",
        "Lcom/bumptech/glide/repackaged/com/google/common/base/Function<",
        "Ljava/util/Map$Entry<",
        "**>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/bumptech/glide/repackaged/com/google/common/collect/Maps$EntryFunction;

.field public static final enum KEY:Lcom/bumptech/glide/repackaged/com/google/common/collect/Maps$EntryFunction;

.field public static final enum VALUE:Lcom/bumptech/glide/repackaged/com/google/common/collect/Maps$EntryFunction;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 89
    new-instance v0, Lcom/bumptech/glide/repackaged/com/google/common/collect/Maps$EntryFunction$1;

    const/4 v1, 0x0

    const-string v2, "KEY"

    invoke-direct {v0, v2, v1}, Lcom/bumptech/glide/repackaged/com/google/common/collect/Maps$EntryFunction$1;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bumptech/glide/repackaged/com/google/common/collect/Maps$EntryFunction;->KEY:Lcom/bumptech/glide/repackaged/com/google/common/collect/Maps$EntryFunction;

    .line 96
    new-instance v0, Lcom/bumptech/glide/repackaged/com/google/common/collect/Maps$EntryFunction$2;

    const/4 v2, 0x1

    const-string v3, "VALUE"

    invoke-direct {v0, v3, v2}, Lcom/bumptech/glide/repackaged/com/google/common/collect/Maps$EntryFunction$2;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bumptech/glide/repackaged/com/google/common/collect/Maps$EntryFunction;->VALUE:Lcom/bumptech/glide/repackaged/com/google/common/collect/Maps$EntryFunction;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/bumptech/glide/repackaged/com/google/common/collect/Maps$EntryFunction;

    .line 88
    sget-object v4, Lcom/bumptech/glide/repackaged/com/google/common/collect/Maps$EntryFunction;->KEY:Lcom/bumptech/glide/repackaged/com/google/common/collect/Maps$EntryFunction;

    aput-object v4, v3, v1

    aput-object v0, v3, v2

    sput-object v3, Lcom/bumptech/glide/repackaged/com/google/common/collect/Maps$EntryFunction;->$VALUES:[Lcom/bumptech/glide/repackaged/com/google/common/collect/Maps$EntryFunction;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 88
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILcom/bumptech/glide/repackaged/com/google/common/collect/Maps$1;)V
    .locals 0

    .line 88
    invoke-direct {p0, p1, p2}, Lcom/bumptech/glide/repackaged/com/google/common/collect/Maps$EntryFunction;-><init>(Ljava/lang/String;I)V

    return-void
.end method
