Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D779B606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 14:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PMc3DjAt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6AD5610F981;
	Tue,  1 Dec 2026 14:43:45 +0000 (UTC)
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com
 [209.85.161.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D86E10F9A4
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 14:43:39 +0000 (UTC)
Received: by mail-oo1-f50.google.com with SMTP id
 006d021491bc7-71acd8968cdso505875eaf.1
 for <amd-gfx@lists.freedesktop.org>; Tue, 01 Dec 2026 06:43:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796136218; cv=none;
 d=google.com; s=arc-20260327;
 b=jUCqTRMW7s37RmTjB/ln3wmNqk70hnpZwkWEeDZnN7YTbrfSbL8r6QGnGntpIRmgsY
 RK1y+ER51oqbp9+zxei7D5u6A09o8t24Zy9Rw61Fq/td+rwwFgXJr9sIY76xA7DVObD3
 Qpf8lmTDPrCqtzzdwmD2Ywww79orO5RfeEDoZsf12/UVAWiZn8haavbTpV//+p6wkjQx
 uWr9MBgAsnce1U/vbOVy49ljj2R8DjAnQ7xtYuusnprk5tKlGC2VXf0iuntLzpbtINN0
 Xmvyrif7EjBaTz+A2OhEkUo+sLp75nbMO1Pk+ODrOYTcWB5qsqq7Y1W5mZh4KttMrvys
 k2QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=YQi76nPUr1XF/2Erpjlmk/Fs7YzzVpcSzp5Fx0KwfgQ=;
 fh=ij66OgMlpudfG1MeVSEAQRmo1cxJGzvXfgGp96ADWYU=;
 b=SORhxLIVj77RVdZp4U6M+nyoDFKiRJdTTEWVpxIWdknBy4tHSldpzAzMcxS5WDDzOZ
 BQRaldGHF/oUBWTF80DUMAfjeHzdqJshy9p63B77PnlWgfWickHPDye94knXxrvK9Z4b
 Zdc6xMT8fw5c4X217BZfsFTW2TFLyrdR4tadZ93IARVZGPQCU3tdXFQKzmaxpKUGDCBK
 spkZ8sCkUov+kuIsmV4BBWC+Q0WJpxCbm7O0EmmjdwedKLqtygllBhM/ExQiXVraNdmC
 yPcy1M05HrSN43U3qw4Sa/GuTq4mr/zzlNlDY7b++hFmT03gORYfMX9jUrlZztA5w9fS
 Af0Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796136218; x=1796741018; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YQi76nPUr1XF/2Erpjlmk/Fs7YzzVpcSzp5Fx0KwfgQ=;
 b=PMc3DjAt31zLvpJwe3CDCt2LCQF0OChA1wjqakYbjTpbRrH37GYISgWfLOuMJQVun7
 MIhV65QYfE4r6v6eMwfYqFIPJlDd8mYhVoyVpYe66v09IxUnlZlezJn4Wi07SifvC3Ib
 czkK7hXxQIZNb5FnwsLu55YYYpJ5LU16r5F+OIFKwmPoIj6jV7UGB8kh9btIwOBvt5CK
 cxTpDOUoJLNQZpf6mKJ/rJruEc1dxFqCQfqU64td6tMUsEM07SZy/+cNECeB+MWQ5R7F
 oDt1qnNl42Rx8viNoVdeyZ5MEpWEM2z914JtLs2QpFA2f3DpgI4M6P4o9Yyhz8W+QAPs
 r4jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136218; x=1796741018;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YQi76nPUr1XF/2Erpjlmk/Fs7YzzVpcSzp5Fx0KwfgQ=;
 b=eQ8AL3nbLURmxG0qX1eumd4XfxibMuZM+V3mJC0C5KRYHtaYH+Ih5Hhu3bIuW7CQYr
 FNuAt/8lNRvbqdI9Ose37ySFXiFCv2fH6bBGCB0KDZ1Qjn5hKaiJKbfU+dG3LQ+0R/hl
 HEFcofqPvO4BX/YVP/esqs9M4bcnAGkMRlPNHwzZLNcq5I1rVVRg88HvzLyIR4hRH+z3
 FSiYqdghLY6Wi5lQPe7FxSdam/FzFnkfMWOAxgmSYR21MWBPsn53q7/BiC3dyacgfTEA
 H8SD7w7nQeQzQ8qg6oyQUg+um/YVmrFCghwRDVRZUOW0qjbUjNpgea6PkCbAIKN4vNMn
 NoWA==
X-Forwarded-Encrypted: i=1;
 AL+hErF6F4w9NPQWFzs3jllszNWJxseUl3aQUrgo95sKWrKZ1/ov4WEN56cuWliPsD+yK5/gPJk3WZxD@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8EyHVQ78/FtJH+w7NB+JVw1VLopdyjgFF1ZN607FGt6/y5UQ/p
 Q3t4eekW5WMODnCFMUOxHOlow76Jp511c+Vv3VTcAs7HW0yD32kRQdX3tetA9loPOwdbis+a5Mi
 TdnCqgQPmwbAhHkfwpec1m/WKNR8KIEY=
X-Gm-Gg: AZFdTZdK0B/zpCs3FVR98P2B38CfkVbBYEhQwRJVhY9DorJFzPWjn711Swz/PKSoR1u
 xha3lx01qifIYfuXxILJ2vMeBfBQH6OYMj5XIASBcCV9lSh3poukvCx0oPZbJkDkzUF3xHcBHx7
 t5syD8qqnbioyMhpoc+vBKcVDE71/+I9SexwqrRKYamf/k7mawj4AytKVb+4hO1E++Pru2ZUCDL
 VHw5r0PibGXAqwh9zlo93eoqQDRWW3kVmfGSon+EF1F2CjSgHnkMIVGKQPh86u+3sfzMlnY2f+P
 97cllbMJ8+QdmPkYilh80jPj6LAQQfOiAgb0dyWyAS5J7FjW1Gds8IBldATIRhrOZGlz2BEXatA
 2qe+o7ZZ85epQ09LVdpgCWbldNR7wvz4Wyaztt1MFCVrlljZE3IKsbzSRVGVP3RS0CzPr54NrGv
 rYp5njHpEU/wmRwIytWxw0gkZQEgtctBWFOWTm67xtucwmp0Vy8pB0K2u6LQM=
X-Received: by 2002:a05:6820:840d:b0:71a:ee8a:5d26 with SMTP id
 006d021491bc7-71b3903669fmr33881567eaf.0.1796136218305; Tue, 01 Dec 2026
 06:43:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261118-superm1-amdgpu-memory-leak-v2-0-38365f37bd5a@amd.com>
In-Reply-To: <20261118-superm1-amdgpu-memory-leak-v2-0-38365f37bd5a@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 1 Dec 2026 09:43:26 -0500
X-Gm-Features: Aa3M54rA0FFTrwE2VIkAIGLbTLajE-TPElgt_p9V59fZq4CkRl9xYG2nUnG63oE
Message-ID: <CADnq5_PqDo0+Oe1MYacJ+XT_VshTtYYXjkvVAheVtRVCgcs-og@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] fix TTM device_list use-after-free on failed probe
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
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

