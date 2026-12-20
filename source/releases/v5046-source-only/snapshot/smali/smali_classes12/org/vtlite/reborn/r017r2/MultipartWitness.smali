.class public final Lorg/vtlite/reborn/r017r2/MultipartWitness;
.super Ljava/lang/Object;
.source "MultipartWitness.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/vtlite/reborn/r017r2/MultipartWitness$State;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(I)I
    .registers 1

    .line 11
    invoke-static {p0}, Lorg/vtlite/reborn/r017r2/MultipartWitness;->inc(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(Ljava/lang/String;)J
    .registers 3

    .line 11
    invoke-static {p0}, Lorg/vtlite/reborn/r017r2/MultipartWitness;->length(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public static bind(Ljava/lang/Object;Lokhttp3/Request;)V
    .registers 4

    .line 83
    :try_start_0
    invoke-static {}, Lorg/vtlite/reborn/r017r2/MultipartWitness;->state()Lorg/vtlite/reborn/r017r2/MultipartWitness$State;

    move-result-object v0

    .line 84
    if-eqz v0, :cond_20

    if-eqz p0, :cond_20

    invoke-virtual {p1}, Lokhttp3/Request;->a()Lokhttp3/RequestBody;

    move-result-object p1

    iget-object v1, v0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->body:Ljava/lang/Object;

    if-eq p1, v1, :cond_11

    goto :goto_20

    .line 85
    :cond_11
    iget-object p1, v0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->call:Ljava/lang/Object;

    if-nez p1, :cond_18

    iput-object p0, v0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->call:Ljava/lang/Object;

    goto :goto_24

    .line 86
    :cond_18
    iget-object p1, v0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->call:Ljava/lang/Object;

    if-eq p1, p0, :cond_24

    const/4 p0, 0x1

    iput-boolean p0, v0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->ambiguous:Z
    :try_end_1f
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_1f} :catch_23
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_1f} :catch_21

    goto :goto_24

    .line 84
    :cond_20
    :goto_20
    return-void

    .line 87
    :catch_21
    move-exception p0

    goto :goto_24

    :catch_23
    move-exception p0

    :cond_24
    :goto_24
    nop

    .line 88
    return-void
.end method

.method public static complete(Lokhttp3/f0/f/RealInterceptorChain;Ljava/lang/Object;J)V
    .registers 6

    .line 111
    :try_start_0
    invoke-static {}, Lorg/vtlite/reborn/r017r2/MultipartWitness;->state()Lorg/vtlite/reborn/r017r2/MultipartWitness$State;

    move-result-object v0

    .line 112
    if-eqz v0, :cond_19

    iget-object v1, v0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->call:Ljava/lang/Object;

    if-eqz v1, :cond_19

    iget-object v1, v0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->call:Ljava/lang/Object;

    invoke-virtual {p0}, Lokhttp3/f0/f/RealInterceptorChain;->call()Lokhttp3/Call;

    move-result-object p0

    if-ne v1, p0, :cond_19

    invoke-virtual {v0, p1, p2, p3}, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->completion(Ljava/lang/Object;J)V
    :try_end_15
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_15} :catch_18
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_15} :catch_16

    goto :goto_19

    .line 113
    :catch_16
    move-exception p0

    goto :goto_19

    :catch_18
    move-exception p0

    :cond_19
    :goto_19
    nop

    .line 114
    return-void
.end method

.method public static exchange(Ljava/lang/Object;Lokhttp3/Request;Lokhttp3/Connection;)V
    .registers 7

    .line 91
    :try_start_0
    invoke-static {}, Lorg/vtlite/reborn/r017r2/MultipartWitness;->state()Lorg/vtlite/reborn/r017r2/MultipartWitness$State;

    move-result-object v0

    .line 92
    if-eqz v0, :cond_53

    iget-object v1, v0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->call:Ljava/lang/Object;

    if-ne v1, p0, :cond_53

    if-nez p0, :cond_d

    goto :goto_53

    .line 93
    :cond_d
    invoke-virtual {p1}, Lokhttp3/Request;->a()Lokhttp3/RequestBody;

    move-result-object p0

    .line 94
    iget-object v1, v0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->body:Ljava/lang/Object;

    const/4 v2, 0x0

    if-ne p0, v1, :cond_1d

    if-eqz p2, :cond_1d

    invoke-interface {p2}, Lokhttp3/Connection;->a()Lokhttp3/Protocol;

    move-result-object p2

    goto :goto_1e

    :cond_1d
    move-object p2, v2

    .line 95
    :goto_1e
    sget-object v1, Lokhttp3/Protocol;->HTTP_1_0:Lokhttp3/Protocol;

    if-eq p2, v1, :cond_38

    sget-object v1, Lokhttp3/Protocol;->HTTP_1_1:Lokhttp3/Protocol;

    if-ne p2, v1, :cond_27

    goto :goto_38

    .line 96
    :cond_27
    sget-object v1, Lokhttp3/Protocol;->HTTP_2:Lokhttp3/Protocol;

    if-eq p2, v1, :cond_36

    sget-object v1, Lokhttp3/Protocol;->H2_PRIOR_KNOWLEDGE:Lokhttp3/Protocol;

    if-ne p2, v1, :cond_30

    goto :goto_36

    :cond_30
    if-nez p2, :cond_34

    const/4 p2, 0x0

    goto :goto_39

    :cond_34
    const/4 p2, 0x3

    goto :goto_39

    :cond_36
    :goto_36
    const/4 p2, 0x2

    goto :goto_39

    .line 95
    :cond_38
    :goto_38
    const/4 p2, 0x1

    .line 97
    :goto_39
    iget-object v1, v0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->body:Ljava/lang/Object;

    if-ne p0, v1, :cond_44

    const-string v1, "Content-Length"

    invoke-virtual {p1, v1}, Lokhttp3/Request;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_45

    :cond_44
    move-object v1, v2

    .line 98
    :goto_45
    iget-object v3, v0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->body:Ljava/lang/Object;

    if-ne p0, v3, :cond_4f

    const-string v2, "Transfer-Encoding"

    invoke-virtual {p1, v2}, Lokhttp3/Request;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 97
    :cond_4f
    invoke-virtual {v0, p0, v1, v2, p2}, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->exchanged(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_52
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_52} :catch_56
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_52} :catch_54

    goto :goto_57

    .line 92
    :cond_53
    :goto_53
    return-void

    .line 99
    :catch_54
    move-exception p0

    goto :goto_57

    :catch_56
    move-exception p0

    :goto_57
    nop

    .line 100
    return-void
