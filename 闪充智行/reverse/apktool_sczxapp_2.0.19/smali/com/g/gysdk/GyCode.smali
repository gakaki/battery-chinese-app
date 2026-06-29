.class public final enum Lcom/g/gysdk/GyCode;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/g/gysdk/GyCode;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum LOGIN_ERROR:Lcom/g/gysdk/GyCode;

.field public static final enum PRELOGIN_ERROR:Lcom/g/gysdk/GyCode;

.field public static final enum PREVERIFY_ERROR:Lcom/g/gysdk/GyCode;

.field public static final enum SUCCESS:Lcom/g/gysdk/GyCode;

.field public static final enum UNKNOWN_ERROR:Lcom/g/gysdk/GyCode;

.field public static final enum VERIFY_ERROR:Lcom/g/gysdk/GyCode;

.field private static final synthetic a:[Lcom/g/gysdk/GyCode;


# instance fields
.field public name:Ljava/lang/String;

.field public value:I


# direct methods
.method static constructor <clinit>()V
    .locals 15

    new-instance v0, Lcom/g/gysdk/GyCode;

    const-string v1, "\u8bf7\u6c42\u6210\u529f"

    const/16 v2, 0x7530

    const-string v3, "SUCCESS"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/g/gysdk/GyCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/g/gysdk/GyCode;->SUCCESS:Lcom/g/gysdk/GyCode;

    new-instance v1, Lcom/g/gysdk/GyCode;

    const-string v2, "\u521d\u59cb\u5316\u3001\u4ee5\u53ca\u5176\u4ed6\u9519\u8bef"

    const/16 v3, 0x7534

    const-string v5, "UNKNOWN_ERROR"

    const/4 v6, 0x1

    invoke-direct {v1, v5, v6, v2, v3}, Lcom/g/gysdk/GyCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v1, Lcom/g/gysdk/GyCode;->UNKNOWN_ERROR:Lcom/g/gysdk/GyCode;

    new-instance v2, Lcom/g/gysdk/GyCode;

    const-string v3, "\u9884\u767b\u5f55\u5931\u8d25"

    const/16 v5, 0x7535

    const-string v7, "PRELOGIN_ERROR"

    const/4 v8, 0x2

    invoke-direct {v2, v7, v8, v3, v5}, Lcom/g/gysdk/GyCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v2, Lcom/g/gysdk/GyCode;->PRELOGIN_ERROR:Lcom/g/gysdk/GyCode;

    new-instance v3, Lcom/g/gysdk/GyCode;

    const-string v5, "\u4e00\u952e\u767b\u5f55\u5931\u8d25"

    const/16 v7, 0x7536

    const-string v9, "LOGIN_ERROR"

    const/4 v10, 0x3

    invoke-direct {v3, v9, v10, v5, v7}, Lcom/g/gysdk/GyCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v3, Lcom/g/gysdk/GyCode;->LOGIN_ERROR:Lcom/g/gysdk/GyCode;

    new-instance v5, Lcom/g/gysdk/GyCode;

    const-string v7, "\u83b7\u53d6\u6821\u9a8ctoken\u5931\u8d25"

    const/16 v9, 0x7537

    const-string v11, "PREVERIFY_ERROR"

    const/4 v12, 0x4

    invoke-direct {v5, v11, v12, v7, v9}, Lcom/g/gysdk/GyCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v5, Lcom/g/gysdk/GyCode;->PREVERIFY_ERROR:Lcom/g/gysdk/GyCode;

    new-instance v7, Lcom/g/gysdk/GyCode;

    const-string v9, "\u53f7\u7801\u6821\u9a8c\u5931\u8d25"

    const/16 v11, 0x7538

    const-string v13, "VERIFY_ERROR"

    const/4 v14, 0x5

    invoke-direct {v7, v13, v14, v9, v11}, Lcom/g/gysdk/GyCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v7, Lcom/g/gysdk/GyCode;->VERIFY_ERROR:Lcom/g/gysdk/GyCode;

    const/4 v9, 0x6

    new-array v9, v9, [Lcom/g/gysdk/GyCode;

    aput-object v0, v9, v4

    aput-object v1, v9, v6

    aput-object v2, v9, v8

    aput-object v3, v9, v10

    aput-object v5, v9, v12

    aput-object v7, v9, v14

    sput-object v9, Lcom/g/gysdk/GyCode;->a:[Lcom/g/gysdk/GyCode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/g/gysdk/GyCode;->name:Ljava/lang/String;

    iput p4, p0, Lcom/g/gysdk/GyCode;->value:I

    return-void
.end method

.method public static valueOf(I)Lcom/g/gysdk/GyCode;
    .locals 1

    const/16 v0, 0x7530

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    sget-object p0, Lcom/g/gysdk/GyCode;->UNKNOWN_ERROR:Lcom/g/gysdk/GyCode;

    return-object p0

    :pswitch_0
    sget-object p0, Lcom/g/gysdk/GyCode;->VERIFY_ERROR:Lcom/g/gysdk/GyCode;

    return-object p0

    :pswitch_1
    sget-object p0, Lcom/g/gysdk/GyCode;->PREVERIFY_ERROR:Lcom/g/gysdk/GyCode;

    return-object p0

    :pswitch_2
    sget-object p0, Lcom/g/gysdk/GyCode;->LOGIN_ERROR:Lcom/g/gysdk/GyCode;

    return-object p0

    :pswitch_3
    sget-object p0, Lcom/g/gysdk/GyCode;->PRELOGIN_ERROR:Lcom/g/gysdk/GyCode;

    return-object p0

    :cond_0
    sget-object p0, Lcom/g/gysdk/GyCode;->SUCCESS:Lcom/g/gysdk/GyCode;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x7535
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/g/gysdk/GyCode;
    .locals 1

    const-class v0, Lcom/g/gysdk/GyCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/g/gysdk/GyCode;

    return-object p0
.end method

.method public static values()[Lcom/g/gysdk/GyCode;
    .locals 1

    sget-object v0, Lcom/g/gysdk/GyCode;->a:[Lcom/g/gysdk/GyCode;

    invoke-virtual {v0}, [Lcom/g/gysdk/GyCode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/g/gysdk/GyCode;

    return-object v0
.end method