On Wed, Nov 18, 2026 at 2:03=E2=80=AFPM Mario Limonciello
<mario.limonciello@amd.com> wrote:
>
> When amdgpu probe fails after ttm_device_init() has succeeded, the freed
> amdgpu_device stays linked on ttm_glob.device_list. The next
> ttm_device_init() or ttm_global_swapout() then touches freed memory
> (list_add corruption on the following bind).
>
> Failure points are any error return in amdgpu_ttm_init() after
> ttm_device_init(), and gmc_v*_sw_init() failing after amdgpu_bo_init().
> In the latter case GMC's status.sw stays false, so amdgpu_device_ip_fini(=
)
> skips its sw_fini, which is the only path to amdgpu_bo_fini() ->
> amdgpu_ttm_fini() -> ttm_device_fini(). The leaked MMIO_REMAP BO also
> shows up as "Memory manager not clean" on the next bind.
>
> Patch 1 unwinds amdgpu_ttm_init() through amdgpu_ttm_fini() and makes
> that function safe on a partially initialized device.
> Patch 2 unwinds amdgpu_bo_init() in the GMC sw_init paths (v6-v12),
> including freeing the pinned GART table and pdb0 BOs first.
> Patch 3 releases the WC memtype and MTRR when amdgpu_bo_init() fails
> after reserving them.
>
> Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>

Series is:
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>

> ---
> Changes in v2:
> - Patch 2: free the pinned GART table BO (and pdb0_bo on v9/v12) before
>   amdgpu_bo_fini() on the error paths, as sw_fini does; use the RAM
>   variant on v9 without VRAM (reported by Sashiko)
> - Link to v1: https://patch.msgid.link/20261113-superm1-amdgpu-memory-lea=
k-v1-0-4a495cfc2c92@amd.com
>
> To: Alex Deucher <alexander.deucher@amd.com>
> Cc: amd-gfx@lists.freedesktop.org
>
> ---
> Mario Limonciello (3):
>       drm/amdgpu: unwind TTM on amdgpu_ttm_init() failure
>       drm/amdgpu: unwind bo_init on GMC sw_init failure
>       drm/amdgpu: release WC memtype and MTRR when amdgpu_bo_init() fails
>
>  drivers/gpu/drm/amd/amdgpu/amdgpu_object.c | 20 +++++++++++---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c    | 43 ++++++++++++++++++------=
------
>  drivers/gpu/drm/amd/amdgpu/gmc_v10_0.c     | 11 ++++++--
>  drivers/gpu/drm/amd/amdgpu/gmc_v11_0.c     | 11 ++++++--
>  drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c     | 12 +++++++--
>  drivers/gpu/drm/amd/amdgpu/gmc_v6_0.c      |  7 ++++-
>  drivers/gpu/drm/amd/amdgpu/gmc_v7_0.c      | 15 ++++++++---
>  drivers/gpu/drm/amd/amdgpu/gmc_v8_0.c      | 15 ++++++++---
>  drivers/gpu/drm/amd/amdgpu/gmc_v9_0.c      | 17 ++++++++++--
>  9 files changed, 116 insertions(+), 35 deletions(-)
> ---
> base-commit: bd703c23ae1dea86795e99d510fb9196566baa01
> change-id: 20261118-superm1-amdgpu-memory-leak-f22abeab3189
>
> Best regards,
> --
> Mario Limonciello <mario.limonciello@amd.com>
>
