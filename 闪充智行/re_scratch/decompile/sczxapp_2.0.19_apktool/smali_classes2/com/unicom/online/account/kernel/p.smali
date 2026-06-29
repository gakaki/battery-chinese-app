.class public final enum Lcom/unicom/online/account/kernel/p;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/unicom/online/account/kernel/p;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic B:[Lcom/unicom/online/account/kernel/p;

.field public static final enum a:Lcom/unicom/online/account/kernel/p;

.field public static final enum b:Lcom/unicom/online/account/kernel/p;

.field public static final enum c:Lcom/unicom/online/account/kernel/p;

.field public static final enum d:Lcom/unicom/online/account/kernel/p;

.field public static final enum e:Lcom/unicom/online/account/kernel/p;

.field public static final enum f:Lcom/unicom/online/account/kernel/p;

.field public static final enum g:Lcom/unicom/online/account/kernel/p;

.field public static final enum h:Lcom/unicom/online/account/kernel/p;

.field public static final enum i:Lcom/unicom/online/account/kernel/p;

.field public static final enum j:Lcom/unicom/online/account/kernel/p;

.field public static final enum k:Lcom/unicom/online/account/kernel/p;

.field public static final enum l:Lcom/unicom/online/account/kernel/p;

.field public static final enum m:Lcom/unicom/online/account/kernel/p;

.field public static final enum n:Lcom/unicom/online/account/kernel/p;

.field public static final enum o:Lcom/unicom/online/account/kernel/p;

.field public static final enum p:Lcom/unicom/online/account/kernel/p;

.field public static final enum q:Lcom/unicom/online/account/kernel/p;

.field public static final enum r:Lcom/unicom/online/account/kernel/p;

.field public static final enum s:Lcom/unicom/online/account/kernel/p;

.field public static final enum t:Lcom/unicom/online/account/kernel/p;

.field public static final enum u:Lcom/unicom/online/account/kernel/p;

.field public static final enum v:Lcom/unicom/online/account/kernel/p;

.field public static final enum w:Lcom/unicom/online/account/kernel/p;

.field public static final enum x:Lcom/unicom/online/account/kernel/p;

.field public static final enum y:Lcom/unicom/online/account/kernel/p;


# instance fields
.field final A:Ljava/lang/String;

.field final z:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 51

    new-instance v0, Lcom/unicom/online/account/kernel/p;

    const-string v1, "-10104"

    const-string v2, "Unauthorized access."

    const-string v3, "E10104"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/unicom/online/account/kernel/p;->a:Lcom/unicom/online/account/kernel/p;

    new-instance v1, Lcom/unicom/online/account/kernel/p;

    const-string v2, "-10108"

    const-string v3, "Bad file path."

    const-string v5, "E10108"

    const/4 v6, 0x1

    invoke-direct {v1, v5, v6, v2, v3}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/unicom/online/account/kernel/p;->b:Lcom/unicom/online/account/kernel/p;

    new-instance v2, Lcom/unicom/online/account/kernel/p;

    const-string v3, "-10109"

    const-string v5, "Not Found file."

    const-string v7, "E10109"

    const/4 v8, 0x2

    invoke-direct {v2, v7, v8, v3, v5}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lcom/unicom/online/account/kernel/p;->c:Lcom/unicom/online/account/kernel/p;

    new-instance v3, Lcom/unicom/online/account/kernel/p;

    const-string v5, "-10200"

    const-string v7, "Failed to encrypt data using SM2 public key."

    const-string v9, "E10200"

    const/4 v10, 0x3

    invoke-direct {v3, v9, v10, v5, v7}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v3, Lcom/unicom/online/account/kernel/p;->d:Lcom/unicom/online/account/kernel/p;

    new-instance v5, Lcom/unicom/online/account/kernel/p;

    const-string v7, "-10201"

    const-string v9, "Failed to decrypt data using SM2 private key."

    const-string v11, "E10201"

    const/4 v12, 0x4

    invoke-direct {v5, v11, v12, v7, v9}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v5, Lcom/unicom/online/account/kernel/p;->e:Lcom/unicom/online/account/kernel/p;

    new-instance v7, Lcom/unicom/online/account/kernel/p;

    const-string v9, "-10202"

    const-string v11, "Failed to signature data using SM2 private key."

    const-string v13, "E10202"

    const/4 v14, 0x5

    invoke-direct {v7, v13, v14, v9, v11}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v7, Lcom/unicom/online/account/kernel/p;->f:Lcom/unicom/online/account/kernel/p;

    new-instance v9, Lcom/unicom/online/account/kernel/p;

    const-string v11, "-10203"

    const-string v13, "Failed to verify data using SM2 public key."

    const-string v15, "E10203"

    const/16 v16, 0x0

    const/4 v4, 0x6

    invoke-direct {v9, v15, v4, v11, v13}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v9, Lcom/unicom/online/account/kernel/p;->g:Lcom/unicom/online/account/kernel/p;

    new-instance v11, Lcom/unicom/online/account/kernel/p;

    const-string v13, "-10204"

    const-string v15, "Failed to encrypt data using SM4 algorithm."

    const/16 v17, 0x6

    const-string v4, "E10204"

    const/16 v18, 0x1

    const/4 v6, 0x7

    invoke-direct {v11, v4, v6, v13, v15}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v11, Lcom/unicom/online/account/kernel/p;->h:Lcom/unicom/online/account/kernel/p;

    new-instance v4, Lcom/unicom/online/account/kernel/p;

    const-string v13, "-10205"

    const-string v15, "Failed to decrypt data using SM4 algorithm."

    const/16 v19, 0x7

    const-string v6, "E10205"

    const/16 v20, 0x2

    const/16 v8, 0x8

    invoke-direct {v4, v6, v8, v13, v15}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v4, Lcom/unicom/online/account/kernel/p;->i:Lcom/unicom/online/account/kernel/p;

    new-instance v6, Lcom/unicom/online/account/kernel/p;

    const-string v13, "-10400"

    const-string v15, "Illegal Argument: cannot be NULL."

    const/16 v21, 0x8

    const-string v8, "E10400"

    const/16 v22, 0x3

    const/16 v10, 0x9

    invoke-direct {v6, v8, v10, v13, v15}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v6, Lcom/unicom/online/account/kernel/p;->j:Lcom/unicom/online/account/kernel/p;

    new-instance v8, Lcom/unicom/online/account/kernel/p;

    const-string v13, "-10403"

    const-string v15, "Illegal Argument: SM2 public key error, must be 65 bytes and in the format 04||X||Y."

    const/16 v23, 0x9

    const-string v10, "E10403"

    const/16 v24, 0x4

    const/16 v12, 0xa

    invoke-direct {v8, v10, v12, v13, v15}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v8, Lcom/unicom/online/account/kernel/p;->k:Lcom/unicom/online/account/kernel/p;

    new-instance v10, Lcom/unicom/online/account/kernel/p;

    const-string v13, "-10405"

    const-string v15, "Illegal Argument: SM2 signature error, must be 64 bytes and in the format r||s."

    const/16 v25, 0xa

    const-string v12, "E10405"

    const/16 v26, 0x5

    const/16 v14, 0xb

    invoke-direct {v10, v12, v14, v13, v15}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v10, Lcom/unicom/online/account/kernel/p;->l:Lcom/unicom/online/account/kernel/p;

    new-instance v12, Lcom/unicom/online/account/kernel/p;

    const-string v13, "-10406"

    const-string v15, "Illegal Argument: SM2 cipher text error, must be more than 96 bytes and in the format C1||C3||C2."

    const/16 v27, 0xb

    const-string v14, "E10406"

    move-object/from16 v28, v0

    const/16 v0, 0xc

    invoke-direct {v12, v14, v0, v13, v15}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v12, Lcom/unicom/online/account/kernel/p;->m:Lcom/unicom/online/account/kernel/p;

    new-instance v13, Lcom/unicom/online/account/kernel/p;

    const-string v14, "-10408"

    const-string v15, "Illegal Argument: The plaintext data length error, The data length must be a multiple of 16."

    const/16 v29, 0xc

    const-string v0, "E10408"

    move-object/from16 v30, v1

    const/16 v1, 0xd

    invoke-direct {v13, v0, v1, v14, v15}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v13, Lcom/unicom/online/account/kernel/p;->n:Lcom/unicom/online/account/kernel/p;

    new-instance v0, Lcom/unicom/online/account/kernel/p;

    const-string v14, "-10409"

    const-string v15, "Illegal Argument: The cipher text length error, The data length must be a multiple of 16."

    const/16 v31, 0xd

    const-string v1, "E10409"

    move-object/from16 v32, v2

    const/16 v2, 0xe

    invoke-direct {v0, v1, v2, v14, v15}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/unicom/online/account/kernel/p;->o:Lcom/unicom/online/account/kernel/p;

    new-instance v1, Lcom/unicom/online/account/kernel/p;

    const-string v14, "-10410"

    const-string v15, "Illegal Argument: SM4 secret key error, must be 16 bytes."

    const/16 v33, 0xe

    const-string v2, "E10410"

    move-object/from16 v34, v0

    const/16 v0, 0xf

    invoke-direct {v1, v2, v0, v14, v15}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/unicom/online/account/kernel/p;->p:Lcom/unicom/online/account/kernel/p;

    new-instance v2, Lcom/unicom/online/account/kernel/p;

    const-string v14, "-10411"

    const-string v15, "Illegal Argument: The size of IV error, must be 16 bytes."

    const/16 v35, 0xf

    const-string v0, "E10411"

    move-object/from16 v36, v1

    const/16 v1, 0x10

    invoke-direct {v2, v0, v1, v14, v15}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lcom/unicom/online/account/kernel/p;->q:Lcom/unicom/online/account/kernel/p;

    new-instance v0, Lcom/unicom/online/account/kernel/p;

    const-string v14, "-10415"

    const-string v15, "Illegal Argument: The size of msg too small."

    const/16 v37, 0x10

    const-string v1, "E10415"

    move-object/from16 v38, v2

    const/16 v2, 0x11

    invoke-direct {v0, v1, v2, v14, v15}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/unicom/online/account/kernel/p;->r:Lcom/unicom/online/account/kernel/p;

    new-instance v1, Lcom/unicom/online/account/kernel/p;

    const-string v14, "-10416"

    const-string v15, "Illegal Argument: SM2 public key error."

    const/16 v39, 0x11

    const-string v2, "E10416"

    move-object/from16 v40, v0

    const/16 v0, 0x12

    invoke-direct {v1, v2, v0, v14, v15}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/unicom/online/account/kernel/p;->s:Lcom/unicom/online/account/kernel/p;

    new-instance v2, Lcom/unicom/online/account/kernel/p;

    const-string v14, "-10417"

    const-string v15, "Illegal Argument: SM2 public key error, must be 65 bytes."

    const/16 v41, 0x12

    const-string v0, "E10417"

    move-object/from16 v42, v1

    const/16 v1, 0x13

    invoke-direct {v2, v0, v1, v14, v15}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lcom/unicom/online/account/kernel/p;->t:Lcom/unicom/online/account/kernel/p;

    new-instance v0, Lcom/unicom/online/account/kernel/p;

    const-string v14, "-10418"

    const-string v15, "Illegal Argument: SM2 private key error, must be 32 bytes."

    const/16 v43, 0x13

    const-string v1, "E10418"

    move-object/from16 v44, v2

    const/16 v2, 0x14

    invoke-direct {v0, v1, v2, v14, v15}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/unicom/online/account/kernel/p;->u:Lcom/unicom/online/account/kernel/p;

    new-instance v1, Lcom/unicom/online/account/kernel/p;

    const-string v14, "-10419"

    const-string v15, "Illegal Argument: SM2 cipher text error, must be more than 97 bytes."

    const/16 v45, 0x14

    const-string v2, "E10419"

    move-object/from16 v46, v0

    const/16 v0, 0x15

    invoke-direct {v1, v2, v0, v14, v15}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/unicom/online/account/kernel/p;->v:Lcom/unicom/online/account/kernel/p;

    new-instance v2, Lcom/unicom/online/account/kernel/p;

    const-string v14, "-10421"

    const-string v15, "Illegal Argument: Wrong public key."

    const/16 v47, 0x15

    const-string v0, "E10421"

    move-object/from16 v48, v1

    const/16 v1, 0x16

    invoke-direct {v2, v0, v1, v14, v15}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v2, Lcom/unicom/online/account/kernel/p;->w:Lcom/unicom/online/account/kernel/p;

    new-instance v0, Lcom/unicom/online/account/kernel/p;

    const-string v1, "-10424"

    const-string v14, "Illegal Argument: SM2 cipher text format error, must be start with 04."

    const-string v15, "E10424"

    move-object/from16 v49, v2

    const/16 v2, 0x17

    invoke-direct {v0, v15, v2, v1, v14}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/unicom/online/account/kernel/p;->x:Lcom/unicom/online/account/kernel/p;

    new-instance v1, Lcom/unicom/online/account/kernel/p;

    const-string v2, "-10501"

    const-string v14, "DER encoded data encoding or decoding error."

    const-string v15, "E10501"

    move-object/from16 v50, v0

    const/16 v0, 0x18

    invoke-direct {v1, v15, v0, v2, v14}, Lcom/unicom/online/account/kernel/p;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/unicom/online/account/kernel/p;->y:Lcom/unicom/online/account/kernel/p;

    const/16 v0, 0x19

    new-array v0, v0, [Lcom/unicom/online/account/kernel/p;

    aput-object v28, v0, v16

    aput-object v30, v0, v18

    aput-object v32, v0, v20

    aput-object v3, v0, v22

    aput-object v5, v0, v24

    aput-object v7, v0, v26

    aput-object v9, v0, v17

    aput-object v11, v0, v19

    aput-object v4, v0, v21

    aput-object v6, v0, v23

    aput-object v8, v0, v25

    aput-object v10, v0, v27

    aput-object v12, v0, v29

    aput-object v13, v0, v31

    aput-object v34, v0, v33

    aput-object v36, v0, v35

    aput-object v38, v0, v37

    aput-object v40, v0, v39

    aput-object v42, v0, v41

    aput-object v44, v0, v43

    aput-object v46, v0, v45

    aput-object v48, v0, v47

    const/16 v2, 0x16

    aput-object v49, v0, v2

    const/16 v2, 0x17

    aput-object v50, v0, v2

    const/16 v2, 0x18

    aput-object v1, v0, v2

    sput-object v0, Lcom/unicom/online/account/kernel/p;->B:[Lcom/unicom/online/account/kernel/p;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/unicom/online/account/kernel/p;->z:Ljava/lang/String;

    iput-object p4, p0, Lcom/unicom/online/account/kernel/p;->A:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/unicom/online/account/kernel/p;
    .locals 1

    const-class v0, Lcom/unicom/online/account/kernel/p;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/unicom/online/account/kernel/p;

    return-object p0
.end method

.method public static values()[Lcom/unicom/online/account/kernel/p;
    .locals 1

    sget-object v0, Lcom/unicom/online/account/kernel/p;->B:[Lcom/unicom/online/account/kernel/p;

    invoke-virtual {v0}, [Lcom/unicom/online/account/kernel/p;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/unicom/online/account/kernel/p;

    return-object v0
.end method
