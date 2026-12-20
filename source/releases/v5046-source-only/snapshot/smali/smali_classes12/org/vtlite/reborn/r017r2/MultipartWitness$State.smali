.class final Lorg/vtlite/reborn/r017r2/MultipartWitness$State;
.super Ljava/lang/Object;
.source "MultipartWitness.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/vtlite/reborn/r017r2/MultipartWitness;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "State"
.end annotation


# instance fields
.field agreement:I

.field ambiguous:Z

.field final body:Ljava/lang/Object;

.field call:Ljava/lang/Object;

.field declared:J

.field exchanges:I

.field follow:I

.field last:I

.field mediaExchanges:I

.field mode:I

.field nextDeclared:J

.field nextMode:I

.field nextProtocol:I

.field phase:I

.field protocol:I

.field recovery:I

.field redirect:I

.field writes:I


# direct methods
.method constructor <init>(Ljava/lang/Object;)V
    .registers 4

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->declared:J

    iput-wide v0, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->nextDeclared:J

    .line 19
    iput-object p1, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->body:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method completion(Ljava/lang/Object;J)V
    .registers 10

    .line 42
    iget v0, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->last:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_30

    iget-object v0, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->body:Ljava/lang/Object;

    if-eq p1, v0, :cond_a

    goto :goto_30

    .line 43
    :cond_a
    iget p1, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->phase:I

    const/4 v0, 0x1

    if-ne p1, v1, :cond_2d

    const-wide/16 v2, 0x0

    cmp-long p1, p2, v2

    if-gez p1, :cond_16

    goto :goto_2d

    .line 44
    :cond_16
    const/4 p1, 0x3

    iput p1, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->phase:I

    .line 45
    iget p1, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->mode:I

    if-ne p1, v0, :cond_2c

    iget-wide v4, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->declared:J

    cmp-long p1, v4, v2

    if-ltz p1, :cond_2c

    iget-wide v2, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->declared:J

    cmp-long p1, v2, p2

    if-nez p1, :cond_2a

    const/4 v1, 0x1

    :cond_2a
    iput v1, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->agreement:I

    .line 46
    :cond_2c
    return-void

    .line 43
    :cond_2d
    :goto_2d
    iput-boolean v0, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->ambiguous:Z

    return-void

    .line 42
    :cond_30
    :goto_30
    return-void
.end method

