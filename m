Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B4FA606A322
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 21:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXSU3fAN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B10D112C89;
	Thu,  3 Dec 2026 21:31:39 +0000 (UTC)
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com
 [209.85.210.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 472E4112C87
 for <amd-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 21:31:33 +0000 (UTC)
Received: by mail-ot1-f49.google.com with SMTP id
 46e09a7af769-8628519366eso43647a34.3
 for <amd-gfx@lists.freedesktop.org>; Thu, 03 Dec 2026 13:31:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796333492; cv=none;
 d=google.com; s=arc-20260327;
 b=bo9v8KDrB1q6BMaXdUietvzLxDc8IghiNWRjaCTGFZFIFjaoGML7Q+MsyGTDoXOZL4
 pB2FQ58zfjeLVOXutQpRM/PJU29GRWqRiF/TxwKYuPCe5/KSoW8TCEPxnKhULQrZ+Zd8
 2l4Q1KChn72tde/hHsDNV0S6OQ7DXkd/hSPS2bdJ4HJjTe75n/beYfTC3FcVhbNCQCsi
 XqJfullrZdVjDy2xlBGbwAYiwZVStVaa6joZ8EXhVjzpr3RcPLyT5eil+So4ENy9jrGi
 Lq2O48Op9getdPB9j3KJq3cNJU4ZivuqGaDbRPad5FHF6k0YEBiijocjy/POSFGGcd8P
 KRng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=OguJtk4quKDRt+CoT4pHzwTEpYO1pwOwrT7+37NkZZ4=;
 fh=QYyJEch1+Jen0vFA5vb8rzCpc5EyHw1ELUjLwulsvLY=;
 b=YlDei99ooWMC1X+MUGM+H89NzR/5mohJrZakxas5vgSN+erVr2Fm+BGB4Mmd91PQYq
 XBp02VakY2SWZaXx/GYK3OhqMAs5DpjcT0loEC3QpT9nnd9TGXjUyPblSjy3/FWLdbYl
 4VLO3/J/+ljFM1Pzdvy4q/yPD9leM7YghAGlnxpdnSgmuIG4+GixuUkLe34KVt9IZfwL
 L7dBDcF5Jb0KUNI55LjCirVX3S/eTkLGXoUY+TUXhw2OX4pACggGidpGFjiIQpf1rUcN
 hA7RTAnz4KcXMrDA+UsI+l+SoCkhevXSSczXX5tIJcUwqJKp1XtrmZvkpJFTWd/VhyPy
 SK+A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796333492; x=1796938292; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=OguJtk4quKDRt+CoT4pHzwTEpYO1pwOwrT7+37NkZZ4=;
 b=cXSU3fANPC2ajg0MRRFIXN8Ttt441OKbnM6BPTm4C/GqDvbAFsWNS9uaiX8Y7sYwxg
 LJh7ApqNCEyZrBS/ehie/fcsFXevJq2M35qyfyyjetCQsz2H07G91Mb/rZQLRL4Do3W2
 u9FdoCmsLIEIvPjX37vkn4FDaIQeL4qGf0HZI1pmhdIEEN2d+uUS7mxrkv5Jd26y3Tac
 9kfyO6rL5Cm792hvzrRSN2QUdl1rcjmsNU5Sn+L9WN5lai6Y1du9ch+rJLjsOTIBDZPd
 d/P7gowk8Gww9Nm3RKgBHJlOpQqVgghG80lOE3CVnONdUmXAUvZMJ+XP88Fps87cvnbe
 hTyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796333492; x=1796938292;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OguJtk4quKDRt+CoT4pHzwTEpYO1pwOwrT7+37NkZZ4=;
 b=kqWgsieNe0IPURjRLS6hRl9c/nyKaX8nH4F6w/cgQmq+gBrfvJjhXdIRuCKx3Brr+x
 iYAsGHdym1JZuR/b5yhy6BhBz/Z31omy50RH0/0v6Eu55iFCbtzeMNS6wiIjfKyOxdPb
 Q0hcTUwPFXebcGT7jOO+k1rrbgc42Y3oOR1S1W5UzxPfMfJlNtHPLvwM4GJqVyc5rD+3
 iHBbAOikakIyqzxlpYBmk2mCpmrsuRUagiRPWGDNn6HucL9HEkv1dVo0IEKqiYgmN/wx
 HroTKO2BPCmK6sW5jcV6L3+wzUR/I6hzEmfJS/Wh+dmjIMIVw+oRYocF9NvwnNB3U/6y
 RdGQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEwv61g4MxXcY/2IYnDhqqWRg3b6DTkW5sQ/wGKpKmpp7RFACsytgX/DeQaJleXhX2PfnD0AWhg@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+LHcLlvae+VWlfqGEn9nOVlLaaYrf0cqpA8nqFrHdC1S3v4HAC
 htAhgtWWZ0knt8+zteKRmPcW5vmIUwxPor6WIuHIwHKOy6bFoq3tGb+R4GcRu84heknt8Hqi3u4
 KjjX1pSEVIHc2dQd10rnMWChRnJm+pL4=
X-Gm-Gg: AZFdTZeWtUK+IRegM9gKrOx6CTmgavJJTHRC12k/kfvRGYUZxKZkW9SnKEv4nZLYiXQ
 EfOP3iPJB96Uk6lrpets/+IPEYdksRAz024GFeHnJrvitycuTsFHBOiF6RpwukWGgKcOdWG/z4H
 D3iTQdxOli31NN+AGVMzxZHhIr4gHLhvgIaRuzYpEhqxvAbgqqrv5x9v/i8/dYvZguhw/kAFxUf
 qBrBUHnLyoE+/DzhUwW4mXzbri8g3xITYaurxK3Me22yRozK6A3VjSmDEdp3BIqjubesSzucJdR
 /OuYWjoBb71eSWlsL1JstHFRGseskmgRg6jzGFGBg6/zViU24NBfEIBBiz4bcPtdyYQiV4An8B9
 mXqGYQ5oLk2BRyexho4RLhRy5NoHvB08zDZReVDq8Ae9gc6s1eDi9khaBvfaPzGlzfBCS4GAwEf
 B5MxLEhY16s0UtQmapP/gTUrsbtWlHa2X812+M/z8qtJs9hm9rqwtVJbjnzEw=
X-Received: by 2002:a05:6820:5291:b0:71b:c1a8:c624 with SMTP id
 006d021491bc7-71be2d0c596mr2947008eaf.2.1796333492351; Thu, 03 Dec 2026
 13:31:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-85cdeb22ca-drm-amdgpu@mail.sdu.edu.cn>
In-Reply-To: <20261202-85cdeb22ca-drm-amdgpu@mail.sdu.edu.cn>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 3 Dec 2026 16:31:21 -0500
X-Gm-Features: Aa3M54r5LfzmZ-vuk6wVJHh2EGtxJ6b5HXJYFRMAma3UTddYceF0fOWjkVywL1g
Message-ID: <CADnq5_M1yaqDUfmHzojo5-q1wGHHXw1GohS7S8Pb2x2PbAjCvQ@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: Fix potential stale ACP domain on
 initialization failure
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: alexander.deucher@amd.com, christian.koenig@amd.com, airlied@gmail.com, 
 simona@ffwll.ch, navid.emamdoost@gmail.com, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Acked and applied.  Thanks!

Alex

On Wed, Dec 2, 2026 at 7:46=E2=80=AFAM Guangshuo Li <liguangshuo@mail.sdu.e=
du.cn> wrote:
>
> The ACP initialization error paths free acp_genpd without removing its
> generic power domain. The global domain list can then reference freed
> storage.
>
> Remove the initialized domain before freeing it, and handle domain
> initialization failure without attempting to remove an unregistered
> domain.
>
> This issue was found by our static analysis tool under development.
>
> Fixes: 57be09c6e874 ("drm/amdgpu: fix multiple memory leaks in acp_hw_ini=
t")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_acp.c
> index f7dc385e6582..da3e249f40c7 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_acp.c
> @@ -254,7 +254,9 @@ static int acp_hw_init(struct amdgpu_ip_block *ip_blo=
ck)
>         adev->acp.acp_genpd->gpd.power_on =3D acp_poweron;
>         adev->acp.acp_genpd->adev =3D adev;
>
> -       pm_genpd_init(&adev->acp.acp_genpd->gpd, NULL, false);
> +       r =3D pm_genpd_init(&adev->acp.acp_genpd->gpd, NULL, false);
> +       if (r)
> +               goto free_genpd;
>         dmi_check_system(acp_quirk_table);
>         switch (acp_machine_id) {
>         case ST_JADEITE:
> @@ -498,6 +500,8 @@ static int acp_hw_init(struct amdgpu_ip_block *ip_blo=
ck)
>         kfree(adev->acp.i2s_pdata);
>         kfree(adev->acp.acp_res);
>         kfree(adev->acp.acp_cell);
> +       pm_genpd_remove(&adev->acp.acp_genpd->gpd);
> +free_genpd:
>         kfree(adev->acp.acp_genpd);
>         return r;
>  }
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
