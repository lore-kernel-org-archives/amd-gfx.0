Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744CF606A322
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 16:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B/kDjOcq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FD561130A8;
	Fri,  4 Dec 2026 16:03:48 +0000 (UTC)
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com
 [209.85.210.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 076F91130AE
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 16:03:42 +0000 (UTC)
Received: by mail-ot1-f49.google.com with SMTP id
 46e09a7af769-8634e43bbc1so114958a34.0
 for <amd-gfx@lists.freedesktop.org>; Fri, 04 Dec 2026 08:03:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796400221; cv=none;
 d=google.com; s=arc-20260327;
 b=cTqOqzxE3mUbKbxhvbl0ggJ0xT5uLadEQN8JD4UNTk14DGrEo2Om2YsCfLvsMWJRNU
 vv5ssbvWeYiJsUNELWNy/CGyknGrcSj5imMz3BhbC0KEPvgNSEZgk0zGEd5oKjqqqqja
 98XI+pLnAILn+TED+k2tWCyHcFRr8WSOgmXVgTe93iatPiFW8y/qsqPKN0tu7SYkIBnB
 lMKtZ8XKeHvTf725aZQhvY+xsYXOc3hhZuj1uy3dCl70heLh6kAFxcJ23psURTh7u8gj
 VAeYIYNHWoGNurCKWO8FEIGTgPastwiSMX2XbJvjStRCWgJik/b3s6ja47UpizqDXnc+
 C4YA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=3soGf+GuWE6flGVf5/d5wR4szoaWj76qXoNcqPiPn9I=;
 fh=bgp+Oy1FESLatqH9Qe55/9dTFVQDpG29OCDWmIZpeJU=;
 b=P4XtYpNoqwgwT8hyEUDRohYxCYh/dKRs7MNAU+zihU+/JTAWArJqdpqby4GZfAujFZ
 IbRXtsQNjjQjj5bnJ3vM61XK3knpwVS+grhNKF+/Ivd+Gf4io0O9dfKfajoY1sROF1/D
 YhcsVFcUoOTXfu0xwv1w7iGZ1+Z86Pfvs1QNibyHPeF+jdiXvIoKtMHEnCzaNUX6pQMZ
 As3fCOa8BaerwNF/6NCKvBXRAArYlYz+glSzTfC72lLhRcyWfS1GHpb/95BbWC61mdzi
 eBVaoaVcPnJwesMle271Uql3KDmtXnWHPz8JGnQNQXGrjdg8Q96dy9kLbeyJFBtRewcU
 9Z+g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796400221; x=1797005021; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3soGf+GuWE6flGVf5/d5wR4szoaWj76qXoNcqPiPn9I=;
 b=B/kDjOcqA+LLbSAeeAvkCUnc6Q0JvO0aFVHb8ZwXVbP1G2WUuDvO5rMM4aEge/xvqm
 I3l2DmDh6VOzcYMmwuP36ZOxVzx+sMaE3pHAH50Jk1BW4d9JrhgI/vIGmGK6QPXf9r3k
 0Bu9V5fKsoGOo0wSI+a7IDlwGUrP2A5J3/ErkBAcrdgWRnsXLui3N2C54KGVXyTBlN62
 OUMDeHQGlOfLFk2KJ8jGmB8e3D0P0uGqJO2NI3cYzpfJVHqyZqFpTBt4Mgq2RnuZINZe
 Bgf/aJZiuRll2+1Ub0JSmQwiunAo6OON4h0auDqFWC+2hPb0DsUSB5XBtdzNiY93Nv68
 LbFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796400221; x=1797005021;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3soGf+GuWE6flGVf5/d5wR4szoaWj76qXoNcqPiPn9I=;
 b=ar+QvG/rbJNymoMZUxe/xSvtN7S51qcLSe9zzx954dJ8fbxB/JjjcXKErCkJiRqTs0
 k5KTwp1gB38zMuB1TDPZDdGbNLmsw94KWWgPuyGx9c5SD+M25618Jt6OTETK48WPa6d/
 mCcPgxsEGN2USRqSlPP78CHxHKI5Wr/RjndysE/fH5YuSQ0aQcwD95xVSVj76dxocZv3
 cLdRj90fJVuNJEAzOn543MQY9q8OagZaz9tVjzHT/Iml30q68zhaHabB+nrFnFQTuxlv
 fXwM1FH9vd4HqYxiq2R8exbZSlglmRXLcNnPDZZMLu9/WP5rjZixu2tyKEhN5SLJ2aGs
 9iRg==
X-Gm-Message-State: APuU4Z+b2seBSr9K8ITaZpRRG+mU5HcmD9lnAvmyMR06aw5NpIfvlDA4
 5NrRCtEZBWRhSOMHY2F/LIuoz5SPDq51WygKhQuv1jl8aIWtoTyKg47kAncEhl332mHZBR3lLNr
 tqqBWzfQO+6/IQTaQhPBTxWqy3Vs7VmU=
X-Gm-Gg: AZFdTZc/P6rS+bgWKft5KiElk2UaH2D+YUGZOLHTKPpe+BlEkE7TJKvMxhFKGureRtw
 c5w/ZulGyz4tNVKP2+FLjqW2PdeLEdyG1dS4WOL7CTyjVCiwIzkI5C9gtnaTYre0vNbz2YE17Yf
 zSWl2MMRjY+omL79IPAugWglrecS7u15WcX2WGpOeDCCO0Zuu23xPvdkstfYAXO4pZHQYQLbpCu
 Bt+cE+Bc1/wiNYjuCvgPNpvgyWiITil9CAkDzxnPdskjnHnabA6i1aWFJmluBT2hlv/ZcmrcoYI
 uhUXwnHl/6OxExWrxjeTapNk4yBxH9CPN6oHA+HVBt518/uhdH7A9C1oHMsqrm8qsrD3taetytw
 FvBdJN9Ddku9DNyWuA2ZOM+q1NFiqZ0bCe2gYtxUZQ+sjPcNbFy+ebrXQuXKscqrPOhIkkrI/ew
 PBhJb1Vy8JAVYdMX+LDCAhWsXF6xBDMLEaxDqH8dXfHcnQMxnK6CYFvsefVeg=
X-Received: by 2002:a4a:e705:0:b0:71a:fbe0:a6d4 with SMTP id
 006d021491bc7-71bf1f08cfemr2172162eaf.1.1796400220723; Fri, 04 Dec 2026
 08:03:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204142408.988734-1-Frank.Min@amd.com>
 <20261204142408.988734-7-Frank.Min@amd.com>
In-Reply-To: <20261204142408.988734-7-Frank.Min@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Fri, 4 Dec 2026 11:03:29 -0500
X-Gm-Features: Aa3M54rGRONxayoCr1tPsWehtt3DmGR-FVeaZSPa9cmPkvC6xGkQLOdqwGQiJGA
Message-ID: <CADnq5_PaSzB+KGpLaPcEdNk0OQ__NESyXs_Qoz8B=HB4-UXi2w@mail.gmail.com>
Subject: Re: [PATCH 7/9] drm/amdgpu: remove the unused ring parameter in
 update_spm_vmid() for gfx13
To: Frank Min <Frank.Min@amd.com>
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 4, 2026 at 9:31=E2=80=AFAM Frank Min <Frank.Min@amd.com> wrote:
>
> remove the unused ring parameter in update_spm_vmid() for gfx13.
>
> Signed-off-by: Frank Min <Frank.Min@amd.com>

What branch is this against?  Ring is a valid parameter.

Alex

> ---
>  drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c | 12 +-----------
>  1 file changed, 1 insertion(+), 11 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c b/drivers/gpu/drm/amd=
/amdgpu/gfx_v13_0.c
> index f0ac919a43480..9ef249b95f916 100644
> --- a/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/gfx_v13_0.c
> @@ -2134,7 +2134,7 @@ static int gfx_v13_0_rlc_resume(struct amdgpu_devic=
e *adev)
>
>         /* init spm vmid with 0xf */
>         if (adev->gfx.rlc.funcs->update_spm_vmid)
> -               adev->gfx.rlc.funcs->update_spm_vmid(adev, 0, NULL, adev-=
>vm_manager.spm_vmid);
> +               adev->gfx.rlc.funcs->update_spm_vmid(adev, 0, adev->vm_ma=
nager.spm_vmid);
>
>         return 0;
>  }
> @@ -3963,22 +3963,12 @@ static void gfx_v13_0_update_perf_clk(struct amdg=
pu_device *adev,
>
>  static void gfx_v13_0_update_spm_vmid(struct amdgpu_device *adev,
>                                       int xcc_id,
> -                                     struct amdgpu_ring *ring,
>                                       unsigned vmid)
>  {
>         u32 reg, data;
>
>         reg =3D SOC15_REG_OFFSET(GC, 0, regRLC_SPM_MC_CNTL);
>
> -       if (ring) {
> -               if ((ring->funcs->type =3D=3D AMDGPU_RING_TYPE_GFX) ||
> -                   (ring->funcs->type =3D=3D AMDGPU_RING_TYPE_COMPUTE)) =
{
> -                       data =3D (vmid & RLC_SPM_MC_CNTL__RLC_SPM_VMID_MA=
SK) << RLC_SPM_MC_CNTL__RLC_SPM_VMID__SHIFT;
> -                       amdgpu_ring_emit_wreg(ring, reg, data);
> -               }
> -               return;
> -       }
> -
>         amdgpu_gfx_off_ctrl(adev, false);
>         if (amdgpu_sriov_is_pp_one_vf(adev))
>                 data =3D RREG32_NO_KIQ(reg);
> --
> 2.43.0
>
