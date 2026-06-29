.class public final enum Lcom/g/gysdk/GyErrorCode;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/g/gysdk/GyErrorCode;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum APPID_EMPTY:Lcom/g/gysdk/GyErrorCode;

.field public static final enum APPID_INVALID:Lcom/g/gysdk/GyErrorCode;

.field public static final enum AUTH_PAGE_ERROR:Lcom/g/gysdk/GyErrorCode;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final enum GET_OPERATOR_APPID_ERROR:Lcom/g/gysdk/GyErrorCode;

.field public static final enum INVALID_PRELOGIN:Lcom/g/gysdk/GyErrorCode;

.field public static final enum LOGIN_PAGE_DISMISSED:Lcom/g/gysdk/GyErrorCode;

.field public static final enum NO_MOBILE_DATA:Lcom/g/gysdk/GyErrorCode;

.field public static final enum NO_NET:Lcom/g/gysdk/GyErrorCode;

.field public static final enum NO_SIM_CARD:Lcom/g/gysdk/GyErrorCode;

.field public static final enum ON_CLICK_EXCEPTION:Lcom/g/gysdk/GyErrorCode;

.field public static final enum OPERATE_DOING:Lcom/g/gysdk/GyErrorCode;

.field public static final enum OPERATE_TIMEOUT:Lcom/g/gysdk/GyErrorCode;

.field public static final enum OPERATOR_RETURN_ERROR:Lcom/g/gysdk/GyErrorCode;

.field public static final enum PARAM_ERROR:Lcom/g/gysdk/GyErrorCode;

.field public static final enum PRIVACY_NOT_CHECKED:Lcom/g/gysdk/GyErrorCode;

.field public static final enum SDK_INIT_ERROR:Lcom/g/gysdk/GyErrorCode;

.field public static final enum SDK_NOT_INITED:Lcom/g/gysdk/GyErrorCode;

.field public static final enum SERVER_RETURN_ERROR:Lcom/g/gysdk/GyErrorCode;

.field public static final enum SHOW_LOGIN_ERROR:Lcom/g/gysdk/GyErrorCode;

.field public static final enum SUCCESS:Lcom/g/gysdk/GyErrorCode;

.field public static final enum SWITCH_LOGIN_PAGE:Lcom/g/gysdk/GyErrorCode;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final enum UI_NOT_COMPLIANCED:Lcom/g/gysdk/GyErrorCode;

.field public static final enum UNKNOWN_ERROR:Lcom/g/gysdk/GyErrorCode;

.field public static final enum UNSUPPORT_OPERATOR:Lcom/g/gysdk/GyErrorCode;