.method exchanged(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 13

    .line 21
    iget v0, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->exchanges:I

    # invokes: Lorg/vtlite/reborn/r017r2/MultipartWitness;->inc(I)I
    invoke-static {v0}, Lorg/vtlite/reborn/r017r2/MultipartWitness;->access$000(I)I

    move-result v0

    iput v0, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->exchanges:I

    .line 22
    const/4 v0, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-nez p1, :cond_f

    const/4 p1, 0x1

    goto :goto_16

    :cond_f
    iget-object v3, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->body:Ljava/lang/Object;

    if-ne p1, v3, :cond_15

    const/4 p1, 0x2

    goto :goto_16

    :cond_15
    const/4 p1, 0x3

    :goto_16
    iput p1, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->last:I

    .line 23
    iget p1, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->last:I

    if-eq p1, v1, :cond_1d

    return-void

    .line 24
    :cond_1d
    iget p1, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->mediaExchanges:I

    # invokes: Lorg/vtlite/reborn/r017r2/MultipartWitness;->inc(I)I
    invoke-static {p1}, Lorg/vtlite/reborn/r017r2/MultipartWitness;->access$000(I)I

    move-result p1

    iput p1, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->mediaExchanges:I

    .line 25
    iput p4, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->nextProtocol:I

    .line 26
    # invokes: Lorg/vtlite/reborn/r017r2/MultipartWitness;->length(Ljava/lang/String;)J
    invoke-static {p2}, Lorg/vtlite/reborn/r017r2/MultipartWitness;->access$100(Ljava/lang/String;)J

    move-result-wide v3

    iput-wide v3, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->nextDeclared:J

    .line 27
    const-string p1, "chunked"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    .line 28
    const/4 v3, 0x4

    const-wide/16 v4, 0x0

    if-ne p4, v1, :cond_4b

    if-eqz p3, :cond_3c

    if-eqz p1, :cond_4b

    .line 29
    :cond_3c
    iget-wide p3, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->nextDeclared:J

    cmp-long p1, p3, v4

    if-ltz p1, :cond_44

    const/4 v0, 0x1

    goto :goto_48

    :cond_44
    if-nez p2, :cond_47

    goto :goto_48

    :cond_47
    const/4 v0, 0x4

    :goto_48
    iput v0, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->nextMode:I

    goto :goto_63

    .line 30
    :cond_4b
    if-ne p4, v2, :cond_60

    .line 31
    iget-wide v6, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->nextDeclared:J

    cmp-long p4, v6, v4

    if-ltz p4, :cond_57

    if-nez p3, :cond_57

    const/4 v1, 0x1

    goto :goto_5d

    :cond_57
    if-nez p2, :cond_5c

    if-eqz p1, :cond_5c

    goto :goto_5d

    :cond_5c
    const/4 v1, 0x4

    :goto_5d
    iput v1, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->nextMode:I

    goto :goto_63

    .line 32
    :cond_60
    const/4 p1, 0x0

    iput p1, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->nextMode:I

    .line 33
    :goto_63
    return-void
.end method

.method packed()I
    .registers 8

    .line 48
    iget-boolean v0, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->ambiguous:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_d

    iget v0, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->mediaExchanges:I

    if-le v0, v1, :cond_b

    goto :goto_d

    :cond_b
    const/4 v0, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 v0, 0x1

    .line 49
    :goto_e
    iget v3, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->writes:I

    if-nez v3, :cond_15

    iget v3, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->nextMode:I

    goto :goto_17

    :cond_15
    iget v3, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->mode:I

    :goto_17
    iget v4, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->writes:I

    if-nez v4, :cond_1e

    iget v4, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->nextProtocol:I

    goto :goto_20

    :cond_1e
    iget v4, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->protocol:I

    .line 50
    :goto_20
    iget v5, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->writes:I

    if-nez v5, :cond_2c

    iget v5, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->mediaExchanges:I

    if-nez v5, :cond_2a

    const/4 v5, 0x0

    goto :goto_2e

    :cond_2a
    const/4 v5, 0x1

    goto :goto_2e

    :cond_2c
    iget v5, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->phase:I

    .line 51
    :goto_2e
    iget-object v6, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->call:Ljava/lang/Object;

    if-eqz v6, :cond_34

    const/4 v6, 0x1

    goto :goto_35

    :cond_34
    const/4 v6, 0x0

    .line 52
    :goto_35
    if-eqz v0, :cond_39

    const/4 v3, 0x0

    goto :goto_44

    :cond_39
    shl-int/lit8 v4, v4, 0x3

    or-int/2addr v3, v4

    shl-int/lit8 v4, v5, 0x5

    or-int/2addr v3, v4

    iget v4, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->agreement:I

    shl-int/lit8 v4, v4, 0x7

    or-int/2addr v3, v4

    :goto_44
    const/high16 v4, 0x40000000    # 2.0f

    or-int/2addr v3, v4

    .line 53
    if-eqz v6, :cond_4d

    iget v4, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->writes:I

    add-int/2addr v4, v1

    goto :goto_4e

    :cond_4d
    const/4 v4, 0x0

    :goto_4e
    shl-int/lit8 v4, v4, 0x9

    or-int/2addr v3, v4

    if-eqz v6, :cond_57

    iget v4, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->exchanges:I

    add-int/2addr v4, v1

    goto :goto_58

    :cond_57
    const/4 v4, 0x0

    :goto_58
    shl-int/lit8 v4, v4, 0xb

    or-int/2addr v3, v4

    .line 54
    if-eqz v6, :cond_61

    iget v4, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->follow:I

    add-int/2addr v4, v1

    goto :goto_62

    :cond_61
    const/4 v4, 0x0

    :goto_62
    shl-int/lit8 v4, v4, 0xd

    or-int/2addr v3, v4

    if-eqz v6, :cond_6b

    iget v4, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->redirect:I

    add-int/2addr v4, v1

    goto :goto_6c

    :cond_6b
    const/4 v4, 0x0

    :goto_6c
    shl-int/lit8 v4, v4, 0xf

    or-int/2addr v3, v4

    .line 55
    if-eqz v6, :cond_75

    iget v4, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->recovery:I

    add-int/2addr v4, v1

    goto :goto_76

    :cond_75
    const/4 v4, 0x0

    :goto_76
    shl-int/lit8 v1, v4, 0x11

    or-int/2addr v1, v3

    iget v3, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->last:I

    shl-int/lit8 v3, v3, 0x13

    or-int/2addr v1, v3

    if-eqz v0, :cond_82

    const/high16 v2, 0x200000

    :cond_82
    or-int v0, v1, v2

    .line 52
    return v0
.end method

.method writing(Ljava/lang/Object;)V
    .registers 7

    .line 35
    iget v0, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->last:I

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2b

    iget-object v0, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->body:Ljava/lang/Object;

    if-eq p1, v0, :cond_b

    goto :goto_2b

    .line 36
    :cond_b
    iget p1, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->writes:I

    # invokes: Lorg/vtlite/reborn/r017r2/MultipartWitness;->inc(I)I
    invoke-static {p1}, Lorg/vtlite/reborn/r017r2/MultipartWitness;->access$000(I)I

    move-result p1

    iput p1, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->writes:I

    .line 37
    iget p1, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->nextMode:I

    iput p1, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->mode:I

    iget p1, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->nextProtocol:I

    iput p1, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->protocol:I

    iget-wide v3, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->nextDeclared:J

    iput-wide v3, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->declared:J

    .line 38
    const/4 p1, 0x0

    iput p1, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->agreement:I

    iput v2, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->phase:I

    .line 39
    iget p1, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->writes:I

    if-le p1, v1, :cond_2a

    iput-boolean v1, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->ambiguous:Z

    .line 40
    :cond_2a
    return-void

    .line 35
    :cond_2b
    :goto_2b
    iget-object v0, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->body:Ljava/lang/Object;

    if-ne p1, v0, :cond_31

    iput-boolean v1, p0, Lorg/vtlite/reborn/r017r2/MultipartWitness$State;->ambiguous:Z

    :cond_31
    return-void
.end method