.end method

.method public static followUp(Ljava/lang/Object;Lokhttp3/Response;)V
    .registers 4

    .line 117
    :try_start_0
    invoke-static {}, Lorg/vtlite/reborn/r017r2/MultipartWitness;->state()Lorg/vtlite/reborn/r017r2/MultipartWitness$State;

    move-result-object v0

    .line 118
    if-eqz v0, :cond_3a

    iget-object v1, v0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->call:Ljava/lang/Object;

    if-ne v1, p0, :cond_3a

    if-nez p0, :cond_d

    goto :goto_3a

    .line 119
    :cond_d
    iget p0, v0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->follow:I

    invoke-static {p0}, Lorg/vtlite/reborn/r017r2/MultipartWitness;->inc(I)I

    move-result p0

    iput p0, v0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->follow:I

    .line 120
    invoke-virtual {p1}, Lokhttp3/Response;->d()I

    move-result p0

    .line 121
    const/16 p1, 0x12c

    if-eq p0, p1, :cond_31

    const/16 p1, 0x12d

    if-eq p0, p1, :cond_31

    const/16 p1, 0x12e

    if-eq p0, p1, :cond_31

    const/16 p1, 0x12f

    if-eq p0, p1, :cond_31

    const/16 p1, 0x133

    if-eq p0, p1, :cond_31

    const/16 p1, 0x134

    if-ne p0, p1, :cond_3e

    :cond_31
    iget p0, v0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->redirect:I

    invoke-static {p0}, Lorg/vtlite/reborn/r017r2/MultipartWitness;->inc(I)I

    move-result p0

    iput p0, v0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->redirect:I
    :try_end_39
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_39} :catch_3d
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_39} :catch_3b

    goto :goto_3e

    .line 118
    :cond_3a
    :goto_3a
    return-void

    .line 122
    :catch_3b
    move-exception p0

    goto :goto_3e

    :catch_3d
    move-exception p0

    :cond_3e
    :goto_3e
    nop

    .line 123
    return-void
.end method

.method private static inc(I)I
    .registers 2

    .line 58
    add-int/lit8 p0, p0, 0x1

    const/4 v0, 0x2

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method private static length(Ljava/lang/String;)J
    .registers 13

    .line 60
    const-wide/16 v0, -0x1

    if-eqz p0, :cond_43

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_43

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x13

    if-le v2, v3, :cond_13

    goto :goto_43

    .line 61
    :cond_13
    nop

    .line 62
    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    :goto_17
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_42

    .line 63
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v5

    add-int/lit8 v5, v5, -0x30

    .line 64
    if-ltz v5, :cond_41

    const/16 v6, 0x9

    if-gt v5, v6, :cond_41

    int-to-long v5, v5

    const-wide v7, 0x7fffffffffffffffL

    sub-long/2addr v7, v5

    const-wide/16 v9, 0xa

    div-long/2addr v7, v9

    cmp-long v11, v2, v7

    if-lez v11, :cond_38

    goto :goto_41

    .line 65
    :cond_38
    invoke-static {v2, v3}, Ljava/lang/Long;->signum(J)I

    mul-long v2, v2, v9

    add-long/2addr v2, v5

    .line 62
    add-int/lit8 v4, v4, 0x1

    goto :goto_17

    .line 64
    :cond_41
    :goto_41
    return-wide v0

    .line 67
    :cond_42
    return-wide v2

    .line 60
    :cond_43
    :goto_43
    return-wide v0