.field private static final synthetic a:[Lcom/g/gysdk/GyErrorCode;


# instance fields
.field public name:Ljava/lang/String;

.field public value:I


# direct methods
.method static constructor <clinit>()V
    .locals 49

    new-instance v0, Lcom/g/gysdk/GyErrorCode;

    const-string v1, "gysdk success!"

    const-string v2, "SUCCESS"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1, v3}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    new-instance v1, Lcom/g/gysdk/GyErrorCode;

    const-string v2, "gysdk\u6ca1\u6709\u521d\u59cb\u5316!"

    const/16 v4, -0x2710

    const-string v5, "SDK_NOT_INITED"

    const/4 v6, 0x1

    invoke-direct {v1, v5, v6, v2, v4}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v1, Lcom/g/gysdk/GyErrorCode;->SDK_NOT_INITED:Lcom/g/gysdk/GyErrorCode;

    new-instance v2, Lcom/g/gysdk/GyErrorCode;

    const-string v4, "gysdk\u521d\u59cb\u5316\u5931\u8d25!"

    const/16 v5, -0x2711

    const-string v7, "SDK_INIT_ERROR"

    const/4 v8, 0x2

    invoke-direct {v2, v7, v8, v4, v5}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v2, Lcom/g/gysdk/GyErrorCode;->SDK_INIT_ERROR:Lcom/g/gysdk/GyErrorCode;

    new-instance v4, Lcom/g/gysdk/GyErrorCode;

    const-string v5, "gysdk\u8bf7\u6c42\u8d85\u65f6!"

    const/16 v7, -0x2713

    const-string v9, "OPERATE_TIMEOUT"

    const/4 v10, 0x3

    invoke-direct {v4, v9, v10, v5, v7}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v4, Lcom/g/gysdk/GyErrorCode;->OPERATE_TIMEOUT:Lcom/g/gysdk/GyErrorCode;

    new-instance v5, Lcom/g/gysdk/GyErrorCode;

    const-string v7, "gysdk\u4e0a\u4e00\u4e2a\u8bf7\u6c42\u6b63\u5728\u8fdb\u884c\u4e2d\uff0c\u8bf7\u7a0d\u540e\u518d\u8bd5!"

    const/16 v9, -0x2716

    const-string v11, "OPERATE_DOING"

    const/4 v12, 0x4

    invoke-direct {v5, v11, v12, v7, v9}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v5, Lcom/g/gysdk/GyErrorCode;->OPERATE_DOING:Lcom/g/gysdk/GyErrorCode;

    new-instance v7, Lcom/g/gysdk/GyErrorCode;

    const-string v9, "gysdk\u5176\u4ed6\u9519\u8bef\uff0c\u5177\u4f53\u89c1msg!"

    const/16 v11, -0x2719

    const-string v13, "UNKNOWN_ERROR"

    const/4 v14, 0x5

    invoke-direct {v7, v13, v14, v9, v11}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v7, Lcom/g/gysdk/GyErrorCode;->UNKNOWN_ERROR:Lcom/g/gysdk/GyErrorCode;

    new-instance v9, Lcom/g/gysdk/GyErrorCode;

    const-string v11, "gysdk\u4f20\u5165\u53c2\u6570\u9519\u8bef!"

    const/16 v13, -0x4e84

    const-string v15, "PARAM_ERROR"

    const/16 v16, 0x0

    const/4 v3, 0x6

    invoke-direct {v9, v15, v3, v11, v13}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v9, Lcom/g/gysdk/GyErrorCode;->PARAM_ERROR:Lcom/g/gysdk/GyErrorCode;

    new-instance v11, Lcom/g/gysdk/GyErrorCode;

    const-string v13, "gysdk appid\u4e3a\u7a7a!"

    const/16 v15, -0x4e85

    const/16 v17, 0x6

    const-string v3, "APPID_EMPTY"

    const/16 v18, 0x1

    const/4 v6, 0x7

    invoke-direct {v11, v3, v6, v13, v15}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v11, Lcom/g/gysdk/GyErrorCode;->APPID_EMPTY:Lcom/g/gysdk/GyErrorCode;

    new-instance v3, Lcom/g/gysdk/GyErrorCode;

    const-string v13, "gysdk appid\u6216\u8005\u7b7e\u540d\u65e0\u6548!"

    const/16 v15, -0x4e86

    const/16 v19, 0x7

    const-string v6, "APPID_INVALID"

    const/16 v20, 0x2

    const/16 v8, 0x8

    invoke-direct {v3, v6, v8, v13, v15}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v3, Lcom/g/gysdk/GyErrorCode;->APPID_INVALID:Lcom/g/gysdk/GyErrorCode;

    new-instance v6, Lcom/g/gysdk/GyErrorCode;

    const-string v13, "gysdk\u9884\u767b\u5f55\u65e0\u6548!"

    const/16 v15, -0x4e88

    const/16 v21, 0x8

    const-string v8, "INVALID_PRELOGIN"

    const/16 v22, 0x3

    const/16 v10, 0x9

    invoke-direct {v6, v8, v10, v13, v15}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v6, Lcom/g/gysdk/GyErrorCode;->INVALID_PRELOGIN:Lcom/g/gysdk/GyErrorCode;

    new-instance v8, Lcom/g/gysdk/GyErrorCode;

    const-string v13, "gysdk\u65e0\u7f51\u7edc\u53ef\u7528!"

    const/16 v15, -0x4ee8

    const/16 v23, 0x9

    const-string v10, "NO_NET"

    const/16 v24, 0x4

    const/16 v12, 0xa

    invoke-direct {v8, v10, v12, v13, v15}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v8, Lcom/g/gysdk/GyErrorCode;->NO_NET:Lcom/g/gysdk/GyErrorCode;

    new-instance v10, Lcom/g/gysdk/GyErrorCode;

    const-string v13, "\u6ca1\u6709\u7535\u8bdd\u5361!"

    const/16 v15, -0x4ee9

    const/16 v25, 0xa

    const-string v12, "NO_SIM_CARD"

    const/16 v26, 0x5

    const/16 v14, 0xb

    invoke-direct {v10, v12, v14, v13, v15}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v10, Lcom/g/gysdk/GyErrorCode;->NO_SIM_CARD:Lcom/g/gysdk/GyErrorCode;

    new-instance v12, Lcom/g/gysdk/GyErrorCode;

    const-string v13, "\u672a\u5f00\u542f\u8702\u7a9d\u7f51\u7edc!"

    const/16 v15, -0x4eea

    const/16 v27, 0xb

    const-string v14, "NO_MOBILE_DATA"

    move-object/from16 v28, v0

    const/16 v0, 0xc

    invoke-direct {v12, v14, v0, v13, v15}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v12, Lcom/g/gysdk/GyErrorCode;->NO_MOBILE_DATA:Lcom/g/gysdk/GyErrorCode;

    new-instance v13, Lcom/g/gysdk/GyErrorCode;

    const-string v14, "\u4e0d\u652f\u6301\u7684\u8fd0\u8425\u5546!"

    const/16 v15, -0x4eeb

    const/16 v29, 0xc

    const-string v0, "UNSUPPORT_OPERATOR"

    move-object/from16 v30, v1

    const/16 v1, 0xd

    invoke-direct {v13, v0, v1, v14, v15}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v13, Lcom/g/gysdk/GyErrorCode;->UNSUPPORT_OPERATOR:Lcom/g/gysdk/GyErrorCode;

    new-instance v0, Lcom/g/gysdk/GyErrorCode;

    const-string v14, "SHOW_LOGIN_ERROR"

    const/16 v15, 0xe

    const/16 v31, 0xd

    const-string v1, "\u542f\u52a8\u767b\u5f55\u9875\u5931\u8d25!"

    move-object/from16 v32, v2

    const/16 v2, -0x4f50

    invoke-direct {v0, v14, v15, v1, v2}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/g/gysdk/GyErrorCode;->SHOW_LOGIN_ERROR:Lcom/g/gysdk/GyErrorCode;

    new-instance v1, Lcom/g/gysdk/GyErrorCode;

    const-string v14, "\u83b7\u53d6\u8fd0\u8425\u5546APPID\u5931\u8d25!"

    const/16 v33, 0xe

    const/16 v15, -0x5014

    const-string v2, "GET_OPERATOR_APPID_ERROR"

    move-object/from16 v35, v0

    const/16 v0, 0xf

    invoke-direct {v1, v2, v0, v14, v15}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v1, Lcom/g/gysdk/GyErrorCode;->GET_OPERATOR_APPID_ERROR:Lcom/g/gysdk/GyErrorCode;

    new-instance v2, Lcom/g/gysdk/GyErrorCode;

    const-string v14, "\u670d\u52a1\u5668\u8fd4\u56de\u9519\u8bef\uff0c\u5177\u4f53\u89c1msg!"

    const/16 v15, -0x7531

    const/16 v36, 0xf

    const-string v0, "SERVER_RETURN_ERROR"

    move-object/from16 v37, v1

    const/16 v1, 0x10

    invoke-direct {v2, v0, v1, v14, v15}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v2, Lcom/g/gysdk/GyErrorCode;->SERVER_RETURN_ERROR:Lcom/g/gysdk/GyErrorCode;

    new-instance v0, Lcom/g/gysdk/GyErrorCode;

    const-string v14, "\u8fd0\u8425\u5546\u8fd4\u56de\u9519\u8bef\uff0c\u5177\u4f53\u89c1msg!"

    const v15, -0x9c41

    const/16 v38, 0x10

    const-string v1, "OPERATOR_RETURN_ERROR"

    move-object/from16 v39, v2

    const/16 v2, 0x11

    invoke-direct {v0, v1, v2, v14, v15}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/g/gysdk/GyErrorCode;->OPERATOR_RETURN_ERROR:Lcom/g/gysdk/GyErrorCode;

    new-instance v1, Lcom/g/gysdk/GyErrorCode;

    const-string v14, "\u9000\u51fa\u767b\u5f55\u9875\u9762!"

    const/16 v15, -0x4f4d

    const/16 v40, 0x11

    const-string v2, "LOGIN_PAGE_DISMISSED"

    move-object/from16 v41, v0

    const/16 v0, 0x12

    invoke-direct {v1, v2, v0, v14, v15}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v1, Lcom/g/gysdk/GyErrorCode;->LOGIN_PAGE_DISMISSED:Lcom/g/gysdk/GyErrorCode;

    new-instance v2, Lcom/g/gysdk/GyErrorCode;

    const-string v14, "\u5207\u6362\u767b\u5f55!"

    const/16 v15, -0x4f4f

    const/16 v42, 0x12

    const-string v0, "SWITCH_LOGIN_PAGE"

    move-object/from16 v43, v1

    const/16 v1, 0x13

    invoke-direct {v2, v0, v1, v14, v15}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v2, Lcom/g/gysdk/GyErrorCode;->SWITCH_LOGIN_PAGE:Lcom/g/gysdk/GyErrorCode;

    new-instance v0, Lcom/g/gysdk/GyErrorCode;

    const-string v14, "\u6388\u6743\u9875\u9762\u52a0\u8f7d\u5f02\u5e38!"

    const-string v15, "AUTH_PAGE_ERROR"

    const/16 v44, 0x13

    const/16 v1, 0x14

    move-object/from16 v45, v2

    const/16 v2, -0x4f50

    invoke-direct {v0, v15, v1, v14, v2}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/g/gysdk/GyErrorCode;->AUTH_PAGE_ERROR:Lcom/g/gysdk/GyErrorCode;

    new-instance v2, Lcom/g/gysdk/GyErrorCode;

    const-string v14, "\u534f\u8bae\u672a\u540c\u610f!"

    const/16 v15, -0x4f51

    const/16 v34, 0x14

    const-string v1, "PRIVACY_NOT_CHECKED"

    move-object/from16 v46, v0

    const/16 v0, 0x15

    invoke-direct {v2, v1, v0, v14, v15}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v2, Lcom/g/gysdk/GyErrorCode;->PRIVACY_NOT_CHECKED:Lcom/g/gysdk/GyErrorCode;

    new-instance v0, Lcom/g/gysdk/GyErrorCode;

    const-string v1, "\u754c\u9762\u4e0d\u5408\u89c4!"

    const/16 v14, -0x4f52

    const-string v15, "UI_NOT_COMPLIANCED"

    move-object/from16 v47, v2

    const/16 v2, 0x16

    invoke-direct {v0, v15, v2, v1, v14}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v0, Lcom/g/gysdk/GyErrorCode;->UI_NOT_COMPLIANCED:Lcom/g/gysdk/GyErrorCode;

    new-instance v1, Lcom/g/gysdk/GyErrorCode;

    const-string v2, "loginOnClickListener\u5f02\u5e38!"

    const/16 v14, -0x4f53

    const-string v15, "ON_CLICK_EXCEPTION"

    move-object/from16 v48, v0

    const/16 v0, 0x17

    invoke-direct {v1, v15, v0, v2, v14}, Lcom/g/gysdk/GyErrorCode;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    sput-object v1, Lcom/g/gysdk/GyErrorCode;->ON_CLICK_EXCEPTION:Lcom/g/gysdk/GyErrorCode;

    const/16 v0, 0x18

    new-array v0, v0, [Lcom/g/gysdk/GyErrorCode;

    aput-object v28, v0, v16

    aput-object v30, v0, v18

    aput-object v32, v0, v20

    aput-object v4, v0, v22

    aput-object v5, v0, v24

    aput-object v7, v0, v26

    aput-object v9, v0, v17

    aput-object v11, v0, v19

    aput-object v3, v0, v21

    aput-object v6, v0, v23

    aput-object v8, v0, v25

    aput-object v10, v0, v27

    aput-object v12, v0, v29

    aput-object v13, v0, v31

    aput-object v35, v0, v33

    aput-object v37, v0, v36

    aput-object v39, v0, v38

    aput-object v41, v0, v40

    aput-object v43, v0, v42

    aput-object v45, v0, v44

    aput-object v46, v0, v34

    const/16 v2, 0x15

    aput-object v47, v0, v2

    const/16 v2, 0x16

    aput-object v48, v0, v2

    const/16 v2, 0x17

    aput-object v1, v0, v2

    sput-object v0, Lcom/g/gysdk/GyErrorCode;->a:[Lcom/g/gysdk/GyErrorCode;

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

    iput-object p3, p0, Lcom/g/gysdk/GyErrorCode;->name:Ljava/lang/String;

    iput p4, p0, Lcom/g/gysdk/GyErrorCode;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/g/gysdk/GyErrorCode;
    .locals 1

    const-class v0, Lcom/g/gysdk/GyErrorCode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/g/gysdk/GyErrorCode;

    return-object p0
.end method

.method public static values()[Lcom/g/gysdk/GyErrorCode;
    .locals 1

    sget-object v0, Lcom/g/gysdk/GyErrorCode;->a:[Lcom/g/gysdk/GyErrorCode;

    invoke-virtual {v0}, [Lcom/g/gysdk/GyErrorCode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/g/gysdk/GyErrorCode;

    return-object v0
.end method
