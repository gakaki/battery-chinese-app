.class public Lc/t/m/g/m6;
.super Ljava/lang/Object;
.source "TML"


# static fields
.field public static final a:Landroid/location/Location;

.field public static b:Ljava/lang/String;

.field public static c:Z

.field public static d:Ljava/lang/String;

.field public static e:Z

.field public static f:Z

.field public static final g:[[D


# direct methods
.method public static constructor <clinit>()V
    .locals 34

    .line 1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 6
    new-instance v0, Landroid/location/Location;

    const-string v1, "EMPTY"

    invoke-direct {v0, v1}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    sput-object v0, Lc/t/m/g/m6;->a:Landroid/location/Location;

    const-string v0, ""

    .line 79
    sput-object v0, Lc/t/m/g/m6;->b:Ljava/lang/String;

    const/4 v0, 0x0

    .line 86
    sput-boolean v0, Lc/t/m/g/m6;->c:Z

    const-string v1, "default"

    .line 92
    sput-object v1, Lc/t/m/g/m6;->d:Ljava/lang/String;

    .line 98
    sput-boolean v0, Lc/t/m/g/m6;->e:Z

    .line 99
    sput-boolean v0, Lc/t/m/g/m6;->f:Z

    const/4 v1, 0x4

    .line 115
    new-array v2, v1, [D

    fill-array-data v2, :array_0

    new-array v3, v1, [D

    fill-array-data v3, :array_1

    new-array v4, v1, [D

    fill-array-data v4, :array_2

    new-array v5, v1, [D

    fill-array-data v5, :array_3

    new-array v6, v1, [D

    fill-array-data v6, :array_4

    new-array v7, v1, [D

    fill-array-data v7, :array_5

    new-array v8, v1, [D

    fill-array-data v8, :array_6

    new-array v9, v1, [D

    fill-array-data v9, :array_7

    new-array v10, v1, [D

    fill-array-data v10, :array_8

    new-array v11, v1, [D

    fill-array-data v11, :array_9

    new-array v12, v1, [D

    fill-array-data v12, :array_a

    new-array v13, v1, [D

    fill-array-data v13, :array_b

    new-array v14, v1, [D

    fill-array-data v14, :array_c

    new-array v15, v1, [D

    fill-array-data v15, :array_d

    const/16 v16, 0x0

    new-array v0, v1, [D

    fill-array-data v0, :array_e

    move-object/from16 v17, v0

    new-array v0, v1, [D

    fill-array-data v0, :array_f

    move-object/from16 v18, v0

    new-array v0, v1, [D

    fill-array-data v0, :array_10

    move-object/from16 v19, v0

    new-array v0, v1, [D

    fill-array-data v0, :array_11

    move-object/from16 v20, v0

    new-array v0, v1, [D

    fill-array-data v0, :array_12

    move-object/from16 v21, v0

    new-array v0, v1, [D

    fill-array-data v0, :array_13

    move-object/from16 v22, v0

    new-array v0, v1, [D

    fill-array-data v0, :array_14

    move-object/from16 v23, v0

    new-array v0, v1, [D

    fill-array-data v0, :array_15

    move-object/from16 v24, v0

    new-array v0, v1, [D

    fill-array-data v0, :array_16

    move-object/from16 v25, v0

    new-array v0, v1, [D

    fill-array-data v0, :array_17

    move-object/from16 v26, v0

    new-array v0, v1, [D

    fill-array-data v0, :array_18

    move-object/from16 v27, v0

    new-array v0, v1, [D

    fill-array-data v0, :array_19

    move-object/from16 v28, v0

    new-array v0, v1, [D

    fill-array-data v0, :array_1a

    move-object/from16 v29, v0

    new-array v0, v1, [D

    fill-array-data v0, :array_1b

    move-object/from16 v30, v0

    new-array v0, v1, [D

    fill-array-data v0, :array_1c

    move-object/from16 v31, v0

    new-array v0, v1, [D

    fill-array-data v0, :array_1d

    move-object/from16 v32, v0

    new-array v0, v1, [D

    fill-array-data v0, :array_1e

    const/16 v33, 0x4

    const/16 v1, 0x1f

    new-array v1, v1, [[D

    aput-object v2, v1, v16

    const/4 v2, 0x1

    aput-object v3, v1, v2

    const/4 v2, 0x2

    aput-object v4, v1, v2

    const/4 v2, 0x3

    aput-object v5, v1, v2

    aput-object v6, v1, v33

    const/4 v2, 0x5

    aput-object v7, v1, v2

    const/4 v2, 0x6

    aput-object v8, v1, v2

    const/4 v2, 0x7

    aput-object v9, v1, v2

    const/16 v2, 0x8

    aput-object v10, v1, v2

    const/16 v2, 0x9

    aput-object v11, v1, v2

    const/16 v2, 0xa

    aput-object v12, v1, v2

    const/16 v2, 0xb

    aput-object v13, v1, v2

    const/16 v2, 0xc

    aput-object v14, v1, v2

    const/16 v2, 0xd

    aput-object v15, v1, v2

    const/16 v2, 0xe

    aput-object v17, v1, v2

    const/16 v2, 0xf

    aput-object v18, v1, v2

    const/16 v2, 0x10

    aput-object v19, v1, v2

    const/16 v2, 0x11

    aput-object v20, v1, v2

    const/16 v2, 0x12

    aput-object v21, v1, v2

    const/16 v2, 0x13

    aput-object v22, v1, v2

    const/16 v2, 0x14

    aput-object v23, v1, v2

    const/16 v2, 0x15

    aput-object v24, v1, v2

    const/16 v2, 0x16

    aput-object v25, v1, v2

    const/16 v2, 0x17

    aput-object v26, v1, v2

    const/16 v2, 0x18

    aput-object v27, v1, v2

    const/16 v2, 0x19

    aput-object v28, v1, v2

    const/16 v2, 0x1a

    aput-object v29, v1, v2

    const/16 v2, 0x1b

    aput-object v30, v1, v2

    const/16 v2, 0x1c

    aput-object v31, v1, v2

    const/16 v2, 0x1d

    aput-object v32, v1, v2

    const/16 v2, 0x1e

    aput-object v0, v1, v2

    sput-object v1, Lc/t/m/g/m6;->g:[[D

    return-void

    :array_0
    .array-data 8
        0x403ee3f1d81f1066L    # 30.890409
        0x405e741322f27350L    # 121.813668
        0x403ee4a0e410b631L    # 30.89308
        0x405e743c536d655eL    # 121.816182
    .end array-data

    :array_1
    .array-data 8
        0x403680dbbe0157efL    # 22.503353
        0x405c78f5771001d6L    # 113.889982
        0x4036816fc9bc7714L    # 22.505612
        0x405c791e321a2e7fL    # 113.892468
    .end array-data

    :array_2
    .array-data 8
        0x40373032fcac8e69L    # 23.188278
        0x405c65e20ccff21bL    # 113.591922
        0x403731290257c915L    # 23.192032
        0x405c66281fd9ba1bL    # 113.596199
    .end array-data

    :array_3
    .array-data 8
        0x4037187a4a48f96eL    # 23.095616
        0x405c574c6a3bddfdL    # 113.364039
        0x403719436b8f9b13L    # 23.098685
        0x405c57813879c411L    # 113.367262
    .end array-data

    :array_4
    .array-data 8
        0x403718e1d6494d51L    # 23.097196
        0x405c54b27cbf6e3fL    # 113.323394
        0x403719f2990f301fL    # 23.101358
        0x405c54dc8754f377L    # 113.32596
    .end array-data

    :array_5
    .array-data 8
        0x403e90a89fc6da45L    # 30.565073
        0x4059fcd93c46d82cL    # 103.950759
        0x403e952a62aa1944L    # 30.582678
        0x4059fd796bfca85dL    # 103.960536
    .end array-data

    :array_6
    .array-data 8
        0x403f648ffb8b2639L    # 31.392822
        0x405e5ebaade657b8L    # 121.480144
        0x403f65bd72bcb5feL    # 31.397422
        0x405e5f0157eed45fL    # 121.484457
    .end array-data

    :array_7
    .array-data 8
        0x4043c0a444178705L    # 39.505013
        0x405d1a2deca2552aL    # 116.409053
        0x4043c20bed740c41L    # 39.515989
        0x405d1b2d38476f2aL    # 116.424635
    .end array-data

    :array_8
    .array-data 8
        0x40368d65a14488c6L    # 22.552332
        0x405c873854046413L    # 114.112813
        0x40368de3864cb5bbL    # 22.554253
        0x405c875aa2e3c537L    # 114.114907
    .end array-data

    :array_9
    .array-data 8
        0x403686cf850df15aL    # 22.526604
        0x405c7cc1d29dc726L    # 113.94933
        0x403688867ad8e432L    # 22.533302
        0x405c7d2817763e4bL    # 113.955572
    .end array-data

    :array_a
    .array-data 8
        0x4043f44fb97bb731L    # 39.908683
        0x405d1d2a30553261L    # 116.4557
        0x4043f51f70de8f6dL    # 39.915022
        0x405d1d8986fcdee3L    # 116.461519
    .end array-data

    :array_b
    .array-data 8
        0x4036874fc610f0e9L    # 22.528561
        0x405c876a593a2df9L    # 114.115866
        0x403688bbc2b94d94L    # 22.534115
        0x405c87b5cbff4773L    # 114.120471
    .end array-data

    :array_c
    .array-data 8
        0x4043f656ffc115dfL    # 39.92453
        0x405d1656eefa1e3fL    # 116.349056
        0x4043f6aa64c2f838L    # 39.927075
        0x405d167c30d306a3L    # 116.35133
    .end array-data

    :array_d
    .array-data 8
        0x40372fd912556d1aL    # 23.186906
        0x405c54f5b1c86488L    # 113.327496
        0x4037304f09528f19L    # 23.188706
        0x405c551b0ccbc05dL    # 113.329776
    .end array-data

    :array_e
    .array-data 8
        0x4036879a2834d270L    # 22.529696
        0x405c82db4cc25072L    # 114.044635
        0x40368b72f76e6107L    # 22.544723
        0x405c84087ca643ccL    # 114.063018
    .end array-data

    :array_f
    .array-data 8
        0x4043f4ce24bba12bL    # 39.912541
        0x405d0929d8409e56L    # 116.143179
        0x4043f6a2c2374795L    # 39.926842
        0x405d0a60fa15db34L    # 116.162169
    .end array-data

    :array_10
    .array-data 8
        0x40368de492bc2fc7L    # 22.554269
        0x405c7da46e08f217L    # 113.963161
        0x40368f0121682f94L    # 22.558611
        0x405c7df53825e13bL    # 113.968092
    .end array-data

    :array_11
    .array-data 8
        0x4043f4f416bdb1a7L    # 39.913699
        0x405d1c12c27a6373L    # 116.438645
        0x4043f5530ced4e4dL    # 39.916597
        0x405d1c48626f60e1L    # 116.441918
    .end array-data

    :array_12
    .array-data 8
        0x4036862e90364389L    # 22.524148
        0x405c7f2c8c5004fbL    # 113.987094
        0x403686e82949a565L    # 22.52698
        0x405c7f7995ee136eL    # 113.991796
    .end array-data

    :array_13
    .array-data 8
        0x40369a6f71a7e308L    # 22.603263
        0x405c81917939a7c1L    # 114.024504
        0x40369d5a294141eaL    # 22.614657
        0x405c822c343b70efL    # 114.033948
    .end array-data

    :array_14
    .array-data 8
        0x40368a88ce703afbL    # 22.54115
        0x405c85302f72b453L    # 114.081066
        0x40368b53e707e176L    # 22.544249
        0x405c856df3f96180L    # 114.084836
    .end array-data

    :array_15
    .array-data 8
        0x40368a573215fcc2L    # 22.540393
        0x405c7d083558a761L    # 113.953626
        0x40368b2389720429L    # 22.543511
        0x405c7d559b3d07c8L    # 113.95835
    .end array-data

    :array_16
    .array-data 8
        0x403699c94f69ca9fL    # 22.600728
        0x405c879131ec0b56L    # 114.118237
        0x40369a86d71f3626L    # 22.60362
        0x405c87c46d82ba5aL    # 114.121364
    .end array-data

    :array_17
    .array-data 8
        0x4043fdd790752daaL    # 39.983141
        0x405d139b8023a6ceL    # 116.306366
        0x4043fe158750c1b9L    # 39.985032
        0x405d13c3265add9cL    # 116.308786
    .end array-data

    :array_18
    .array-data 8
        0x40368a21ea359360L    # 22.53958
        0x405c7bbf8fcd67fdL    # 113.933567
        0x40368a8e71476af9L    # 22.541236
        0x405c7be086bdf4c3L    # 113.935579
    .end array-data

    :array_19
    .array-data 8
        0x403685322f2734f8L    # 22.520297
        0x405c7b96e9bbf0dcL    # 113.931086
        0x403687e8dda48b65L    # 22.530897
        0x405c7c3d4f15e7c9L    # 113.941242
    .end array-data

    :array_1a
    .array-data 8
        0x403c323bcd35a858L    # 28.196225
        0x405c3701f75104d5L    # 112.859495
        0x403c33777d0f1f58L    # 28.201042
        0x405c373461309c80L    # 112.862572
    .end array-data

    :array_1b
    .array-data 8
        0x4037196a26e54717L    # 23.099276
        0x405c54b76709fa55L    # 113.323694
        0x403719d93c46d82cL    # 23.100971
        0x405c54d4a1ad6452L    # 113.325478
    .end array-data

    :array_1c
    .array-data 8
        0x404404b25b317efeL    # 40.036693
        0x405d1143aa79bbaeL    # 116.269755
        0x40440599dcb5781cL    # 40.043758
        0x405d11c1b54195cdL    # 116.277448
    .end array-data

    :array_1d
    .array-data 8
        0x40367cee8d10f51bL    # 22.488015
        0x405c7838ac18f81fL    # 113.878459
        0x40369258b3f63c32L    # 22.571666
        0x405c7e050374ff86L    # 113.969056
    .end array-data

    :array_1e
    .array-data 8
        0x4043c6f6837f7be1L    # 39.554398
        0x405d2d621fafc8b0L    # 116.709114
        0x4043c9ab4b72c519L    # 39.57554
        0x405d2ece67d77faeL    # 116.731348
    .end array-data
.end method

.method public static a(I)Ljava/lang/String;
    .locals 4

    .line 18
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 19
    invoke-static {}, Lc/t/m/g/l8;->a()Ljava/util/HashMap;

    move-result-object v1

    const-string v2, "https"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    .line 20
    sget-object v1, Lc/t/m/g/d4;->h:Ljava/lang/String;

    sput-object v1, Lc/t/m/g/l7;->a:Ljava/lang/String;

    .line 22
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "url: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "getRsaUrl"

    invoke-static {v3, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "?rsa=1&c=1&mars="

    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 29
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "geoUrl"

    invoke-static {v1, p0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static a(III)Ljava/lang/String;
    .locals 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2
    invoke-static {}, Lc/t/m/g/l8;->a()Ljava/util/HashMap;

    move-result-object v1

    const-string v2, "https"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 4
    const-string v1, "s"

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    const-string v2, "http"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 5
    sget-boolean v2, Lc/t/m/g/m6;->e:Z

    if-eqz v2, :cond_1

    .line 6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "://lbs.map.iot.wechatpay.cn/loc"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 8
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "://lbs.map.qq.com/loc"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 10
    :goto_1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getUrl fun_d url: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "NATIVE_TEST"

    invoke-static {v3, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    :cond_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "?c="

    .line 13
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "&mars="

    .line 15
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "&obs="

    .line 16
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 17
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
