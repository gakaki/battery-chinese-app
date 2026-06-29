.class public Lcom/mtxny/ibms/BMSBottomFragment2;
.super Landroidx/fragment/app/Fragment;
.source "BMSBottomFragment2.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/BMSBottomFragment2$EditTextChangeListener;,
        Lcom/mtxny/ibms/BMSBottomFragment2$CheckEditForButton;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 43

    move-object/from16 v0, p0

    move-object/from16 v1, p0

    .line 43
    invoke-super/range {p0 .. p1}, Landroidx/fragment/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 48
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const v3, 0x7f0900ef

    invoke-virtual {v2, v3}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Landroid/widget/TextView;

    .line 51
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const v3, 0x7f0902c8

    invoke-virtual {v2, v3}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Landroid/widget/EditText;

    move-object v2, v13

    .line 52
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    const v4, 0x7f0902cc

    invoke-virtual {v3, v4}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Landroid/widget/EditText;

    move-object v4, v11

    .line 53
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    const v5, 0x7f0902d0

    invoke-virtual {v3, v5}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Landroid/widget/EditText;

    move-object v6, v9

    .line 54
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    const v5, 0x7f0902d4

    invoke-virtual {v3, v5}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Landroid/widget/EditText;

    move-object v8, v7

    .line 55
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    const v5, 0x7f0902d8

    invoke-virtual {v3, v5}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Landroid/widget/EditText;

    move-object v10, v5

    .line 56
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    const v12, 0x7f0902dc

    invoke-virtual {v3, v12}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    move-object v12, v3

    .line 57
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v14

    move-object/from16 p1, v3

    const v3, 0x7f0902e0

    invoke-virtual {v14, v3}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    move-object v14, v3

    move-object/from16 v17, v3

    .line 58
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    move-object/from16 v19, v5

    const v5, 0x7f0902e4

    invoke-virtual {v3, v5}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Landroid/widget/EditText;

    move-object/from16 v16, v5

    .line 59
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    move-object/from16 v21, v5

    const v5, 0x7f0902e8

    invoke-virtual {v3, v5}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Landroid/widget/EditText;

    move-object/from16 v18, v5

    .line 60
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    move-object/from16 v23, v5

    const v5, 0x7f0902b5

    invoke-virtual {v3, v5}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Landroid/widget/EditText;

    move-object/from16 v20, v5

    .line 61
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    move-object/from16 v25, v5

    const v5, 0x7f0902b9

    invoke-virtual {v3, v5}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Landroid/widget/EditText;

    move-object/from16 v22, v5

    .line 62
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    move-object/from16 v26, v5

    const v5, 0x7f0902bd

    invoke-virtual {v3, v5}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Landroid/widget/EditText;

    move-object/from16 v24, v5

    .line 68
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    move-object/from16 v27, v5

    const v5, 0x7f0902c9

    invoke-virtual {v3, v5}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    move-object/from16 v5, p1

    move-object/from16 v28, v1

    move-object/from16 v1, v17

    .line 69
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v5

    move-object/from16 v17, v7

    const v7, 0x7f0902cd

    invoke-virtual {v5, v7}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    move-object/from16 v29, v6

    move-object/from16 v30, v8

    move-object/from16 v31, v10

    move-object/from16 v7, v19

    move-object/from16 v6, v25

    move-object/from16 v8, v26

    move-object/from16 v10, v27

    move-object/from16 v26, v3

    move-object/from16 v27, v4

    move-object/from16 v3, v21

    move-object/from16 v4, v23

    move-object/from16 v42, v2

    move-object/from16 v2, p1

    move-object/from16 p1, v42

    .line 70
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v7

    move-object/from16 v21, v9

    const v9, 0x7f0902d1

    invoke-virtual {v7, v9}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    move-object/from16 v32, v5

    move-object/from16 v9, v17

    move-object/from16 v5, v19

    .line 71
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v9

    move-object/from16 v19, v11

    const v11, 0x7f0902d5

    invoke-virtual {v9, v11}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    move-object/from16 v33, v7

    move-object/from16 v7, v17

    move-object/from16 v11, v21

    .line 72
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v11

    move-object/from16 v17, v13

    const v13, 0x7f0902d9

    invoke-virtual {v11, v13}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    move-object/from16 v34, v9

    move-object/from16 v13, v19

    move-object/from16 v9, v21

    .line 73
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v13

    move-object/from16 v21, v15

    const v15, 0x7f0902dd

    invoke-virtual {v13, v15}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v13

    check-cast v13, Landroid/widget/TextView;

    move-object/from16 v35, v11

    move-object/from16 v15, v17

    move-object/from16 v11, v19

    .line 74
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v15

    move-object/from16 v36, v12

    const v12, 0x7f0902e1

    invoke-virtual {v15, v12}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v12

    move-object v15, v12

    check-cast v15, Landroid/widget/TextView;

    move-object/from16 v37, v13

    move-object/from16 v13, v17

    move-object/from16 v12, v21

    move-object/from16 v38, v14

    .line 75
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v14

    move-object/from16 v39, v15

    const v15, 0x7f0902e5

    invoke-virtual {v14, v15}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v14

    move-object/from16 v17, v14

    check-cast v17, Landroid/widget/TextView;

    .line 76
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v14

    const v15, 0x7f0902e9

    invoke-virtual {v14, v15}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v14

    move-object/from16 v19, v14

    check-cast v19, Landroid/widget/TextView;

    .line 77
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v14

    const v15, 0x7f0902b6

    invoke-virtual {v14, v15}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v14

    move-object/from16 v21, v14

    check-cast v21, Landroid/widget/TextView;

    .line 78
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v14

    const v15, 0x7f0902ba

    invoke-virtual {v14, v15}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v14

    move-object/from16 v23, v14

    check-cast v23, Landroid/widget/TextView;

    .line 79
    invoke-virtual/range {p0 .. p0}, Lcom/mtxny/ibms/BMSBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v14

    const v15, 0x7f0902be

    invoke-virtual {v14, v15}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v14

    move-object/from16 v25, v14

    check-cast v25, Landroid/widget/TextView;

    .line 85
    new-instance v14, Lcom/mtxny/ibms/BMSBottomFragment2$1;

    invoke-direct {v14, v0, v13}, Lcom/mtxny/ibms/BMSBottomFragment2$1;-><init>(Lcom/mtxny/ibms/BMSBottomFragment2;Landroid/widget/EditText;)V

    invoke-virtual {v13, v14}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 99
    new-instance v14, Lcom/mtxny/ibms/BMSBottomFragment2$2;

    invoke-direct {v14, v0, v11}, Lcom/mtxny/ibms/BMSBottomFragment2$2;-><init>(Lcom/mtxny/ibms/BMSBottomFragment2;Landroid/widget/EditText;)V

    invoke-virtual {v11, v14}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 115
    new-instance v14, Lcom/mtxny/ibms/BMSBottomFragment2$3;

    invoke-direct {v14, v0, v9}, Lcom/mtxny/ibms/BMSBottomFragment2$3;-><init>(Lcom/mtxny/ibms/BMSBottomFragment2;Landroid/widget/EditText;)V

    invoke-virtual {v9, v14}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 130
    new-instance v14, Lcom/mtxny/ibms/BMSBottomFragment2$4;

    invoke-direct {v14, v0, v7}, Lcom/mtxny/ibms/BMSBottomFragment2$4;-><init>(Lcom/mtxny/ibms/BMSBottomFragment2;Landroid/widget/EditText;)V

    invoke-virtual {v7, v14}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 147
    new-instance v14, Lcom/mtxny/ibms/BMSBottomFragment2$5;

    invoke-direct {v14, v0, v5}, Lcom/mtxny/ibms/BMSBottomFragment2$5;-><init>(Lcom/mtxny/ibms/BMSBottomFragment2;Landroid/widget/EditText;)V

    invoke-virtual {v5, v14}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 162
    new-instance v14, Lcom/mtxny/ibms/BMSBottomFragment2$6;

    invoke-direct {v14, v0, v2}, Lcom/mtxny/ibms/BMSBottomFragment2$6;-><init>(Lcom/mtxny/ibms/BMSBottomFragment2;Landroid/widget/EditText;)V

    invoke-virtual {v2, v14}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 179
    new-instance v14, Lcom/mtxny/ibms/BMSBottomFragment2$7;

    invoke-direct {v14, v0, v1}, Lcom/mtxny/ibms/BMSBottomFragment2$7;-><init>(Lcom/mtxny/ibms/BMSBottomFragment2;Landroid/widget/EditText;)V

    invoke-virtual {v1, v14}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 195
    new-instance v14, Lcom/mtxny/ibms/BMSBottomFragment2$8;

    invoke-direct {v14, v0, v3}, Lcom/mtxny/ibms/BMSBottomFragment2$8;-><init>(Lcom/mtxny/ibms/BMSBottomFragment2;Landroid/widget/EditText;)V

    invoke-virtual {v3, v14}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 211
    new-instance v14, Lcom/mtxny/ibms/BMSBottomFragment2$9;

    invoke-direct {v14, v0, v4}, Lcom/mtxny/ibms/BMSBottomFragment2$9;-><init>(Lcom/mtxny/ibms/BMSBottomFragment2;Landroid/widget/EditText;)V

    invoke-virtual {v4, v14}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 228
    new-instance v14, Lcom/mtxny/ibms/BMSBottomFragment2$10;

    invoke-direct {v14, v0, v6}, Lcom/mtxny/ibms/BMSBottomFragment2$10;-><init>(Lcom/mtxny/ibms/BMSBottomFragment2;Landroid/widget/EditText;)V

    invoke-virtual {v6, v14}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 243
    new-instance v14, Lcom/mtxny/ibms/BMSBottomFragment2$11;

    invoke-direct {v14, v0, v8}, Lcom/mtxny/ibms/BMSBottomFragment2$11;-><init>(Lcom/mtxny/ibms/BMSBottomFragment2;Landroid/widget/EditText;)V

    invoke-virtual {v8, v14}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 260
    new-instance v14, Lcom/mtxny/ibms/BMSBottomFragment2$12;

    invoke-direct {v14, v0, v10}, Lcom/mtxny/ibms/BMSBottomFragment2$12;-><init>(Lcom/mtxny/ibms/BMSBottomFragment2;Landroid/widget/EditText;)V

    invoke-virtual {v10, v14}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 285
    new-instance v14, Lcom/mtxny/ibms/BMSBottomFragment2$CheckEditForButton;

    invoke-direct {v14, v0, v12}, Lcom/mtxny/ibms/BMSBottomFragment2$CheckEditForButton;-><init>(Lcom/mtxny/ibms/BMSBottomFragment2;Landroid/widget/TextView;)V

    const/16 v12, 0xc

    new-array v12, v12, [Landroid/widget/EditText;

    const/4 v15, 0x0

    aput-object v13, v12, v15

    const/4 v13, 0x1

    aput-object v11, v12, v13

    const/4 v11, 0x2

    aput-object v9, v12, v11

    const/4 v9, 0x3

    aput-object v7, v12, v9

    const/4 v7, 0x4

    aput-object v5, v12, v7

    const/4 v5, 0x5

    aput-object v2, v12, v5

    const/4 v2, 0x6

    aput-object v1, v12, v2

    const/4 v1, 0x7

    aput-object v3, v12, v1

    const/16 v1, 0x8

    aput-object v4, v12, v1

    const/16 v1, 0x9

    aput-object v6, v12, v1

    const/16 v1, 0xa

    aput-object v8, v12, v1

    const/16 v1, 0xb

    aput-object v10, v12, v1

    .line 288
    invoke-virtual {v14, v12}, Lcom/mtxny/ibms/BMSBottomFragment2$CheckEditForButton;->addEditText([Landroid/widget/EditText;)V

    .line 294
    new-instance v1, Lcom/mtxny/ibms/BMSBottomFragment2$13;

    move-object v0, v1

    move-object/from16 v2, p1

    move-object/from16 v41, v1

    move-object/from16 v40, v14

    move-object/from16 v3, v26

    move-object/from16 v4, v27

    move-object/from16 v1, v28

    move-object/from16 v6, v29

    move-object/from16 v8, v30

    move-object/from16 v10, v31

    move-object/from16 v5, v32

    move-object/from16 v7, v33

    move-object/from16 v9, v34

    move-object/from16 v11, v35

    move-object/from16 v12, v36

    move-object/from16 v13, v37

    move-object/from16 v14, v38

    move-object/from16 v15, v39

    invoke-direct/range {v0 .. v25}, Lcom/mtxny/ibms/BMSBottomFragment2$13;-><init>(Lcom/mtxny/ibms/BMSBottomFragment2;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/TextView;)V

    move-object/from16 v0, v40

    move-object/from16 v1, v41

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/BMSBottomFragment2$CheckEditForButton;->setListener(Lcom/mtxny/ibms/BMSBottomFragment2$EditTextChangeListener;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 23
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0027

    const/4 v0, 0x0

    .line 30
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method
