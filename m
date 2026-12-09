Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 628F9606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 22:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vA/82OuX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F2B8E112736;
	Wed,  9 Dec 2026 22:15:11 +0000 (UTC)
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com
 [209.85.161.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9560A10ECB5
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 22:15:05 +0000 (UTC)
Received: by mail-oo1-f53.google.com with SMTP id
 006d021491bc7-71ac8129d95so72493eaf.2
 for <amd-gfx@lists.freedesktop.org>; Wed, 09 Dec 2026 14:15:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796854505; cv=none;
 d=google.com; s=arc-20260327;
 b=HClZ36fzUu6YNx1PnprSDWA2xSqSAIOLKdZ3vaUhrTcD6ZBAZEcRIpzf23aEtQ+jpy
 F+Wk5j/grHUzxed0/Za39rTBati2oaxfFWg7iV1L8Ojhvbb+2K28ocwvNu5bcUY4cLFz
 WEPi1odZtVRd9ijnUzHYcJYhIgLmfurtjLWcIOX/7ga6POvTEVZwBeT8W/J6QnaM3d50
 TNpbn/Ulhdm/TZYIRPpYXeUgJF7D3rcO8nmNXoNy48L3wNb9tv/Sv1MKlSmDxJcTk/Cv
 KaivpmCozdIKrhW+kaB/PhojNBNRbPeg4V7nWbCJv2347l+5i5ueDdL4fZA3IY2GexZ/
 9KlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=sUmR51R0gJO99XUNuwD3kG4AQoXHiF7MBP0sMzhOkco=;
 fh=wB38cO7O3dA/EXJv7kNztzII7psFqoNcT91ZP+pNfYI=;
 b=Yl78O3gnWPwgBRXV1hlDAfiz2OkCQEZXE4HG+cNa34GwGe2ukUci3yzXdfWW8bMqt+
 SEX0liHnBGfUNDn584PgP3spR12J3kPdKOVQxJyh+us7zFCy+vhYXOCvD74uMLKSndMW
 kozuuhyjwZJEbZT1eI8c0gC07AlDW3+V8iqkhpNNe6rFj4WIQEbSTE43JwnYrrJkudk+
 t72+Baw7JTqfMdLRbfYe/9LKrTg7JwPOJzcB4IWErAgrmBvCNYAgaXTmCoNBXCsAgRY/
 iXy2iSUi1v4PlA9Ethd6LQpR/IVfCNoyp7sKwApUyIoSBHsCviLsbKRrChCvp6nyq9Bs
 Y4Xg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796854505; x=1797459305; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sUmR51R0gJO99XUNuwD3kG4AQoXHiF7MBP0sMzhOkco=;
 b=vA/82OuXeuEY1Y0dm/F3p1h96y94vPNnmcR/xJZ4LJjNx/fauyeHQnRpqP7bIBZ396
 t0TbU2PTuRkTjHuOn+xmeNsqVCOofQlAnjBtDKKoIEkIlk5NkMsKwdHclbNle9WFLY5O
 cq30WaGu+bUVY6pM//646PpvgulbT1pFb0Bv34p/IM+bVaPvHKo45lNMwGDAQ6Qy2nAm
 3mwVtX+HTJKUjb3p1A8w11jaMG795I+DswRZYx+jF0bpgYAJr7XpnYho4ivQM98hBUmg
 DE750nkP3ggDPvCMsAvyv5Rl4W1q0JrD6HXPBNitJoXGf7wyoxtf0DY3Ksla4e0Ktfuk
 2WPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796854505; x=1797459305;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sUmR51R0gJO99XUNuwD3kG4AQoXHiF7MBP0sMzhOkco=;
 b=ea4GbzqDqnophhACD0bdsQiW1OSSwXEks1v9FgDzhJ9oASS06z+SNVwoJ5LZ8ikHNd
 iJYo+5E3bs3zO7bjTKGlmST7K/4bv9m3N3zukwdgoKIsW5BSi27KUpiDf4ICqIBHkNE0
 WQG8hIzJ0pdTGJDHTuwgyTroiSW41SUOGtEkIpH0W02x9bk+2YK1qWAYVgHAqpcuRiLH
 HYV5SJOH80hxo7eTAOnrK537VEiEms7CQD8qrM/W0yKJj3MW4sCtAwQDzSGPIth+BVMB
 dA65OVMtRAj0gAdLfG+kGyxy54ooG3+84pCWpE8luKIgaOk1WUDe7PN3VJhVUVwJc7JA
 fPOg==
X-Gm-Message-State: APuU4Z+SBDE5gKpIXywYfnqnMcYRrP6it186sIFvDFNfDFVe5DAXqWtH
 3SyE4iwfMAZcq0zpvJfZHAoZ0u2zfrbj0EwwtYEwkUgFV4ufZfT3bJiqEn2T9AJaSR/2B5DovHr
 s1aN/2+B9gyIP5aITIhe/oEeEHZyQIGHykg==
X-Gm-Gg: AZFdTZdtAs8jAAVAvXhvgO4u48SnUZx6fVHZ1YRUxz2sIP0o8Sitiv9Ql9B7Ckk30sN
 jPEMVfN++9DSaIsHlXCdTizFRbhxe5rV8HO6z4Wyv4g+mkJcD25tjBA2MRymdtXcYgbOstS8+Oy
 3jfV7TTuI/Xv9P2WH3uMEMkg4cB2tAcV19KwAdkt6yALVzkqd2zFATxijxDRbRMzEdGCn1ZUuow
 ylwBgVS9h1rkPV97rH3ofkWwENOVhc8hr3qpjVIrqHefqfw7o0BuqXWB0R2J7hxVePXr5xy7Ae3
 P9CEZ3UYla+t7BKrtlrrG2+AkOSEhcFg0bYs3pPcifURMj48R0aifZFJMswdzyVcI6eTqrurH3J
 Qeuxb6WHzZFrbH4p9564DoKoVmC6e824Nu5JdsHxkIFwf9zO4h2T2d9/4sRnnDv3/HcPK5hrVw/
 Arh+Oef3awTvM71SE82kq3t0TxJBeLT5ISWH5s8O0GTe/ma3uro5z9iS8sCwM=
X-Received: by 2002:a05:6820:3399:10b0:71c:279f:c8b7 with SMTP id
 006d021491bc7-71c30a1e115mr2500519eaf.0.1796854504810; Wed, 09 Dec 2026
 14:15:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117072353.537506-1-Prike.Liang@amd.com>
In-Reply-To: <20261117072353.537506-1-Prike.Liang@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Wed, 9 Dec 2026 17:14:51 -0500
X-Gm-Features: Aa3M54plRPE2sdqp6QXhR29_qd-nDUMN1MhGOcbs_dxhXn0KTpYhRpaQg0yK8Xg
Message-ID: <CADnq5_Mj-RrJhXD6WNHG2oTwZw-wFCRtAKhHmJ8m1b5S+qXkxQ@mail.gmail.com>
Subject: Re: [PATCH RESEND 1/4] drm/amdgpu: add UAPI for user queue query
 status
To: Prike Liang <Prike.Liang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, Alexander.Deucher@amd.com, 
 Christian.Koenig@amd.com, Pierre-eric.Pelloux-prayer@amd.com, 
 Sunil Khatri <sunil.khatri@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 17, 2026 at 2:24=E2=80=AFAM Prike Liang <Prike.Liang@amd.com> w=
rote:
>
> From: Alex Deucher <alexander.deucher@amd.com>
>
> Add an API to query whether a queue is broken because it is hung or
> VRAM has been lost. Report either condition through a single BROKEN flag.
>
> Reviewed-by: Christian K=C3=B6nig <christian.koenig@amd.com>
> Reviewed-by: Sunil Khatri <sunil.khatri@amd.com>
> Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
> Reviewed-by: Prike Liang <Prike.Liang@amd.com>

I think just squash all these patches into two.  One to add the UAPI
and one for the implementation.  You did most of the work so feel free
to take ownership of the patches.  Include a link the the proposed
mesa and libdrm changes and you can add:
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>

> ---
>  include/uapi/drm/amdgpu_drm.h | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>
> diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.=
h
> index 29009f6aabde..a1da2833610f 100644
> --- a/include/uapi/drm/amdgpu_drm.h
> +++ b/include/uapi/drm/amdgpu_drm.h
> @@ -340,6 +340,7 @@ union drm_amdgpu_ctx {
>  /* user queue IOCTL operations */
>  #define AMDGPU_USERQ_OP_CREATE 1
>  #define AMDGPU_USERQ_OP_FREE   2
> +#define AMDGPU_USERQ_OP_QUERY_STATUS   3
>
>  /* queue priority levels */
>  /* low < normal low < normal high < high */
> @@ -352,6 +353,9 @@ union drm_amdgpu_ctx {
>  /* for queues that need access to protected content */
>  #define AMDGPU_USERQ_CREATE_FLAGS_QUEUE_SECURE  (1 << 2)
>
> +/* the queue is broken because it is hung or VRAM was lost */
> +#define AMDGPU_USERQ_QUERY_STATUS_FLAGS_BROKEN  (1 << 0)
> +
>  /*
>   * This structure is a container to pass input configuration
>   * info for all supported userqueue related operations.
> @@ -433,9 +437,16 @@ struct drm_amdgpu_userq_out {
>         __u32 _pad;
>  };
>
> +/* The structure to carry output of userqueue ops */
> +struct drm_amdgpu_userq_out_query_state {
> +       __u32 flags;
> +       __u32 _pad;
> +};
> +
>  union drm_amdgpu_userq {
>         struct drm_amdgpu_userq_in in;
>         struct drm_amdgpu_userq_out out;
> +       struct drm_amdgpu_userq_out_query_state out_qs;
>  };
>
>  /* GFX V11 IP specific MQD parameters */
> --
> 2.34.1
>
