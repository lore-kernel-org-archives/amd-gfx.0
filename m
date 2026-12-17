Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5738606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 22:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s4rXEoxj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 72DC410F0F5;
	Thu, 17 Dec 2026 22:53:20 +0000 (UTC)
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com
 [209.85.210.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9AD4710F0F5
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 22:53:14 +0000 (UTC)
Received: by mail-ot1-f53.google.com with SMTP id
 46e09a7af769-7f4dda21facso63310a34.1
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 14:53:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797547994; cv=none;
 d=google.com; s=arc-20260327;
 b=GRuif/TVqr/0LEYzKMBV8aZzEkq+DyTRZsBwPg+GbBx2ws3u8MWxCVQ/G9G4Ujrinc
 sKJ8mXzOdJsTPK52pHNdg01OsWRPBgjivyuyGkuQIO0xOdZio1IuQuAxfZrFmrUjOITQ
 J7YdK8I11bF828a+vhQ/APfPHjCQ7wu+6zGEud6IsL+pIEdddG6zR2ioJrVZeiV5oTYy
 Tw1vpSm2nOf/6LJg4dbEZsy32q6ZV6649d+UhWc+W1gikxXDqxLCILiOu8/k9NZA9pPJ
 JhPhtM/IajqvtbdZPQOrC7129VKyko3OQChibXqIT0/JKuSifPPGbJYO5ckVTZjWrITn
 XxLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=OATcfoUlX7l2sBVO0V/LUokS2SyLUJTVmYfn8pFtd94=;
 fh=IY98SR0cNO93Tj0qH750yd04bAXFkNbDKtBTzSqo1Bw=;
 b=ozdKzrpMY1016AI2BZa6BfqbaaV4lsd2TMlk43wi+luwo16CCK4TNpaBRLShUHf4ja
 xyLkHTaa7K2H3INuP00sL7quUpCJirWYtWt/4EIbM4ROrOLGJXlO9LriO/rgNMcB6WW4
 r0FtPzJJHmZuUhqnHT8nCdd+q2ifoR2Uo6GXFKwqfys09H9btHX4xfiBZYGiWhGGXvQL
 N5brpXgMyzzgIFPa6lLWwDtP4qv0r4DFq8s/08nUX7z7tl/orl7zZ3Ta98M7R+cCnvub
 /yUGv8AaNDH/qKRBhzk6qyAG1A/ANT+YDO5S1IabgznYoLJl+tu5gpn57oWNEMzfFRtT
 rf8Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797547994; x=1798152794; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=OATcfoUlX7l2sBVO0V/LUokS2SyLUJTVmYfn8pFtd94=;
 b=s4rXEoxjiv7SB5+jvbX0lHFxpCc8BsjqXbfMz3wivtQDq3dZkL+c8MNBb7qINyy2Nl
 1iZHdsP9XWCoFekbG7WyqccHjSOBMrsb41q7rktiCTBjnHjukINre8z+zOhzbAJch1Oe
 wijy5z+78ijiEb4dj7HnAXYsK4JVGeHFAf7KicQA2ndM2KOQg5qJ4DeYP0I1mrzdzM5u
 Cc+itbdm5IQgTap73utnRKRURfOu41fUg2GW3tmsB6wS7H36UdanCfUwZyDxsu4fOipQ
 ppwlH07gCLwQLsWwqOYRo8rrYcdRVUuXvlDwLBU6HOBXUCA14YPtGvqtBEoq8LK4rxVj
 rgjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797547994; x=1798152794;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OATcfoUlX7l2sBVO0V/LUokS2SyLUJTVmYfn8pFtd94=;
 b=T04pY/g010qvyHpBQJbkzdCN41QcUdivWA3vOF0Qzc6ZwPlvr5mOr3Z+QYQtPY47Xp
 fNxeWuGDmK9PHdx86DCj0EpC8XRRLJB8LgqwbahRolQXsIxFNUKi9VpfLT0nnDvGgwy2
 PBmgIlevfk/vSeA2eQ7ex75TOTCedoRIx9r7FedjUwiqgHtOirXFJUkomvBngLRkGlid
 jNqEhyOwRyuNCrN3lGPC7Y04GQaPxOauRy8lQ3zFofnTjkxCApr+FdDwOai3LB0G4T/5
 qGbBcyk4dMxwsQWqJmStd0uG3yvlykQJWU5I2p6uMOsmJTnXxBHiFkbYTfxI+hw6QCLK
 r0Kw==
X-Gm-Message-State: AB4q+uHFJEuwiBMlJ4MwxqxjPT3MVtgHkrExWLFnFsJEGO/4iEuIBp+W
 mQTQDDZyBw5w8DcSKbC5EzLTBvHU5Kbnv2hnx3ARRqzTf3adp7SYHkhEEjxw5h5YckXh/GcR/Ve
 FyIFAJ2uAs4utMv5yYgiVDrrQ5hLUyKc=
X-Gm-Gg: AZFdTZfIKyghY9CIQbIBc2wy7OCmkZTPdPSo8mujZNGiBhehf2JB9LeVsV9TVK2nIGQ
 bFMATZmcNmkY/38SH7k65JHVJewafovu80PVlBM+/Doom9DeH86RhWPf/QVShWLgziv9IZdId7Q
 8/SN5u2OrICJQa3VtHE94FF5EPvm6l3f0bV5K+aSkSFvSG35Y3sQrRfHXon2PfXvib0J/pt6IjF
 owzDCjMzEVWxvVJT9Hm3Qu4hgtOqxL8nmsN1e7+ptGyGPzEyjd0zFWlJblbiiITo8YovguK1NTP
 QSzwwndk3yaJw+bNNq1Iztj2p6ScfZw3HPpff8YnFhq7YnXYOxKNpHI6F5FlK1jO9sc3PtlBWZj
 SJjZy7mubf/I3mMGSv0vzYfpUgnF/jkemLYdhxCjzmvY+VDRu/HblpfI6lGNwv67t8uzqI2Gel1
 ULHj7DhmygWoeAZTwtngjda5xRf6sfnhoIjKZlfVGlAaAepfQElAQM4g1VDxGXtIDF+HNVTGm5k
 v9jgUbb
X-Received: by 2002:a05:6830:925:b0:864:4499:f5ca with SMTP id
 46e09a7af769-866302970f9mr4334291a34.0.1797547993637; Thu, 17 Dec 2026
 14:53:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202160158.1103416-1-alexander.deucher@amd.com>
In-Reply-To: <20261202160158.1103416-1-alexander.deucher@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 17 Dec 2026 17:53:02 -0500
X-Gm-Features: Aa3M54qhRu4djdYaK6PS2YOHE4qmASAZbI1C35IDC-ls_XBklSgLuQ8Vdx3GWUE
Message-ID: <CADnq5_MkSN3kxQY+jwfG_X=hLnDtdxobqajvXkp9g_Y9ZJNcRw@mail.gmail.com>
Subject: Re: [PATCH 1/3] drm/amdgpu/gfx13: remove frame cntl
To: Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org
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

ping?

Alex

On Wed, Dec 2, 2026 at 11:11=E2=80=AFAM Alex Deucher <alexander.deucher@amd=
.com> wrote:
>
> Remove emit_frame_cntl function for gfx v13.  TMZ is
> only supported via secure queues, not via frames.
>
> v2: drop secure supported flag as well
>
> Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c | 13 -------------
>  1 file changed, 13 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v13_0.c
> index c06fa6b9b2991..2d231a24c5c54 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
> @@ -268,7 +268,6 @@ static void gfx_v13_0_select_se_sh(struct amdgpu_devi=
ce *adev, u32 se_num,
>                                    u32 sh_num, u32 instance, int xcc_id);
>  static u32 gfx_v13_0_get_wgp_active_bitmap_per_sh(struct amdgpu_device *=
adev);
>
> -static void gfx_v13_0_ring_emit_frame_cntl(struct amdgpu_ring *ring, boo=
l start, bool secure);
>  static void gfx_v13_0_ring_emit_wreg(struct amdgpu_ring *ring, uint32_t =
reg,
>                                      uint32_t val);
>  static int gfx_v13_0_wait_for_rlc_autoload_complete(struct amdgpu_device=
 *adev);
> @@ -4650,16 +4649,6 @@ static int gfx_v13_0_ring_preempt_ib(struct amdgpu=
_ring *ring)
>         return r;
>  }
>
> -static void gfx_v13_0_ring_emit_frame_cntl(struct amdgpu_ring *ring,
> -                                          bool start,
> -                                          bool secure)
> -{
> -       uint32_t v =3D secure ? FRAME_TMZ : 0;
> -
> -       amdgpu_ring_write(ring, PACKET3(PACKET3_FRAME_CONTROL, 0));
> -       amdgpu_ring_write(ring, v | FRAME_CMD(start ? 0 : 1));
> -}
> -
>  static void gfx_v13_0_ring_emit_rreg(struct amdgpu_ring *ring, uint32_t =
reg,
>                                      uint32_t reg_val_offs)
>  {
> @@ -5504,7 +5493,6 @@ static const struct amdgpu_ring_funcs gfx_v13_0_rin=
g_funcs_gfx =3D {
>         .align_mask =3D 0xff,
>         .nop =3D PACKET3(PACKET3_NOP, 0x3FFF),
>         .support_64bit_ptrs =3D true,
> -       .secure_submission_supported =3D true,
>         .get_rptr =3D gfx_v13_0_ring_get_rptr_gfx,
>         .get_wptr =3D gfx_v13_0_ring_get_wptr_gfx,
>         .set_wptr =3D gfx_v13_0_ring_set_wptr_gfx,
> @@ -5538,7 +5526,6 @@ static const struct amdgpu_ring_funcs gfx_v13_0_rin=
g_funcs_gfx =3D {
>         .emit_cntxcntl =3D gfx_v13_0_ring_emit_cntxcntl,
>         .init_cond_exec =3D gfx_v13_0_ring_emit_init_cond_exec,
>         .preempt_ib =3D gfx_v13_0_ring_preempt_ib,
> -       .emit_frame_cntl =3D gfx_v13_0_ring_emit_frame_cntl,
>         .emit_wreg =3D gfx_v13_0_ring_emit_wreg,
>         .emit_reg_wait =3D gfx_v13_0_ring_emit_reg_wait,
>         .emit_reg_write_reg_wait =3D gfx_v13_0_ring_emit_reg_write_reg_wa=
it,
> --
> 2.56.1
>