.end method

.method public static recover(Ljava/lang/Object;)V
    .registers 3

    .line 126
    :try_start_0
    invoke-static {}, Lorg/vtlite/reborn/r017r2/MultipartWitness;->state()Lorg/vtlite/reborn/r017r2/MultipartWitness$State;

    move-result-object v0

    .line 127
    if-eqz v0, :cond_18

    iget-object v1, v0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->call:Ljava/lang/Object;

    if-ne v1, p0, :cond_18

    if-eqz p0, :cond_18

    iget p0, v0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->recovery:I

    invoke-static {p0}, Lorg/vtlite/reborn/r017r2/MultipartWitness;->inc(I)I

    move-result p0

    iput p0, v0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->recovery:I
    :try_end_14
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_14} :catch_17
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_14} :catch_15

    goto :goto_18

    .line 128
    :catch_15
    move-exception p0

    goto :goto_18

    :catch_17
    move-exception p0

    :cond_18
    :goto_18
    nop

    .line 129
    return-void
.end method

.method public static register(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 71
    :try_start_0
    invoke-static {}, Lorg/vtlite/reborn/r017r2/MediaTrace;->multipartScope()Lorg/vtlite/reborn/r017r2/MediaTrace$Scope;

    move-result-object v0

    .line 72
    if-eqz v0, :cond_1f

    iget-object v1, v0, Lorg/vtlite/reborn/r017r2/MediaTrace$Scope;->call:Lcom/vk/api/sdk/okhttp/OkHttpPostCall;

    if-ne p0, v1, :cond_1f

    if-nez p1, :cond_d

    goto :goto_1f

    .line 73
    :cond_d
    iget-object p0, v0, Lorg/vtlite/reborn/r017r2/MediaTrace$Scope;->multipart:Lorg/vtlite/reborn/r017r2/MultipartWitness$State;

    if-nez p0, :cond_19

    new-instance p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;

    invoke-direct {p0, p1}, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;-><init>(Ljava/lang/Object;)V

    iput-object p0, v0, Lorg/vtlite/reborn/r017r2/MediaTrace$Scope;->multipart:Lorg/vtlite/reborn/r017r2/MultipartWitness$State;

    goto :goto_23

    .line 74
    :cond_19
    iget-object p0, v0, Lorg/vtlite/reborn/r017r2/MediaTrace$Scope;->multipart:Lorg/vtlite/reborn/r017r2/MultipartWitness$State;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->ambiguous:Z
    :try_end_1e
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_1e} :catch_22
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_1e} :catch_20

    goto :goto_23

    .line 72
    :cond_1f
    :goto_1f
    return-void

    .line 75
    :catch_20
    move-exception p0

    goto :goto_23

    :catch_22
    move-exception p0

    :goto_23
    nop

    .line 76
    return-void
.end method

.method public static start(Lokhttp3/f0/f/RealInterceptorChain;Ljava/lang/Object;)Z
    .registers 5

    .line 103
    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, Lorg/vtlite/reborn/r017r2/MultipartWitness;->state()Lorg/vtlite/reborn/r017r2/MultipartWitness$State;

    move-result-object v1

    .line 104
    if-eqz v1, :cond_22

    iget-object v2, v1, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->call:Ljava/lang/Object;

    if-eqz v2, :cond_22

    iget-object v2, v1, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->call:Ljava/lang/Object;

    invoke-virtual {p0}, Lokhttp3/f0/f/RealInterceptorChain;->call()Lokhttp3/Call;

    move-result-object p0

    if-ne v2, p0, :cond_22

    iget-object p0, v1, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->body:Ljava/lang/Object;

    if-eq p1, p0, :cond_18

    goto :goto_22

    .line 105
    :cond_18
    invoke-virtual {v1, p1}, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->writing(Ljava/lang/Object;)V

    .line 106
    iget p0, v1, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->last:I
    :try_end_1d
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1d} :catch_25
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_1d} :catch_23

    const/4 p1, 0x2

    if-ne p0, p1, :cond_21

    const/4 v0, 0x1

    :cond_21
    return v0

    .line 104
    :cond_22
    :goto_22
    return v0

    .line 107
    :catch_23
    move-exception p0

    goto :goto_26

    :catch_25
    move-exception p0

    :goto_26
    return v0
.end method

.method private static state()Lorg/vtlite/reborn/r017r2/MultipartWitness$State;
    .registers 1

    .line 78
    invoke-static {}, Lorg/vtlite/reborn/r017r2/MediaTrace;->multipartScope()Lorg/vtlite/reborn/r017r2/MediaTrace$Scope;

    move-result-object v0

    .line 79
    if-nez v0, :cond_8

    const/4 v0, 0x0

    goto :goto_a

    :cond_8
    iget-object v0, v0, Lorg/vtlite/reborn/r017r2/MediaTrace$Scope;->multipart:Lorg/vtlite/reborn/r017r2/MultipartWitness$State;

    :goto_a
    return-object v0
.end method
